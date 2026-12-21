import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

const defaultCategories = [
  (name: 'Food & Dining', icon: 'restaurant', color: '#E76F51', limit: 450000),
  (name: 'Groceries', icon: 'shopping_basket', color: '#2A9D8F', limit: 300000),
  (name: 'Rent', icon: 'home', color: '#264653', limit: 800000),
  (name: 'Transport', icon: 'commute', color: '#457B9D', limit: 180000),
  (
    name: 'Books & Supplies',
    icon: 'menu_book',
    color: '#8E7DBE',
    limit: 150000,
  ),
  (name: 'Fun & Social', icon: 'celebration', color: '#F4A261', limit: 200000),
  (name: 'Health', icon: 'favorite', color: '#D62828', limit: 120000),
  (
    name: 'Subscriptions',
    icon: 'subscriptions',
    color: '#6D597A',
    limit: 100000,
  ),
  (name: 'Other', icon: 'more_horiz', color: '#6B705C', limit: 100000),
];

UuidValue requireUserId(Session session) {
  final auth = session.authenticated;
  if (auth == null) {
    throw NotAuthorizedException(
      reason: AuthenticationFailureReason.unauthenticated,
    );
  }
  return UuidValue.withValidation(auth.userIdentifier);
}

String monthKeyFor(DateTime date) {
  final value = date.toUtc();
  return '${value.year}-${value.month.toString().padLeft(2, '0')}';
}

String currentMonthKey() => monthKeyFor(DateTime.now().toUtc());

DateTime monthStart(String monthKey) {
  final parts = monthKey.split('-');
  return DateTime.utc(int.parse(parts[0]), int.parse(parts[1]));
}

DateTime monthEnd(String monthKey) {
  final start = monthStart(monthKey);
  return DateTime.utc(start.year, start.month + 1);
}

bool isInMonth(DateTime date, String monthKey) {
  final value = date.toUtc();
  final start = monthStart(monthKey);
  return !value.isBefore(start) && value.isBefore(monthEnd(monthKey));
}

