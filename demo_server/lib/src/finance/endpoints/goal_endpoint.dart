import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';

class GoalEndpoint extends Endpoint {
  Future<List<SavingsGoal>> list(Session session) async {
    final userId = requireUserId(session);
    final goals = await SavingsGoal.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    goals.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return goals;
  }

  Future<SavingsGoal> create(
    Session session, {
    required String name,
    required int targetMinor,
    DateTime? targetDate,
    String emoji = 'target',
  }) async {
    final userId = requireUserId(session);
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Cannot be empty');
    }
    if (targetMinor <= 0) {
      throw ArgumentError.value(targetMinor, 'targetMinor', 'Must be positive');
    }
    return SavingsGoal.db.insertRow(
      session,
      SavingsGoal(
        userId: userId,
        name: trimmed,
        targetMinor: targetMinor,
        savedMinor: 0,
        targetDate: targetDate?.toUtc(),
        status: GoalStatus.active,
        emoji: emoji,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<SavingsGoal> contribute(
    Session session, {
    required int goalId,
    required int amountMinor,
  }) async {
    final userId = requireUserId(session);
    if (amountMinor <= 0) {
      throw ArgumentError.value(amountMinor, 'amountMinor', 'Must be positive');
    }
    final goal = await _findGoal(session, userId, goalId);
    final saved = goal.savedMinor + amountMinor;
    final completed = saved >= goal.targetMinor;
    final updated = await SavingsGoal.db.updateRow(
      session,
      goal.copyWith(
        savedMinor: saved,
        status: completed ? GoalStatus.completed : goal.status,
      ),
    );
    if (completed && goal.status != GoalStatus.completed) {
      await pushNotification(
        session,
        userId,
        title: 'Goal complete: ${goal.name}',
        message:
            'You reached your savings target. Time to celebrate responsibly.',
        type: NotificationType.goal,
      );
    }
    return updated;
  }

  Future<SavingsGoal> withdraw(
    Session session, {
    required int goalId,
    required int amountMinor,
  }) async {
    final userId = requireUserId(session);
    if (amountMinor <= 0) {
      throw ArgumentError.value(amountMinor, 'amountMinor', 'Must be positive');
    }
    final goal = await _findGoal(session, userId, goalId);
    if (amountMinor > goal.savedMinor) {
      throw ArgumentError.value(
        amountMinor,
        'amountMinor',
        'Cannot withdraw more than is saved',
      );
    }
    final saved = goal.savedMinor - amountMinor;
    return SavingsGoal.db.updateRow(
      session,
      goal.copyWith(
        savedMinor: saved,
        status: saved >= goal.targetMinor
            ? GoalStatus.completed
            : GoalStatus.active,
      ),
    );
  }

  Future<SavingsGoal> update(
    Session session, {
    required int goalId,
    String? name,
    int? targetMinor,
    DateTime? targetDate,
    GoalStatus? status,
    String? emoji,
  }) async {
    final userId = requireUserId(session);
    if (targetMinor != null && targetMinor <= 0) {
      throw ArgumentError.value(targetMinor, 'targetMinor', 'Must be positive');
    }
    final goal = await _findGoal(session, userId, goalId);
    return SavingsGoal.db.updateRow(
      session,
      goal.copyWith(
        name: (name?.trim().isEmpty ?? true) ? goal.name : name!.trim(),
        targetMinor: targetMinor ?? goal.targetMinor,
        targetDate: targetDate?.toUtc() ?? goal.targetDate,
        status: status ?? goal.status,
        emoji: emoji ?? goal.emoji,
      ),
    );
  }

  Future<void> delete(Session session, int goalId) async {
    final userId = requireUserId(session);
    final goal = await _findGoal(session, userId, goalId);
    await SavingsGoal.db.deleteRow(session, goal);
  }

  Future<SavingsGoal> _findGoal(
    Session session,
    UuidValue userId,
    int goalId,
  ) async {
    final goal = await SavingsGoal.db.findFirstRow(
      session,
      where: (t) => t.id.equals(goalId) & t.userId.equals(userId),
    );
    if (goal == null) {
      throw ArgumentError.value(goalId, 'goalId', 'Goal not found');
    }
    return goal;
  }
}
