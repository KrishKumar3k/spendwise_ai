import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';

class CategoryEndpoint extends Endpoint {
  Future<List<ExpenseCategory>> list(Session session) async {
    final userId = requireUserId(session);
    await ensureProfile(session, userId);
    return categoriesFor(session, userId);
  }

  Future<ExpenseCategory> create(
    Session session, {
    required String name,
    String icon = 'category',
    String colorHex = '#146B4A',
    int? monthlyLimitMinor,
    CategoryKind kind = CategoryKind.expense,
  }) async {
    final userId = requireUserId(session);
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Cannot be empty');
    }
    if (monthlyLimitMinor != null && monthlyLimitMinor < 0) {
      throw ArgumentError.value(
        monthlyLimitMinor,
        'monthlyLimitMinor',
        'Must not be negative',
      );
    }
    return ExpenseCategory.db.insertRow(
      session,
      ExpenseCategory(
        userId: userId,
        name: trimmed,
        icon: icon,
        colorHex: colorHex,
        monthlyLimitMinor: monthlyLimitMinor,
        kind: kind,
        isDefault: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<ExpenseCategory> update(
    Session session, {
    required int categoryId,
    String? name,
    String? icon,
    String? colorHex,
    int? monthlyLimitMinor,
    CategoryKind? kind,
  }) async {
    final userId = requireUserId(session);
    final category = await ExpenseCategory.db.findFirstRow(
      session,
      where: (t) => t.id.equals(categoryId) & t.userId.equals(userId),
    );
    if (category == null) {
      throw ArgumentError.value(categoryId, 'categoryId', 'Category not found');
    }
    if (monthlyLimitMinor != null && monthlyLimitMinor < 0) {
      throw ArgumentError.value(
        monthlyLimitMinor,
        'monthlyLimitMinor',
        'Must not be negative',
      );
    }
    final updated = category.copyWith(
      name: (name?.trim().isEmpty ?? true) ? category.name : name!.trim(),
      icon: icon ?? category.icon,
      colorHex: colorHex ?? category.colorHex,
      monthlyLimitMinor: monthlyLimitMinor ?? category.monthlyLimitMinor,
      kind: kind ?? category.kind,
    );
    return ExpenseCategory.db.updateRow(session, updated);
  }

  Future<void> delete(Session session, int categoryId) async {
    final userId = requireUserId(session);
    final category = await ExpenseCategory.db.findFirstRow(
      session,
      where: (t) => t.id.equals(categoryId) & t.userId.equals(userId),
    );
    if (category == null) return;
    if (category.isDefault) {
      throw ArgumentError.value(
        categoryId,
        'categoryId',
        'Default categories cannot be deleted',
      );
    }
    final transactions = await SpendTransaction.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.categoryId.equals(categoryId),
    );
    for (final transaction in transactions) {
      await SpendTransaction.db.updateRow(
        session,
        transaction.copyWith(categoryId: null),
      );
    }
    final budgets = await Budget.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.categoryId.equals(categoryId),
    );
    for (final budget in budgets) {
      await Budget.db.deleteRow(session, budget);
    }
    await ExpenseCategory.db.deleteRow(session, category);
  }
}
