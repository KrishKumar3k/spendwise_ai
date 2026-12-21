import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/format.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../widgets/editorial.dart';
import '../widgets/magic_ui.dart';
import 'add_transaction_sheet.dart';
import 'shared_groups_dashboard_card.dart';
import 'udhar_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(dashboardProvider);
    final profile = ref.watch(profileProvider).value;

    return RefreshIndicator(
      color: AppColors.ink,
      backgroundColor: AppColors.acid,
      onRefresh: () async {
        refreshFinancialData(ref);
        await ref.read(dashboardProvider.future);
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          MediaQuery.sizeOf(context).width >= 900 ? 30 : 20,
          12,
          MediaQuery.sizeOf(context).width >= 900 ? 30 : 20,
          34,
        ),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: EditorialHeader(
                          eyebrow: 'Your money, in plain sight',
                          title: _greeting(profile?.displayName),
                          subtitle:
                              'A calmer view of what came in, what went out, and what is genuinely safe to spend.',
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        onPressed: () => showAddTransactionSheet(context, ref),
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Log entry'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  dashboard.when(
                    data: (summary) => _DashboardContent(summary: summary),
                    loading: () => const Column(
                      children: [
                        AppLoadingCard(height: 210),
                        SizedBox(height: 14),
                        AppLoadingCard(height: 160),
                      ],
                    ),
                    error: (error, _) => AppErrorCard(
                      error: error,
                      onRetry: () => ref.invalidate(dashboardProvider),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _greeting(String? name) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Good morning'
        : hour < 18
        ? 'Good afternoon'
        : 'Good evening';
    final first = (name ?? 'there').trim().split(RegExp(r'\s+')).first;
    return '$greeting,\n$first.';
  }
}

class _DashboardContent extends ConsumerWidget {
  const _DashboardContent({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final safe = ref.watch(safeToSpendProvider);
    final forecast = ref.watch(forecastProvider);
    final analytics = ref.watch(analyticsProvider);
    final categories = ref.watch(categoriesProvider);
    final transactions = ref.watch(transactionsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MagicBlurFade(
          child: _SafeToSpendHero(summary: summary, safe: safe.value),
        ),
        const SizedBox(height: 14),
        MagicBlurFade(
          delay: const Duration(milliseconds: 60),
          child: _QuickActionsRow(
            onAddEntry: () => showAddTransactionSheet(context, ref),
            onLent: () => showAddDebtSheet(
              context,
              ref,
              initialDirection: DebtDirection.lent,
            ),
            onBorrowed: () => showAddDebtSheet(
              context,
              ref,
              initialDirection: DebtDirection.borrowed,
            ),
            onCoach: () => context.go('/coach'),
          ),
        ),
        const SizedBox(height: 16),
        const SharedGroupsDashboardCard(),
        const SizedBox(height: 16),
        MagicBlurFade(
          delay: const Duration(milliseconds: 110),
          child: _MetricGrid(summary: summary),
        ),
        if (forecast.value != null) ...[
          const SizedBox(height: 16),
          MagicBlurFade(
            delay: const Duration(milliseconds: 150),
            child: _ForecastCard(
              forecast: forecast.value!,
              currency: summary.currencyCode,
            ),
          ),
        ],
        const SizedBox(height: 26),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 860;
            final breakdown = _SpendingBreakdown(
              summary: summary,
              analytics: analytics.value,
            );
            final side = Column(
              children: [
                _BudgetSnapshot(summary: summary),
                const SizedBox(height: 14),
                const _InsightPanel(),
                const SizedBox(height: 14),
                _UpcomingBillsCard(summary: summary),
              ],
            );
            if (!wide) {
              return Column(
                children: [
                  breakdown,
                  const SizedBox(height: 18),
                  side,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 7, child: breakdown),
                const SizedBox(width: 18),
                Expanded(flex: 4, child: side),
              ],
            );
          },
        ),
        const SizedBox(height: 26),
        _RecentTransactions(transactions: transactions, categories: categories),
      ],
    );
  }
}

