import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';

class BillEndpoint extends Endpoint {
  Future<List<RecurringBill>> list(Session session) async {
    final userId = requireUserId(session);
    final bills = await RecurringBill.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    bills.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return bills;
  }

  Future<RecurringBill> create(
    Session session, {
    required String name,
    required int amountMinor,
    required DateTime dueDate,
    BillFrequency frequency = BillFrequency.monthly,
    int reminderDaysBefore = 3,
  }) async {
    final userId = requireUserId(session);
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Cannot be empty');
    }
    if (amountMinor <= 0) {
      throw ArgumentError.value(amountMinor, 'amountMinor', 'Must be positive');
    }
    if (reminderDaysBefore < 0) {
      throw ArgumentError.value(
        reminderDaysBefore,
        'reminderDaysBefore',
        'Must not be negative',
      );
    }
    return RecurringBill.db.insertRow(
      session,
      RecurringBill(
        userId: userId,
        name: trimmed,
        amountMinor: amountMinor,
        dueDate: dueDate.toUtc(),
        frequency: frequency,
        reminderDaysBefore: reminderDaysBefore,
        isPaid: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<RecurringBill> update(
    Session session, {
    required int billId,
    String? name,
    int? amountMinor,
    DateTime? dueDate,
    BillFrequency? frequency,
    int? reminderDaysBefore,
  }) async {
    final userId = requireUserId(session);
    if (amountMinor != null && amountMinor <= 0) {
      throw ArgumentError.value(amountMinor, 'amountMinor', 'Must be positive');
    }
    final bill = await _findBill(session, userId, billId);
    return RecurringBill.db.updateRow(
      session,
      bill.copyWith(
        name: (name?.trim().isEmpty ?? true) ? bill.name : name!.trim(),
        amountMinor: amountMinor ?? bill.amountMinor,
        dueDate: dueDate?.toUtc() ?? bill.dueDate,
        frequency: frequency ?? bill.frequency,
        reminderDaysBefore: reminderDaysBefore ?? bill.reminderDaysBefore,
      ),
    );
  }

  Future<RecurringBill> markPaid(
    Session session, {
    required int billId,
    bool createExpense = false,
  }) async {
    final userId = requireUserId(session);
    final bill = await _findBill(session, userId, billId);
    if (bill.isPaid) return bill;
    final now = DateTime.now().toUtc();

    final categories = createExpense
        ? await categoriesFor(session, userId)
        : const <ExpenseCategory>[];
    int? categoryId;
    for (final category in categories) {
      if (category.name == 'Other' && category.kind == CategoryKind.expense) {
        categoryId = category.id;
        break;
      }
    }

    final updated = await session.db.transaction((tx) async {
      final paid = await RecurringBill.db.updateRow(
        session,
        bill.copyWith(isPaid: true, lastPaidAt: now),
        transaction: tx,
      );

      if (bill.frequency != BillFrequency.once) {
        final nextDate = nextDueDate(bill.dueDate.toUtc(), bill.frequency);
        final existingNext = await RecurringBill.db.findFirstRow(
          session,
          where: (t) =>
              t.userId.equals(userId) &
              t.name.equals(bill.name) &
              t.dueDate.equals(nextDate) &
              t.isPaid.equals(false),
          transaction: tx,
        );
        if (existingNext == null) {
          await RecurringBill.db.insertRow(
            session,
            RecurringBill(
              userId: userId,
              name: bill.name,
              amountMinor: bill.amountMinor,
              dueDate: nextDate,
              frequency: bill.frequency,
              reminderDaysBefore: bill.reminderDaysBefore,
              isPaid: false,
              createdAt: now,
            ),
            transaction: tx,
          );
        }
      }

      if (createExpense) {
        await createTransactionRecord(
          session,
          userId,
          amountMinor: bill.amountMinor,
          description: bill.name,
          type: TransactionType.expense,
          categoryId: categoryId,
          occurredAt: now,
          dbTransaction: tx,
        );
      }
      return paid;
    });

    if (createExpense && categoryId != null) {
      await maybeBudgetNotification(session, userId, categoryId);
    }
    return updated;
  }

  Future<void> delete(Session session, int billId) async {
    final userId = requireUserId(session);
    final bill = await _findBill(session, userId, billId);
    await RecurringBill.db.deleteRow(session, bill);
  }

  Future<List<UpcomingBill>> upcoming(Session session) async {
    final userId = requireUserId(session);
    final bills = await RecurringBill.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.isPaid.equals(false),
    );
    final now = DateTime.now().toUtc();
    final today = DateTime.utc(now.year, now.month, now.day);
    final result = bills.map((bill) {
      final due = bill.dueDate.toUtc();
      final dueDay = DateTime.utc(due.year, due.month, due.day);
      final days = dueDay.difference(today).inDays;
      return UpcomingBill(
        bill: bill,
        daysUntilDue: days,
        reminderDue: days <= bill.reminderDaysBefore,
      );
    }).toList();
    result.sort((a, b) => a.bill.dueDate.compareTo(b.bill.dueDate));
    return result;
  }

  Future<int> syncReminders(Session session) async {
    final userId = requireUserId(session);
    final upcomingBills = await upcoming(session);
    final now = DateTime.now().toUtc();
    var created = 0;
    for (final item in upcomingBills) {
      if (!item.reminderDue) continue;
      final title = 'Bill due soon: ${item.bill.name}';
      final existing = await AppNotification.db.find(
        session,
        where: (t) =>
            t.userId.equals(userId) &
            t.title.equals(title) &
            t.createdAt.between(now.subtract(const Duration(hours: 12)), now),
      );
      if (existing.isNotEmpty) continue;
      final timing = item.daysUntilDue < 0
          ? '${-item.daysUntilDue} day(s) overdue'
          : item.daysUntilDue == 0
          ? 'due today'
          : 'due in ${item.daysUntilDue} day(s)';
      await pushNotification(
        session,
        userId,
        title: title,
        message: '${item.bill.name} is $timing.',
        type: NotificationType.bill,
      );
      created++;
    }
    return created;
  }

  Future<RecurringBill> _findBill(
    Session session,
    UuidValue userId,
    int billId,
  ) async {
    final bill = await RecurringBill.db.findFirstRow(
      session,
      where: (t) => t.id.equals(billId) & t.userId.equals(userId),
    );
    if (bill == null) {
      throw ArgumentError.value(billId, 'billId', 'Bill not found');
    }
    return bill;
  }
}
