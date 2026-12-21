import 'package:demo_client/demo_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../client.dart';

String monthKeyFor(DateTime date) =>
    '${date.year}-${date.month.toString().padLeft(2, '0')}';

String currentMonthKey() => monthKeyFor(DateTime.now());

final dashboardProvider = FutureProvider<DashboardSummary>(
  (ref) => client.profile.dashboard(),
);

final profileProvider = FutureProvider<UserProfile>(
  (ref) => client.profile.getOrCreate(),
);

final walletsProvider = FutureProvider<List<Wallet>>(
  (ref) => client.profile.wallets(),
);

final categoriesProvider = FutureProvider<List<ExpenseCategory>>(
  (ref) => client.category.list(),
);

final transactionsProvider = FutureProvider<List<SpendTransaction>>(
  (ref) => client.transaction.list(limit: 100, offset: 0),
);

final insightsProvider = FutureProvider<List<FinancialInsight>>(
  (ref) => client.ai.insights(),
);

final budgetStatusProvider = FutureProvider<List<BudgetStatus>>(
  (ref) => client.budget.status(currentMonthKey()),
);

final safeToSpendProvider = FutureProvider<SafeToSpend>(
  (ref) => client.budget.safeToSpend(monthKey: currentMonthKey()),
);

final forecastProvider = FutureProvider<CashFlowForecast>(
  (ref) => client.budget.forecast(monthKey: currentMonthKey()),
);

final debtSummaryProvider = FutureProvider<DebtSummary>(
  (ref) => client.debt.summary(),
);

final debtPeopleProvider = FutureProvider<List<PersonDebtProfile>>(
  (ref) => client.debt.people(),
);

final debtRecordsProvider = FutureProvider<List<DebtRecord>>(
  (ref) => client.debt.list(),
);

final analyticsProvider = FutureProvider<MonthlyAnalytics>(
  (ref) => client.budget.analytics(currentMonthKey()),
);

final goalsProvider = FutureProvider<List<SavingsGoal>>(
  (ref) => client.goal.list(),
);

final billsProvider = FutureProvider<List<RecurringBill>>(
  (ref) => client.bill.list(),
);

final upcomingBillsProvider = FutureProvider<List<UpcomingBill>>(
  (ref) => client.bill.upcoming(),
);

final subscriptionsProvider = FutureProvider<List<Subscription>>(
  (ref) => client.subscription.list(),
);

final groupsProvider = FutureProvider<List<SpendGroup>>(
  (ref) => client.group.listGroups(),
);

final groupDetailProvider = FutureProvider.family<GroupDetail, int>(
  (ref, groupId) => client.group.getGroup(groupId),
);

final notificationsProvider = FutureProvider<List<AppNotification>>(
  (ref) => client.notification.list(limit: 30),
);

final unreadNotificationsProvider = FutureProvider<int>(
  (ref) => client.notification.unreadCount(),
);

final chatHistoryProvider = FutureProvider<List<ChatMessage>>(
  (ref) => client.ai.history(limit: 40),
);

void refreshFinancialData(WidgetRef ref) {
  ref.invalidate(dashboardProvider);
  ref.invalidate(profileProvider);
  ref.invalidate(walletsProvider);
  ref.invalidate(transactionsProvider);
  ref.invalidate(insightsProvider);
  ref.invalidate(budgetStatusProvider);
  ref.invalidate(safeToSpendProvider);
  ref.invalidate(forecastProvider);
  ref.invalidate(analyticsProvider);
  ref.invalidate(goalsProvider);
  ref.invalidate(billsProvider);
  ref.invalidate(upcomingBillsProvider);
  ref.invalidate(subscriptionsProvider);
  ref.invalidate(debtSummaryProvider);
  ref.invalidate(debtPeopleProvider);
  ref.invalidate(debtRecordsProvider);
  ref.invalidate(notificationsProvider);
  ref.invalidate(unreadNotificationsProvider);
}

void refreshDebtData(WidgetRef ref) {
  ref.invalidate(debtSummaryProvider);
  ref.invalidate(debtPeopleProvider);
  ref.invalidate(debtRecordsProvider);
  ref.invalidate(dashboardProvider);
  ref.invalidate(forecastProvider);
}

void refreshSocialData(WidgetRef ref) {
  ref.invalidate(groupsProvider);
  ref.invalidate(groupDetailProvider);
  ref.invalidate(notificationsProvider);
  ref.invalidate(unreadNotificationsProvider);
}

void refreshGroupData(WidgetRef ref, int groupId) {
  ref.invalidate(groupsProvider);
  ref.invalidate(groupDetailProvider(groupId));
}