class _SafeToSpendHero extends StatelessWidget {
  const _SafeToSpendHero({required this.summary, this.safe});

  final DashboardSummary summary;
  final SafeToSpend? safe;

  @override
  Widget build(BuildContext context) {
    final amount = safe?.amountMinor ?? summary.safeToSpendMinor;
    final overspent = safe?.isOverspent ?? false;
    final accent = overspent ? AppColors.coral : AppColors.acid;
    return MagicShineCard(
      backgroundColor: AppColors.ink,
      padding: EdgeInsets.zero,
      child: MagicDotPattern(
        dotColor: AppColors.paper.withValues(alpha: 0.08),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Stack(
            children: [
              Positioned(
                right: -32,
                top: -46,
                child: Container(
                  width: 190,
                  height: 190,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent.withValues(alpha: 0.14),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const StatusPill(
                        label: 'SAFE TO SPEND',
                        color: AppColors.acid,
                        icon: Icons.shield_outlined,
                      ),
                      const Spacer(),
                      if (safe != null)
                        Text(
                          '${safe!.daysRemaining} days left in month',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: AppColors.paper.withValues(alpha: 0.62),
                              ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  MagicNumberTicker(
                    amountMinor: amount,
                    currencyCode: summary.currencyCode,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: overspent ? AppColors.coral : AppColors.paper,
                      fontSize: 54,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 590),
                    child: Text(
                      safe?.explanation ??
                          'A live allowance based on your balance, upcoming bills and what is left in this month\'s budgets.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.paper.withValues(alpha: 0.72),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _HeroChip(
                        icon: Icons.today_outlined,
                        label: safe == null
                            ? 'Daily limit pending'
                            : '${formatMoney(safe!.dailyLimitMinor, summary.currencyCode)} / day',
                      ),
                      _HeroChip(
                        icon: Icons.receipt_long_outlined,
                        label: '${summary.upcomingBills} bills ahead',
                      ),
                      _HeroChip(
                        icon: Icons.savings_outlined,
                        label: '${summary.activeGoals} active goals',
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroChip extends StatelessWidget {
  const _HeroChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.paper.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.paper.withValues(alpha: 0.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.paper.withValues(alpha: 0.75)),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.paper.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricGrid extends StatelessWidget {
  const _MetricGrid({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final currency = summary.currencyCode;
    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth >= 980
            ? 4
            : constraints.maxWidth >= 560
            ? 2
            : 1;
        final spacing = 12.0;
        final width = (constraints.maxWidth - spacing * (count - 1)) / count;
        final cards = [
          MetricCard(
            label: 'Available cash',
            value: formatMoney(summary.totalBalanceMinor, currency),
            icon: Icons.account_balance_wallet_outlined,
            detail: 'Actual wallet cash (excludes Udhar)',
            accent: AppColors.lilac,
          ),
          MetricCard(
            label: 'Income this month',
            value: formatMoney(summary.monthIncomeMinor, currency),
            icon: Icons.south_west_rounded,
            detail: 'Money that actually arrived',
            accent: AppColors.mint,
          ),
          MetricCard(
            label: 'Spent this month',
            value: formatMoney(summary.monthExpenseMinor, currency),
            icon: Icons.north_east_rounded,
            detail: 'Every logged expense',
            accent: AppColors.coral,
          ),
          MetricCard(
            label: 'Udhar \u00b7 To receive',
            value: formatMoney(summary.receivableMinor, currency),
            icon: Icons.call_received_rounded,
            detail: 'Owed to you by friends',
            accent: AppColors.acid,
          ),
          MetricCard(
            label: 'Udhar \u00b7 To pay',
            value: formatMoney(summary.payableMinor, currency),
            icon: Icons.call_made_rounded,
            detail: 'You owe to others',
            accent: AppColors.sun,
            valueColor: summary.payableMinor > 0
                ? AppColors.coral
                : AppColors.ink,
          ),
          MetricCard(
            label: 'Goal savings',
            value: formatMoney(summary.savingsMinor, currency),
            icon: Icons.savings_outlined,
            detail: '${summary.activeGoals} active goal(s)',
            accent: AppColors.blue,
          ),
        ];
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final card in cards) SizedBox(width: width, child: card),
          ],
        );
      },
    );
  }
}

class _SpendingBreakdown extends StatelessWidget {
  const _SpendingBreakdown({required this.summary, this.analytics});

  final DashboardSummary summary;
  final MonthlyAnalytics? analytics;

  @override
  Widget build(BuildContext context) {
    final categorySpending =
        analytics?.categorySpending ?? summary.categorySpending;
    final top = [...categorySpending]
      ..sort((a, b) => b.spentMinor.compareTo(a.spentMinor));
    final shown = top.take(5).toList();
    final daily = analytics?.dailySpending ?? [];
    final lastSeven = daily.length > 7
        ? daily.sublist(daily.length - 7)
        : daily;

    return SurfaceCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: SectionHeading(
                  title: 'Where it went',
                  subtitle: 'This month by category',
                  padding: EdgeInsets.zero,
                ),
              ),
              StatusPill(
                label: '${summary.categorySpending.length} CATEGORIES',
                color: AppColors.paperDeep,
              ),
            ],
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final narrow = constraints.maxWidth < 430;
              final chart = DonutChart(
                segments: shown,
                currencyCode: summary.currencyCode,
                size: narrow ? 156 : 174,
              );
              final legend = Column(
                children: [
                  for (final item in shown)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 11),
                      child: _LegendRow(
                        item: item,
                        currencyCode: summary.currencyCode,
                        total: summary.monthExpenseMinor,
                      ),
                    ),
                  if (shown.isEmpty)
                    Text(
                      'No expenses yet. Log your first one to see the shape of your month.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              );
              if (narrow) {
                return Column(
                  children: [
                    chart,
                    const SizedBox(height: 18),
                    legend,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  chart,
                  const SizedBox(width: 26),
                  Expanded(child: legend),
                ],
              );
            },
          ),
          if (lastSeven.isNotEmpty) ...[
            const SizedBox(height: 18),
            const Divider(),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'LAST 7 DAYS',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                Text(
                  analytics == null
                      ? ''
                      : 'avg ${formatMoney(summary.monthExpenseMinor ~/ DateTime.now().day.coerceAtLeast(1), summary.currencyCode)} / day',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
            const SizedBox(height: 8),
            MiniBarChart(
              values: lastSeven.map((d) => d.amountMinor).toList(),
              color: AppColors.coral,
            ),
          ],
        ],
      ),
    );
  }
}

extension on int {
  int coerceAtLeast(int min) => this < min ? min : this;
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.item,
    required this.currencyCode,
    required this.total,
  });

  final CategorySpend item;
  final String currencyCode;
  final int total;

  @override
  Widget build(BuildContext context) {
    final percent = total <= 0 ? 0 : (item.spentMinor * 100 / total).round();
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: categoryColor(item.colorHex),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ),
        Text(
          '$percent%',
          style: Theme.of(context).textTheme.labelSmall,
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 78,
          child: Text(
            formatMoney(item.spentMinor, currencyCode),
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
  }
}

class _BudgetSnapshot extends ConsumerWidget {
  const _BudgetSnapshot({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgets = ref.watch(budgetStatusProvider);
    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Budget pulse',
            subtitle: 'The limits you set this month',
            padding: EdgeInsets.zero,
            action: StatusPill(
              label: '${budgets.value?.length ?? 0}',
              color: AppColors.acid,
            ),
          ),
          const SizedBox(height: 16),
          budgets.when(
            data: (items) {
              if (items.isEmpty) {
                return Text(
                  'No budgets yet. Open Plan to set your first guardrail.',
                  style: Theme.of(context).textTheme.bodySmall,
                );
              }
              return Column(
                children: [
                  for (final item in items.take(3))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                              ),
                              Text(
                                '${item.percentUsed}%',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 7),
                          ThinProgress(
                            value: item.percentUsed / 100,
                            color: item.isOverBudget
                                ? AppColors.coral
                                : item.percentUsed >= 80
                                ? AppColors.sun
                                : categoryColor(item.colorHex),
                          ),
                          const SizedBox(height: 5),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              '${formatMoney(item.spentMinor, summary.currencyCode)} of ${formatMoney(item.limitMinor, summary.currencyCode)}',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              );
            },
            loading: () => const LinearProgressIndicator(minHeight: 2),
            error: (error, _) => AppErrorCard(error: error),
          ),
        ],
      ),
    );
  }
}