Future<UserProfile> ensureProfile(
  Session session,
  UuidValue userId, {
  String? email,
}) async {
  final existing = await UserProfile.db.findFirstRow(
    session,
    where: (t) => t.userId.equals(userId),
  );
  if (existing != null) return existing;

  try {
    final profile = await UserProfile.db.insertRow(
      session,
      UserProfile(
        userId: userId,
        displayName: 'Student',
        email: email,
        monthlyIncomeMinor: 0,
        currencyCode: 'INR',
        onboardingComplete: false,
        riskTolerance: 'balanced',
        createdAt: DateTime.now().toUtc(),
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    await seedDefaults(session, userId);
    await pushNotification(
      session,
      userId,
      title: 'Welcome to SpendWise AI',
      message:
          'Add your first transaction or ask the AI coach where your money is going.',
      type: NotificationType.system,
    );
    return profile;
  } catch (_) {
    final concurrent = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (concurrent != null) return concurrent;
    rethrow;
  }
}

Future<void> seedDefaults(Session session, UuidValue userId) async {
  final walletCount = await Wallet.db.count(
    session,
    where: (t) => t.userId.equals(userId),
  );
  if (walletCount == 0) {
    await Wallet.db.insertRow(
      session,
      Wallet(
        userId: userId,
        name: 'Main wallet',
        type: WalletType.bank,
        balanceMinor: 0,
        isDefault: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  final categoryCount = await ExpenseCategory.db.count(
    session,
    where: (t) => t.userId.equals(userId),
  );
  if (categoryCount == 0) {
    for (final category in defaultCategories) {
      await ExpenseCategory.db.insertRow(
        session,
        ExpenseCategory(
          userId: userId,
          name: category.name,
          icon: category.icon,
          colorHex: category.color,
          monthlyLimitMinor: category.limit,
          kind: CategoryKind.expense,
          isDefault: true,
          createdAt: DateTime.now().toUtc(),
        ),
      );
    }
    await ExpenseCategory.db.insertRow(
      session,
      ExpenseCategory(
        userId: userId,
        name: 'Income',
        icon: 'payments',
        colorHex: '#146B4A',
        kind: CategoryKind.income,
        isDefault: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}

Future<List<ExpenseCategory>> categoriesFor(
  Session session,
  UuidValue userId,
) async {
  final categories = await ExpenseCategory.db.find(
    session,
    where: (t) => t.userId.equals(userId),
  );
  categories.sort((a, b) => a.name.compareTo(b.name));
  return categories;
}

Future<List<SpendTransaction>> transactionsFor(
  Session session,
  UuidValue userId,
) async {
  final transactions = await SpendTransaction.db.find(
    session,
    where: (t) => t.userId.equals(userId),
    limit: 5000,
  );
  transactions.sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
  return transactions;
}

const int maxAmountMinor = 100000000000; // ₹100 crore upper bound

Future<List<SpendTransaction>> monthTransactions(
  Session session,
  UuidValue userId,
  String monthKey,
) async {
  final start = monthStart(monthKey);
  final end = monthEnd(monthKey);
  final transactions = await SpendTransaction.db.find(
    session,
    where: (t) =>
        t.userId.equals(userId) &
        (t.occurredAt >= start) &
        (t.occurredAt < end),
    limit: 5000,
  );
  transactions.sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
  return transactions;
}

Map<int?, int> spentByCategory(List<SpendTransaction> transactions) {
  final result = <int?, int>{};
  for (final transaction in transactions) {
    if (transaction.type != TransactionType.expense) continue;
    result[transaction.categoryId] =
        (result[transaction.categoryId] ?? 0) + transaction.amountMinor;
  }
  return result;
}

List<CategorySpend> categorySpendingFor(
  List<SpendTransaction> transactions,
  List<ExpenseCategory> categories,
) {
  final categoryMap = {
    for (final category in categories) category.id: category,
  };
  final spent = spentByCategory(transactions);
  final result = <CategorySpend>[];
  spent.forEach((categoryId, amount) {
    final category = categoryMap[categoryId];
    result.add(
      CategorySpend(
        categoryId: categoryId,
        name: category?.name ?? 'Uncategorised',
        colorHex: category?.colorHex ?? '#9AA09A',
        spentMinor: amount,
        limitMinor: category?.monthlyLimitMinor,
      ),
    );
  });
  result.sort((a, b) => b.spentMinor.compareTo(a.spentMinor));
  return result;
}

Future<SafeToSpend> safeToSpendFor(
  Session session,
  UuidValue userId, {
  String? monthKey,
}) async {
  final profile = await ensureProfile(session, userId);
  final month = monthKey ?? currentMonthKey();
  final transactions = await monthTransactions(session, userId, month);
  final monthIncome = transactions
      .where((t) => t.type == TransactionType.income)
      .fold<int>(0, (sum, t) => sum + t.amountMinor);
  final monthExpense = transactions
      .where((t) => t.type == TransactionType.expense)
      .fold<int>(0, (sum, t) => sum + t.amountMinor);

  final bills = await RecurringBill.db.find(
    session,
    where: (t) => t.userId.equals(userId) & t.isPaid.equals(false),
  );
  final now = DateTime.now().toUtc();
  final end = monthEnd(month);
  final pendingBills = bills
      .where(
        (bill) =>
            !bill.dueDate.toUtc().isBefore(now) &&
            bill.dueDate.toUtc().isBefore(end),
      )
      .fold<int>(0, (sum, bill) => sum + bill.amountMinor);

  final expectedIncome = profile.monthlyIncomeMinor > 0
      ? profile.monthlyIncomeMinor
      : monthIncome;
  final available = expectedIncome - monthExpense - pendingBills;
  final start = monthStart(month);
  final totalDays = end.difference(start).inDays;
  final daysRemaining = max(
    1,
    totalDays - now.difference(start).inDays,
  );
  final daily = available <= 0 ? 0 : available ~/ daysRemaining;

  return SafeToSpend(
    amountMinor: max(0, available),
    dailyLimitMinor: daily,
    daysRemaining: daysRemaining,
    isOverspent: available < 0,
    explanation: available < 0
        ? 'Your planned spending is above your expected income this month.'
        : 'Based on expected income, logged spending, and unpaid bills this month.',
  );
}

Future<DashboardSummary> dashboardFor(
  Session session,
  UuidValue userId,
) async {
  final profile = await ensureProfile(session, userId);
  final wallets = await Wallet.db.find(
    session,
    where: (t) => t.userId.equals(userId),
  );
  final month = currentMonthKey();
  final transactions = await monthTransactions(session, userId, month);
  final categories = await categoriesFor(session, userId);
  final goals = await SavingsGoal.db.find(
    session,
    where: (t) => t.userId.equals(userId),
  );
  final bills = await RecurringBill.db.find(
    session,
    where: (t) => t.userId.equals(userId) & t.isPaid.equals(false),
  );
  final now = DateTime.now().toUtc();
  final upcomingBills = bills
      .where(
        (bill) =>
            !bill.dueDate.toUtc().isBefore(now) &&
            bill.dueDate.toUtc().isBefore(now.add(const Duration(days: 14))),
      )
      .length;

  final monthIncome = transactions
      .where((t) => t.type == TransactionType.income)
      .fold<int>(0, (sum, t) => sum + t.amountMinor);
  final monthExpense = transactions
      .where((t) => t.type == TransactionType.expense)
      .fold<int>(0, (sum, t) => sum + t.amountMinor);
  final safe = await safeToSpendFor(session, userId);
  final debtSummary = await debtSummaryFor(session, userId);
  final unread = await AppNotification.db.count(
    session,
    where: (t) => t.userId.equals(userId) & t.isRead.equals(false),
  );

  return DashboardSummary(
    totalBalanceMinor: wallets.fold<int>(0, (sum, w) => sum + w.balanceMinor),
    monthIncomeMinor: monthIncome,
    monthExpenseMinor: monthExpense,
    savingsMinor: goals.fold<int>(0, (sum, goal) => sum + goal.savedMinor),
    safeToSpendMinor: safe.amountMinor,
    receivableMinor: debtSummary.receivableMinor,
    payableMinor: debtSummary.payableMinor,
    upcomingBills: upcomingBills,
    activeGoals: goals.where((g) => g.status == GoalStatus.active).length,
    unreadNotifications: unread,
    profileComplete: profile.onboardingComplete,
    currencyCode: profile.currencyCode,
    categorySpending: categorySpendingFor(transactions, categories),
  );
}

Future<List<BudgetStatus>> budgetStatusesFor(
  Session session,
  UuidValue userId,
  String monthKey,
) async {
  final transactions = await monthTransactions(session, userId, monthKey);
  final categories = await categoriesFor(session, userId);
  final categoryMap = {
    for (final category in categories) category.id: category,
  };
  final budgets = await Budget.db.find(
    session,
    where: (t) => t.userId.equals(userId) & t.monthKey.equals(monthKey),
  );
  final spent = spentByCategory(transactions);
  final monthExpense = transactions
      .where((t) => t.type == TransactionType.expense)
      .fold<int>(0, (sum, t) => sum + t.amountMinor);
  final statuses = <BudgetStatus>[];
  final usedCategoryIds = <int?>{};

  for (final budget in budgets) {
    usedCategoryIds.add(budget.categoryId);
    final category = categoryMap[budget.categoryId];
    final amount = budget.categoryId == null
        ? monthExpense
        : spent[budget.categoryId] ?? 0;
    final remaining = budget.limitMinor - amount;
    statuses.add(
      BudgetStatus(
        budgetId: budget.id,
        categoryId: budget.categoryId,
        name: category?.name ?? 'All spending',
        colorHex: category?.colorHex ?? '#16130F',
        limitMinor: budget.limitMinor,
        spentMinor: amount,
        remainingMinor: remaining,
        percentUsed: budget.limitMinor <= 0
            ? 0
            : (amount * 100 / budget.limitMinor).round(),
        isOverBudget: amount > budget.limitMinor,
      ),
    );
  }

  for (final category in categories) {
    if (category.kind != CategoryKind.expense) continue;
    if (category.monthlyLimitMinor == null) continue;
    if (usedCategoryIds.contains(category.id)) continue;
    final amount = spent[category.id] ?? 0;
    final limit = category.monthlyLimitMinor!;
    statuses.add(
      BudgetStatus(
        categoryId: category.id,
        name: category.name,
        colorHex: category.colorHex,
        limitMinor: limit,
        spentMinor: amount,
        remainingMinor: limit - amount,
        percentUsed: limit <= 0 ? 0 : (amount * 100 / limit).round(),
        isOverBudget: amount > limit,
      ),
    );
  }

  statuses.sort((a, b) => b.percentUsed.compareTo(a.percentUsed));
  return statuses;
}

Future<MonthlyAnalytics> analyticsFor(
  Session session,
  UuidValue userId,
  String monthKey,
) async {
  final transactions = await monthTransactions(session, userId, monthKey);
  final categories = await categoriesFor(session, userId);
  final income = transactions
      .where((t) => t.type == TransactionType.income)
      .fold<int>(0, (sum, t) => sum + t.amountMinor);
  final expense = transactions
      .where((t) => t.type == TransactionType.expense)
      .fold<int>(0, (sum, t) => sum + t.amountMinor);
  final net = income - expense;
  final merchantTotals = <String, int>{};
  final dailyTotals = <String, int>{};

  for (final transaction in transactions) {
    if (transaction.type != TransactionType.expense) continue;
    final merchant = transaction.merchant?.trim();
    if (merchant != null && merchant.isNotEmpty) {
      merchantTotals[merchant] =
          (merchantTotals[merchant] ?? 0) + transaction.amountMinor;
    }
    final date = transaction.occurredAt.toUtc();
    final key = date.day.toString().padLeft(2, '0');
    dailyTotals[key] = (dailyTotals[key] ?? 0) + transaction.amountMinor;
  }

  String? topMerchant;
  var topMerchantAmount = 0;
  merchantTotals.forEach((merchant, amount) {
    if (amount > topMerchantAmount) {
      topMerchant = merchant;
      topMerchantAmount = amount;
    }
  });

  final start = monthStart(monthKey);
  final end = monthEnd(monthKey);
  final dailySpending = <DailySpend>[];
  for (
    var day = start;
    day.isBefore(end);
    day = day.add(const Duration(days: 1))
  ) {
    final key = day.day.toString().padLeft(2, '0');
    dailySpending.add(
      DailySpend(date: day, amountMinor: dailyTotals[key] ?? 0),
    );
  }

  return MonthlyAnalytics(
    monthKey: monthKey,
    incomeMinor: income,
    expenseMinor: expense,
    netMinor: net,
    savingsRatePercent: income <= 0 ? 0 : max(0, (net * 100 / income).round()),
    transactionCount: transactions.length,
    topMerchant: topMerchant,
    categorySpending: categorySpendingFor(transactions, categories),
    dailySpending: dailySpending,
  );
}

Future<void> pushNotification(
  Session session,
  UuidValue userId, {
  required String title,
  required String message,
  required NotificationType type,
}) async {
  await AppNotification.db.insertRow(
    session,
    AppNotification(
      userId: userId,
      title: title,
      message: message,
      type: type,
      isRead: false,
      createdAt: DateTime.now().toUtc(),
    ),
  );
}

Future<void> maybeBudgetNotification(
  Session session,
  UuidValue userId,
  int categoryId,
) async {
  final category = await ExpenseCategory.db.findFirstRow(
    session,
    where: (t) => t.id.equals(categoryId) & t.userId.equals(userId),
  );
  if (category == null) return;

  final month = currentMonthKey();
  final transactions = await monthTransactions(session, userId, month);
  final spent = spentByCategory(transactions)[categoryId] ?? 0;
  final budgets = await Budget.db.find(
    session,
    where: (t) => t.userId.equals(userId) & t.monthKey.equals(month),
  );
  Budget? categoryBudget;
  for (final budget in budgets) {
    if (budget.categoryId == categoryId) {
      categoryBudget = budget;
      break;
    }
  }
  final limit = categoryBudget?.limitMinor ?? category.monthlyLimitMinor;
  if (limit == null || limit <= 0) return;
  if (spent * 100 < limit * 80) return;

  final title = 'Budget alert: ${category.name}';
  final startOfDay = DateTime.now().toUtc();
  final dayStart = DateTime.utc(
    startOfDay.year,
    startOfDay.month,
    startOfDay.day,
  );
  final existing = await AppNotification.db.find(
    session,
    where: (t) =>
        t.userId.equals(userId) &
        t.title.equals(title) &
        t.createdAt.between(dayStart, DateTime.now().toUtc()),
  );
  if (existing.isNotEmpty) return;

  await pushNotification(
    session,
    userId,
    title: title,
    message: spent > limit
        ? 'You have crossed your ${category.name} limit. Consider pausing non-essential spending.'
        : 'You have used ${(spent * 100 / limit).round()}% of your ${category.name} budget.',
    type: NotificationType.budget,
  );
}

DateTime nextDueDate(DateTime from, BillFrequency frequency) {
  switch (frequency) {
    case BillFrequency.once:
      return from;
    case BillFrequency.weekly:
      return from.add(const Duration(days: 7));
    case BillFrequency.monthly:
      return DateTime.utc(from.year, from.month + 1, from.day);
    case BillFrequency.yearly:
      return DateTime.utc(from.year + 1, from.month, from.day);
  }
}

Future<List<Wallet>> walletsFor(
  Session session,
  UuidValue userId,
) async {
  final wallets = await Wallet.db.find(
    session,
    where: (t) => t.userId.equals(userId),
  );
  wallets.sort((a, b) {
    if (a.isDefault == b.isDefault) return a.createdAt.compareTo(b.createdAt);
    return a.isDefault ? -1 : 1;
  });
  return wallets;
}

Future<Wallet> defaultWalletFor(
  Session session,
  UuidValue userId,
) async {
  final wallets = await walletsFor(session, userId);
  for (final wallet in wallets) {
    if (wallet.isDefault) return wallet;
  }
  if (wallets.isNotEmpty) return wallets.first;
  return Wallet.db.insertRow(
    session,
    Wallet(
      userId: userId,
      name: 'Main wallet',
      type: WalletType.bank,
      balanceMinor: 0,
      isDefault: true,
      createdAt: DateTime.now().toUtc(),
    ),
  );
}

int _walletDeltaFor(TransactionType type, int amountMinor) {
  switch (type) {
    case TransactionType.income:
    case TransactionType.refund:
      return amountMinor;
    case TransactionType.expense:
    case TransactionType.transfer:
      return -amountMinor;
  }
}

Future<SpendTransaction> createTransactionRecord(
  Session session,
  UuidValue userId, {
  required int amountMinor,
  required String description,
  required TransactionType type,
  int? categoryId,
  int? walletId,
  int? toWalletId,
  String? merchant,
  DateTime? occurredAt,
  String? note,
  Transaction? dbTransaction,
}) async {
  if (amountMinor <= 0 || amountMinor > maxAmountMinor) {
    throw ArgumentError.value(
      amountMinor,
      'amountMinor',
      'Must be between 1 and $maxAmountMinor',
    );
  }
  final trimmed = description.trim();
  if (trimmed.isEmpty || trimmed.length > 200) {
    throw ArgumentError.value(
      description,
      'description',
      'Must be between 1 and 200 characters',
    );
  }
  if (merchant != null && merchant.trim().length > 120) {
    throw ArgumentError.value(merchant, 'merchant', 'Max 120 characters');
  }
  if (note != null && note.trim().length > 500) {
    throw ArgumentError.value(note, 'note', 'Max 500 characters');
  }

  Future<SpendTransaction> run(Transaction tx) async {
    Wallet? wallet;
    if (walletId != null) {
      wallet = await Wallet.db.findFirstRow(
        session,
        where: (t) => t.id.equals(walletId) & t.userId.equals(userId),
        transaction: tx,
      );
      if (wallet == null) {
        throw ArgumentError.value(walletId, 'walletId', 'Wallet not found');
      }
    } else {
      wallet = await defaultWalletFor(session, userId);
    }

    Wallet? destinationWallet;
    if (type == TransactionType.transfer) {
      if (toWalletId == null || toWalletId == wallet.id) {
        throw ArgumentError.value(
          toWalletId,
          'toWalletId',
          'A distinct destination wallet is required for transfers',
        );
      }
      destinationWallet = await Wallet.db.findFirstRow(
        session,
        where: (t) => t.id.equals(toWalletId) & t.userId.equals(userId),
        transaction: tx,
      );
      if (destinationWallet == null) {
        throw ArgumentError.value(
          toWalletId,
          'toWalletId',
          'Destination wallet not found',
        );
      }
    }

    if (categoryId != null) {
      final category = await ExpenseCategory.db.findFirstRow(
        session,
        where: (t) => t.id.equals(categoryId) & t.userId.equals(userId),
        transaction: tx,
      );
      if (category == null) {
        throw ArgumentError.value(
          categoryId,
          'categoryId',
          'Category not found',
        );
      }
    }

    final delta = _walletDeltaFor(type, amountMinor);
    await Wallet.db.updateRow(
      session,
      wallet.copyWith(balanceMinor: wallet.balanceMinor + delta),
      transaction: tx,
    );
    if (destinationWallet != null) {
      await Wallet.db.updateRow(
        session,
        destinationWallet.copyWith(
          balanceMinor: destinationWallet.balanceMinor + amountMinor,
        ),
        transaction: tx,
      );
    }

    return SpendTransaction.db.insertRow(
      session,
      SpendTransaction(
        userId: userId,
        walletId: wallet.id,
        toWalletId: destinationWallet?.id,
        categoryId: categoryId,
        amountMinor: amountMinor,
        type: type,
        description: trimmed,
        merchant: merchant?.trim().isEmpty == true ? null : merchant?.trim(),
        note: note?.trim().isEmpty == true ? null : note?.trim(),
        occurredAt: (occurredAt ?? DateTime.now()).toUtc(),
        createdAt: DateTime.now().toUtc(),
      ),
      transaction: tx,
    );
  }

  final created = dbTransaction != null
      ? await run(dbTransaction)
      : await session.db.transaction(run);

  if (type == TransactionType.expense && categoryId != null) {
    await maybeBudgetNotification(session, userId, categoryId);
  }
  return created;
}

Future<SpendTransaction> updateTransactionRecord(
  Session session,
  UuidValue userId,
  SpendTransaction existing, {
  int? amountMinor,
  String? description,
  TransactionType? type,
  int? categoryId,
  int? walletId,
  int? toWalletId,
  String? merchant,
  DateTime? occurredAt,
  String? note,
}) async {
  final nextAmount = amountMinor ?? existing.amountMinor;
  if (nextAmount <= 0 || nextAmount > maxAmountMinor) {
    throw ArgumentError.value(
      nextAmount,
      'amountMinor',
      'Must be between 1 and $maxAmountMinor',
    );
  }
  final nextDescription = (description ?? existing.description).trim();
  if (nextDescription.isEmpty || nextDescription.length > 200) {
    throw ArgumentError.value(
      description,
      'description',
      'Must be between 1 and 200 characters',
    );
  }
  final nextType = type ?? existing.type;
  final nextWalletId = walletId ?? existing.walletId;
  final nextToWalletId = toWalletId ?? existing.toWalletId;
  final nextCategoryId = categoryId ?? existing.categoryId;

  final updated = await session.db.transaction((tx) async {
    if (existing.walletId != null) {
      final oldWallet = await Wallet.db.findFirstRow(
        session,
        where: (t) => t.id.equals(existing.walletId!) & t.userId.equals(userId),
        transaction: tx,
      );
      if (oldWallet != null) {
        final reversal = -_walletDeltaFor(existing.type, existing.amountMinor);
        await Wallet.db.updateRow(
          session,
          oldWallet.copyWith(balanceMinor: oldWallet.balanceMinor + reversal),
          transaction: tx,
        );
      }
    }
    if (existing.type == TransactionType.transfer &&
        existing.toWalletId != null) {
      final oldDest = await Wallet.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(existing.toWalletId!) & t.userId.equals(userId),
        transaction: tx,
      );
      if (oldDest != null) {
        await Wallet.db.updateRow(
          session,
          oldDest.copyWith(
            balanceMinor: oldDest.balanceMinor - existing.amountMinor,
          ),
          transaction: tx,
        );
      }
    }

    if (nextCategoryId != null) {
      final cat = await ExpenseCategory.db.findFirstRow(
        session,
        where: (t) => t.id.equals(nextCategoryId) & t.userId.equals(userId),
        transaction: tx,
      );
      if (cat == null) {
        throw ArgumentError.value(
          nextCategoryId,
          'categoryId',
          'Category not found',
        );
      }
    }

    if (nextWalletId != null) {
      final newWallet = await Wallet.db.findFirstRow(
        session,
        where: (t) => t.id.equals(nextWalletId) & t.userId.equals(userId),
        transaction: tx,
      );
      if (newWallet == null) {
        throw ArgumentError.value(
          nextWalletId,
          'walletId',
          'Wallet not found',
        );
      }
      final delta = _walletDeltaFor(nextType, nextAmount);
      await Wallet.db.updateRow(
        session,
        newWallet.copyWith(balanceMinor: newWallet.balanceMinor + delta),
        transaction: tx,
      );
    }

    if (nextType == TransactionType.transfer) {
      if (nextToWalletId == null || nextToWalletId == nextWalletId) {
        throw ArgumentError.value(
          nextToWalletId,
          'toWalletId',
          'A distinct destination wallet is required for transfers',
        );
      }
      final newDest = await Wallet.db.findFirstRow(
        session,
        where: (t) => t.id.equals(nextToWalletId) & t.userId.equals(userId),
        transaction: tx,
      );
      if (newDest == null) {
        throw ArgumentError.value(
          nextToWalletId,
          'toWalletId',
          'Destination wallet not found',
        );
      }
      await Wallet.db.updateRow(
        session,
        newDest.copyWith(balanceMinor: newDest.balanceMinor + nextAmount),
        transaction: tx,
      );
    }

    return SpendTransaction.db.updateRow(
      session,
      existing.copyWith(
        walletId: nextWalletId,
        toWalletId: nextType == TransactionType.transfer
            ? nextToWalletId
            : null,
        categoryId: nextCategoryId,
        amountMinor: nextAmount,
        type: nextType,
        description: nextDescription,
        merchant: merchant != null
            ? (merchant.trim().isEmpty ? null : merchant.trim())
            : existing.merchant,
        note: note != null
            ? (note.trim().isEmpty ? null : note.trim())
            : existing.note,
        occurredAt: (occurredAt ?? existing.occurredAt).toUtc(),
      ),
      transaction: tx,
    );
  });

  if (nextType == TransactionType.expense && nextCategoryId != null) {
    await maybeBudgetNotification(session, userId, nextCategoryId);
  }
  return updated;
}

Future<void> removeTransactionRecord(
  Session session,
  UuidValue userId,
  SpendTransaction transaction,
) async {
  await session.db.transaction((tx) async {
    if (transaction.walletId != null) {
      final wallet = await Wallet.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(transaction.walletId!) & t.userId.equals(userId),
        transaction: tx,
      );
      if (wallet != null) {
        final reversal = -_walletDeltaFor(
          transaction.type,
          transaction.amountMinor,
        );
        await Wallet.db.updateRow(
          session,
          wallet.copyWith(balanceMinor: wallet.balanceMinor + reversal),
          transaction: tx,
        );
      }
    }
    if (transaction.type == TransactionType.transfer &&
        transaction.toWalletId != null) {
      final dest = await Wallet.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(transaction.toWalletId!) & t.userId.equals(userId),
        transaction: tx,
      );
      if (dest != null) {
        await Wallet.db.updateRow(
          session,
          dest.copyWith(
            balanceMinor: dest.balanceMinor - transaction.amountMinor,
          ),
          transaction: tx,
        );
      }
    }
    await SpendTransaction.db.deleteRow(session, transaction, transaction: tx);
  });
}

List<SuggestedSettlement> computeMinimumSettlements(
  List<MemberBalance> balances,
) {
  final debtors = <({int id, String name, int amount})>[];
  final creditors = <({int id, String name, int amount})>[];
  for (final balance in balances) {
    if (balance.netMinor < 0) {
      debtors.add((
        id: balance.memberId,
        name: balance.displayName,
        amount: -balance.netMinor,
      ));
    } else if (balance.netMinor > 0) {
      creditors.add((
        id: balance.memberId,
        name: balance.displayName,
        amount: balance.netMinor,
      ));
    }
  }
  debtors.sort((a, b) => b.amount.compareTo(a.amount));
  creditors.sort((a, b) => b.amount.compareTo(a.amount));

  final result = <SuggestedSettlement>[];
  var i = 0;
  var j = 0;
  while (i < debtors.length && j < creditors.length) {
    final d = debtors[i];
    final c = creditors[j];
    final transfer = min(d.amount, c.amount);
    if (transfer > 0) {
      result.add(
        SuggestedSettlement(
          fromMemberId: d.id,
          fromMemberName: d.name,
          toMemberId: c.id,
          toMemberName: c.name,
          amountMinor: transfer,
        ),
      );
    }
    final remDebt = d.amount - transfer;
    final remCredit = c.amount - transfer;
    if (remDebt == 0) {
      i++;
    } else {
      debtors[i] = (id: d.id, name: d.name, amount: remDebt);
    }
    if (remCredit == 0) {
      j++;
    } else {
      creditors[j] = (id: c.id, name: c.name, amount: remCredit);
    }
  }
  return result;
}

DebtStatus effectiveDebtStatus(DebtRecord record, DateTime now) {
  if (record.repaidMinor >= record.principalMinor) {
    return DebtStatus.settled;
  }
  if (record.dueDate != null && record.dueDate!.toUtc().isBefore(now)) {
    return DebtStatus.overdue;
  }
  if (record.repaidMinor > 0) {
    return DebtStatus.partial;
  }
  return DebtStatus.pending;
}

Future<DebtSummary> debtSummaryFor(
  Session session,
  UuidValue userId,
) async {
  final records = await DebtRecord.db.find(
    session,
    where: (t) => t.userId.equals(userId),
  );
  final now = DateTime.now().toUtc();
  var totalLent = 0;
  var totalBorrowed = 0;
  var receivable = 0;
  var payable = 0;
  var overdueReceivable = 0;
  var overduePayable = 0;
  final people = <String>{};

  for (final record in records) {
    people.add(record.personName.trim().toLowerCase());
    final remaining = max(0, record.principalMinor - record.repaidMinor);
    final isOverdue = effectiveDebtStatus(record, now) == DebtStatus.overdue;
    if (record.direction == DebtDirection.lent) {
      totalLent += record.principalMinor;
      receivable += remaining;
      if (isOverdue) overdueReceivable += remaining;
    } else {
      totalBorrowed += record.principalMinor;
      payable += remaining;
      if (isOverdue) overduePayable += remaining;
    }
  }

  return DebtSummary(
    totalLentMinor: totalLent,
    totalBorrowedMinor: totalBorrowed,
    receivableMinor: receivable,
    payableMinor: payable,
    overdueReceivableMinor: overdueReceivable,
    overduePayableMinor: overduePayable,
    personCount: people.length,
  );
}

Future<List<PersonDebtProfile>> personDebtProfilesFor(
  Session session,
  UuidValue userId,
) async {
  final records = await DebtRecord.db.find(
    session,
    where: (t) => t.userId.equals(userId),
  );
  final now = DateTime.now().toUtc();
  final grouped = <String, List<DebtRecord>>{};
  for (final record in records) {
    final normalized = record.copyWith(
      status: effectiveDebtStatus(record, now),
    );
    final key = normalized.personName.trim().toLowerCase();
    grouped.putIfAbsent(key, () => []).add(normalized);
  }

  final profiles = <PersonDebtProfile>[];
  for (final entries in grouped.values) {
    entries.sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    var lent = 0;
    var borrowed = 0;
    var receivable = 0;
    var payable = 0;
    String? phone;
    for (final r in entries) {
      phone ??= r.personPhone;
      final rem = max(0, r.principalMinor - r.repaidMinor);
      if (r.direction == DebtDirection.lent) {
        lent += r.principalMinor;
        receivable += rem;
      } else {
        borrowed += r.principalMinor;
        payable += rem;
      }
    }
    profiles.add(
      PersonDebtProfile(
        personName: entries.first.personName,
        personPhone: phone,
        totalLentMinor: lent,
        totalBorrowedMinor: borrowed,
        receivableMinor: receivable,
        payableMinor: payable,
        records: entries,
      ),
    );
  }
  profiles.sort(
    (a, b) => (b.receivableMinor + b.payableMinor).compareTo(
      a.receivableMinor + a.payableMinor,
    ),
  );
  return profiles;
}

Future<CashFlowForecast> cashFlowForecastFor(
  Session session,
  UuidValue userId, {
  String? monthKey,
}) async {
  final profile = await ensureProfile(session, userId);
  final month = monthKey ?? currentMonthKey();
  final transactions = await monthTransactions(session, userId, month);
  final wallets = await walletsFor(session, userId);
  final availableCash = wallets.fold<int>(0, (s, w) => s + w.balanceMinor);

  final monthIncome = transactions
      .where((t) => t.type == TransactionType.income)
      .fold<int>(0, (s, t) => s + t.amountMinor);
  final monthExpense = transactions
      .where((t) => t.type == TransactionType.expense)
      .fold<int>(0, (s, t) => s + t.amountMinor);

  final bills = await RecurringBill.db.find(
    session,
    where: (t) => t.userId.equals(userId) & t.isPaid.equals(false),
  );
  final now = DateTime.now().toUtc();
  final end = monthEnd(month);
  final start = monthStart(month);
  final upcomingBillsMinor = bills
      .where(
        (b) =>
            !b.dueDate.toUtc().isBefore(now) && b.dueDate.toUtc().isBefore(end),
      )
      .fold<int>(0, (s, b) => s + b.amountMinor);

  final subscriptions = await Subscription.db.find(
    session,
    where: (t) =>
        t.userId.equals(userId) & t.status.equals(SubscriptionStatus.active),
  );
  final activeSubsMinor = subscriptions
      .where(
        (s) =>
            !s.nextBillingDate.toUtc().isBefore(now) &&
            s.nextBillingDate.toUtc().isBefore(end),
      )
      .fold<int>(0, (s, sub) => s + sub.amountMinor);

  final debtSummary = await debtSummaryFor(session, userId);

  final totalDays = max(1, end.difference(start).inDays);
  final elapsedDays = max(1, now.difference(start).inDays + 1);
  final daysRemaining = max(0, totalDays - elapsedDays);

  final dailyBurn = transactions.isEmpty ? 0 : monthExpense ~/ elapsedDays;
  final projectedRemainingSpend = dailyBurn * daysRemaining;
  final expectedIncome = max(profile.monthlyIncomeMinor, monthIncome);

  final projectedEndOfMonth =
      availableCash -
      projectedRemainingSpend -
      upcomingBillsMinor -
      activeSubsMinor;
  final projectedSavings =
      expectedIncome -
      monthExpense -
      projectedRemainingSpend -
      upcomingBillsMinor -
      activeSubsMinor;

  final confidence = transactions.length >= 15
      ? 'high'
      : transactions.length >= 5
      ? 'medium'
      : 'low';

  return CashFlowForecast(
    monthKey: month,
    availableCashMinor: availableCash,
    expectedIncomeMinor: expectedIncome,
    spentSoFarMinor: monthExpense,
    upcomingBillsMinor: upcomingBillsMinor,
    activeSubscriptionsMinor: activeSubsMinor,
    receivableMinor: debtSummary.receivableMinor,
    payableMinor: debtSummary.payableMinor,
    projectedEndOfMonthMinor: projectedEndOfMonth,
    projectedSavingsMinor: projectedSavings,
    daysRemaining: daysRemaining,
    confidence: confidence,
    assumptions: [
      'Estimated from ${transactions.length} logged transaction(s) in ${formatMonthLabel(month)}.',
      'Assumes average daily spend of ~${dailyBurn ~/ 100} continues for $daysRemaining remaining day(s).',
      'Includes unpaid bills and subscriptions renewing before month end.',
      'Udhar receivables and payables are shown separately and not added to cash.',
    ],
  );
}

String formatMonthLabel(String monthKey) {
  const months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  final parts = monthKey.split('-');
  final month = int.parse(parts[1]);
  return '${months[month - 1]} ${parts[0]}';
}
