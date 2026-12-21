import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';
import '../services/rate_limiter.dart';

class DebtEndpoint extends Endpoint {
  Future<List<DebtRecord>> list(
    Session session, {
    DebtDirection? direction,
    String? personName,
  }) async {
    final userId = requireUserId(session);
    final rows = await DebtRecord.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final now = DateTime.now().toUtc();
    final search = personName?.trim().toLowerCase();
    final filtered = rows
        .map((r) => r.copyWith(status: effectiveDebtStatus(r, now)))
        .where((r) {
          if (direction != null && r.direction != direction) return false;
          if (search != null &&
              search.isNotEmpty &&
              !r.personName.toLowerCase().contains(search)) {
            return false;
          }
          return true;
        })
        .toList();
    filtered.sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    return filtered;
  }

  Future<DebtSummary> summary(Session session) async {
    final userId = requireUserId(session);
    return debtSummaryFor(session, userId);
  }

  Future<List<PersonDebtProfile>> people(Session session) async {
    final userId = requireUserId(session);
    return personDebtProfilesFor(session, userId);
  }

  Future<List<DebtRepayment>> repayments(Session session, int debtId) async {
    final userId = requireUserId(session);
    await _findDebt(session, userId, debtId);
    final rows = await DebtRepayment.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.debtId.equals(debtId),
    );
    rows.sort((a, b) => b.paidAt.compareTo(a.paidAt));
    return rows;
  }

  Future<DebtRecord> create(
    Session session, {
    required String personName,
    String? personPhone,
    required DebtDirection direction,
    required int principalMinor,
    required String reason,
    String? note,
    DateTime? occurredAt,
    DateTime? dueDate,
  }) async {
    final userId = requireUserId(session);
    RateLimiter.check(userId, 'debt.create', maxRequests: 60);
    await ensureProfile(session, userId);
    final trimmedName = personName.trim();
    if (trimmedName.isEmpty || trimmedName.length > 100) {
      throw ArgumentError.value(
        personName,
        'personName',
        'Must be between 1 and 100 characters',
      );
    }
    if (principalMinor <= 0 || principalMinor > maxAmountMinor) {
      throw ArgumentError.value(
        principalMinor,
        'principalMinor',
        'Must be between 1 and $maxAmountMinor',
      );
    }
    final trimmedReason = reason.trim();
    if (trimmedReason.isEmpty || trimmedReason.length > 200) {
      throw ArgumentError.value(
        reason,
        'reason',
        'Must be between 1 and 200 characters',
      );
    }

    final now = DateTime.now().toUtc();
    final dueUtc = dueDate?.toUtc();
    final initialStatus = (dueUtc != null && dueUtc.isBefore(now))
        ? DebtStatus.overdue
        : DebtStatus.pending;

    return DebtRecord.db.insertRow(
      session,
      DebtRecord(
        userId: userId,
        personName: trimmedName,
        personPhone: personPhone?.trim().isEmpty == true
            ? null
            : personPhone?.trim(),
        direction: direction,
        principalMinor: principalMinor,
        repaidMinor: 0,
        reason: trimmedReason,
        note: note?.trim().isEmpty == true ? null : note?.trim(),
        occurredAt: (occurredAt ?? now).toUtc(),
        dueDate: dueUtc,
        status: initialStatus,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<DebtRecord> recordRepayment(
    Session session, {
    required int debtId,
    required int amountMinor,
    String? note,
    DateTime? paidAt,
  }) async {
    final userId = requireUserId(session);
    if (amountMinor <= 0) {
      throw ArgumentError.value(amountMinor, 'amountMinor', 'Must be positive');
    }

    final now = DateTime.now().toUtc();
    final updated = await session.db.transaction((tx) async {
      final debt = await DebtRecord.db.findFirstRow(
        session,
        where: (t) => t.id.equals(debtId) & t.userId.equals(userId),
        transaction: tx,
      );
      if (debt == null) {
        throw ArgumentError.value(debtId, 'debtId', 'Debt record not found');
      }
      final remaining = debt.principalMinor - debt.repaidMinor;
      if (remaining <= 0) {
        throw ArgumentError.value(
          debtId,
          'debtId',
          'Debt is already fully settled',
        );
      }
      if (amountMinor > remaining) {
        throw ArgumentError.value(
          amountMinor,
          'amountMinor',
          'Repayment exceeds remaining balance ($remaining)',
        );
      }

      await DebtRepayment.db.insertRow(
        session,
        DebtRepayment(
          userId: userId,
          debtId: debtId,
          amountMinor: amountMinor,
          note: note?.trim().isEmpty == true ? null : note?.trim(),
          paidAt: (paidAt ?? now).toUtc(),
          createdAt: now,
        ),
        transaction: tx,
      );

      final nextRepaid = debt.repaidMinor + amountMinor;
      final provisional = debt.copyWith(repaidMinor: nextRepaid);
      final nextStatus = effectiveDebtStatus(provisional, now);

      return DebtRecord.db.updateRow(
        session,
        provisional.copyWith(
          status: nextStatus,
          updatedAt: now,
        ),
        transaction: tx,
      );
    });

    return updated;
  }

  Future<void> delete(Session session, int debtId) async {
    final userId = requireUserId(session);
    await session.db.transaction((tx) async {
      final debt = await DebtRecord.db.findFirstRow(
        session,
        where: (t) => t.id.equals(debtId) & t.userId.equals(userId),
        transaction: tx,
      );
      if (debt == null) return;
      final repayments = await DebtRepayment.db.find(
        session,
        where: (t) => t.userId.equals(userId) & t.debtId.equals(debtId),
        transaction: tx,
      );
      for (final repayment in repayments) {
        await DebtRepayment.db.deleteRow(session, repayment, transaction: tx);
      }
      await DebtRecord.db.deleteRow(session, debt, transaction: tx);
    });
  }

  Future<DebtRecord> _findDebt(
    Session session,
    UuidValue userId,
    int debtId,
  ) async {
    final debt = await DebtRecord.db.findFirstRow(
      session,
      where: (t) => t.id.equals(debtId) & t.userId.equals(userId),
    );
    if (debt == null) {
      throw ArgumentError.value(debtId, 'debtId', 'Debt record not found');
    }
    return debt;
  }
}