class _InsightPanel extends ConsumerWidget {
  const _InsightPanel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final insights = ref.watch(insightsProvider);
    return SurfaceCard(
      color: const Color(0xFFFFF6D8),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome_rounded, size: 19),
              const SizedBox(width: 8),
              Text(
                'COACH NOTES',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 1.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          insights.when(
            data: (items) {
              if (items.isEmpty) {
                return Text(
                  'Insights appear as your ledger fills up.',
                  style: Theme.of(context).textTheme.bodySmall,
                );
              }
              final item = items.first;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.body,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              );
            },
            loading: () => const LinearProgressIndicator(minHeight: 2),
            error: (error, _) => Text(
              'Coach is taking a moment.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingBillsCard extends ConsumerWidget {
  const _UpcomingBillsCard({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final upcoming = ref.watch(upcomingBillsProvider);
    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Coming up',
            subtitle: 'Bills in the next 14 days',
            padding: EdgeInsets.zero,
            action: StatusPill(
              label: '${summary.upcomingBills}',
              color: AppColors.sun,
            ),
          ),
          const SizedBox(height: 12),
          upcoming.when(
            data: (items) {
              if (items.isEmpty) {
                return Text(
                  'No bills queued. Add recurring bills in Plan to stay ahead.',
                  style: Theme.of(context).textTheme.bodySmall,
                );
              }
              return Column(
                children: [
                  for (final item in items.take(3))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: item.reminderDue
                                  ? AppColors.coral.withValues(alpha: 0.18)
                                  : AppColors.paperDeep,
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: Icon(
                              Icons.receipt_outlined,
                              size: 16,
                              color: item.reminderDue
                                  ? AppColors.coral
                                  : AppColors.ink,
                            ),
                          ),
                          const SizedBox(width: 9),
                          Expanded(
                            child: Text(
                              item.bill.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                formatMoney(
                                  item.bill.amountMinor,
                                  summary.currencyCode,
                                ),
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                              Text(
                                item.daysUntilDue == 0
                                    ? 'today'
                                    : 'in ${item.daysUntilDue}d',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              );
            },
            loading: () => const LinearProgressIndicator(minHeight: 2),
            error: (error, _) => Text(
              'Bills will appear here.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentTransactions extends ConsumerWidget {
  const _RecentTransactions({
    required this.transactions,
    required this.categories,
  });

  final AsyncValue<List<SpendTransaction>> transactions;
  final AsyncValue<List<ExpenseCategory>> categories;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final currency = profile?.currencyCode ?? 'INR';
    final categoryMap = {
      for (final category in categories.value ?? <ExpenseCategory>[])
        if (category.id != null) category.id!: category,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: 'Recent activity',
          subtitle: 'Your latest money movements',
          action: TextButton(
            onPressed: () => ref.invalidate(transactionsProvider),
            child: const Text('Refresh'),
          ),
        ),
        transactions.when(
          data: (items) {
            if (items.isEmpty) {
              return AppEmptyState(
                icon: Icons.receipt_long_outlined,
                title: 'The ledger is blank',
                message:
                    'Log a coffee, a textbook or your part-time income to bring this page to life.',
                action: FilledButton.icon(
                  onPressed: () => showAddTransactionSheet(context, ref),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add first entry'),
                ),
              );
            }
            return SurfaceCard(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              child: Column(
                children: [
                  for (final transaction in items.take(6))
                    _TransactionRow(
                      transaction: transaction,
                      category: transaction.categoryId == null
                          ? null
                          : categoryMap[transaction.categoryId],
                      currency: currency,
                    ),
                ],
              ),
            );
          },
          loading: () => const AppLoadingCard(),
          error: (error, _) => AppErrorCard(
            error: error,
            onRetry: () => ref.invalidate(transactionsProvider),
          ),
        ),
      ],
    );
  }
}

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({
    required this.transaction,
    required this.category,
    required this.currency,
  });

  final SpendTransaction transaction;
  final ExpenseCategory? category;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == TransactionType.income;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          category != null
              ? CategoryGlyph(icon: category!.icon, color: category!.colorHex)
              : Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: isIncome
                        ? AppColors.mint.withValues(alpha: 0.4)
                        : AppColors.paperDeep,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    isIncome
                        ? Icons.south_west_rounded
                        : Icons.north_east_rounded,
                    size: 19,
                    color: AppColors.ink,
                  ),
                ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 2),
                Text(
                  '${category?.name ?? (isIncome ? 'Income' : 'Uncategorised')} Â· ${relativeDay(transaction.occurredAt)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            formatMoney(
              isIncome ? transaction.amountMinor : -transaction.amountMinor,
              currency,
              showSign: true,
            ),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: isIncome ? const Color(0xFF14805E) : AppColors.ink,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionsRow extends StatelessWidget {
  const _QuickActionsRow({
    required this.onAddEntry,
    required this.onLent,
    required this.onBorrowed,
    required this.onCoach,
  });

  final VoidCallback onAddEntry;
  final VoidCallback onLent;
  final VoidCallback onBorrowed;
  final VoidCallback onCoach;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        MagicShimmerButton(
          label: 'Ask AI Coach',
          icon: Icons.auto_awesome_rounded,
          onPressed: onCoach,
        ),
        OutlinedButton.icon(
          onPressed: onAddEntry,
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('Add income / expense'),
        ),
        OutlinedButton.icon(
          onPressed: onLent,
          icon: const Icon(Icons.north_east_rounded, size: 18),
          label: const Text('Lent money'),
        ),
        OutlinedButton.icon(
          onPressed: onBorrowed,
          icon: const Icon(Icons.south_west_rounded, size: 18),
          label: const Text('Borrowed'),
        ),
      ],
    );
  }
}

