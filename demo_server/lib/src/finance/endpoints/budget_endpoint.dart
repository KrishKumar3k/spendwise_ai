import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';

class BudgetEndpoint extends Endpoint {
  Future<List<Budget>> listForMonth(
    Session session,
    String monthKey,
  ) async {
    final userId = requireUserId(session);
    _validateMonth(monthKey);
    final budgets = await Budget.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.monthKey.equals(monthKey),
    );
    budgets.sort((a, b) => (a.categoryId ?? -1).compareTo(b.categoryId ?? -1));
    return budgets;
  }

  Future<Budget> setBudget(
    Session session, {
    required String monthKey,
    required int limitMinor,
    int? categoryId,
  }) async {
    final userId = requireUserId(session);
    _validateMonth(monthKey);
    if (limitMinor <= 0) {
      throw ArgumentError.value(limitMinor, 'limitMinor', 'Must be positive');
    }
    if (categoryId != null) {
      final category = await ExpenseCategory.db.findFirstRow(
        session,
        where: (t) => t.id.equals(categoryId) & t.userId.equals(userId),
      );
      if (category == null) {
        throw ArgumentError.value(
          categoryId,
          'categoryId',
          'Category not found',
        );
      }
    }

    final budgets = await Budget.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.monthKey.equals(monthKey),
    );
    Budget? existing;
    for (final budget in budgets) {
      if (budget.categoryId == categoryId) {
        existing = budget;
        break;
      }
    }
    if (existing != null) {
      return Budget.db.updateRow(
        session,
        existing.copyWith(limitMinor: limitMinor),
      );
    }
    return Budget.db.insertRow(
      session,
      Budget(
        userId: userId,
        categoryId: categoryId,
        monthKey: monthKey,
        limitMinor: limitMinor,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<void> remove(Session session, int budgetId) async {
    final userId = requireUserId(session);
    final budget = await Budget.db.findFirstRow(
      session,
      where: (t) => t.id.equals(budgetId) & t.userId.equals(userId),
    );
    if (budget != null) {
      await Budget.db.deleteRow(session, budget);
    }
  }

  Future<List<BudgetStatus>> status(
    Session session,
    String monthKey,
  ) async {
    final userId = requireUserId(session);
    _validateMonth(monthKey);
    return budgetStatusesFor(session, userId, monthKey);
  }

  Future<SafeToSpend> safeToSpend(
    Session session, {
    String? monthKey,
  }) async {
    final userId = requireUserId(session);
    if (monthKey != null) _validateMonth(monthKey);
    return safeToSpendFor(session, userId, monthKey: monthKey);
  }

  Future<CashFlowForecast> forecast(
    Session session, {
    String? monthKey,
  }) async {
    final userId = requireUserId(session);
    if (monthKey != null) _validateMonth(monthKey);
    return cashFlowForecastFor(session, userId, monthKey: monthKey);
  }

  Future<MonthlyAnalytics> analytics(
    Session session,
    String monthKey,
  ) async {
    final userId = requireUserId(session);
    _validateMonth(monthKey);
    return analyticsFor(session, userId, monthKey);
  }
}

void _validateMonth(String monthKey) {
  if (!RegExp(r'^\d{4}-\d{2}$').hasMatch(monthKey)) {
    throw ArgumentError.value(monthKey, 'monthKey', 'Expected YYYY-MM');
  }
  final month = int.parse(monthKey.substring(5, 7));
  if (month < 1 || month > 12) {
    throw ArgumentError.value(monthKey, 'monthKey', 'Invalid month');
  }
}