class _ForecastCard extends StatelessWidget {
  const _ForecastCard({required this.forecast, required this.currency});

  final CashFlowForecast forecast;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final negative = forecast.projectedEndOfMonthMinor < 0;
    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'CASH FLOW FORECAST',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              const Spacer(),
              StatusPill(
                label: '${forecast.confidence.toUpperCase()} CONFIDENCE',
                color: forecast.confidence == 'high'
                    ? AppColors.mint
                    : forecast.confidence == 'medium'
                    ? AppColors.sun
                    : AppColors.paperDeep,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 24,
            runSpacing: 12,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Projected month-end cash',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  MagicNumberTicker(
                    amountMinor: forecast.projectedEndOfMonthMinor,
                    currencyCode: currency,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: negative ? AppColors.coral : AppColors.ink,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Upcoming bills & subs',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatMoney(
                      forecast.upcomingBillsMinor +
                          forecast.activeSubscriptionsMinor,
                      currency,
                    ),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Projected savings',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatMoney(
                      forecast.projectedSavingsMinor,
                      currency,
                      showSign: true,
                    ),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: forecast.projectedSavingsMinor >= 0
                          ? const Color(0xFF146B4A)
                          : AppColors.coral,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (forecast.assumptions.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              forecast.assumptions.first,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}
