import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/format.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../client.dart';
import '../widgets/editorial.dart';

class PlanScreen extends ConsumerStatefulWidget {
  const PlanScreen({super.key});

  @override
  ConsumerState<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends ConsumerState<PlanScreen> {
  int _section = 0;

  Future<void> _openPrimaryAction() async {
    switch (_section) {
      case 0:
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (_) => const _BudgetSheet(),
        );
        break;
      case 1:
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (_) => const _ObligationSheet(),
        );
        break;
      case 2:
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (_) => const _GoalSheet(),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final profile = ref.watch(profileProvider).value;
    final currency = profile?.currencyCode ?? 'INR';
    final labels = ['Budgets', 'Bills', 'Goals'];
    final actions = [
      'Set a budget',
      'Add bill',
      'New goal',
    ];

    return ListView(
      padding: EdgeInsets.fromLTRB(wide ? 30 : 20, 12, wide ? 30 : 20, 34),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1080),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EditorialHeader(
                  eyebrow: 'Plan the month',
                  title: 'Make room for what matters.',
                  subtitle:
                      'Guardrails for spending, a calendar for bills, and savings goals that move with you.',
                  trailing: FilledButton.icon(
                    onPressed: _openPrimaryAction,
                    icon: const Icon(Icons.add_rounded),
                    label: Text(actions[_section]),
                  ),
                ),
                const SizedBox(height: 20),
                _SectionTabs(
                  labels: labels,
                  selected: _section,
                  onSelected: (value) => setState(() => _section = value),
                ),
                const SizedBox(height: 20),
                switch (_section) {
                  0 => _BudgetsSection(currency: currency),
                  1 => _BillsSection(currency: currency),
                  _ => _GoalsSection(currency: currency),
                },
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionTabs extends StatelessWidget {
  const _SectionTabs({
    required this.labels,
    required this.selected,
    required this.onSelected,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.paperDeep,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          for (var index = 0; index < labels.length; index++)
            Expanded(
              child: InkWell(
                onTap: () => onSelected(index),
                borderRadius: BorderRadius.circular(10),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  decoration: BoxDecoration(
                    color: selected == index
                        ? AppColors.ink
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    labels[index],
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: selected == index
                          ? AppColors.paper
                          : AppColors.inkSoft,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _BudgetsSection extends ConsumerWidget {
  const _BudgetsSection({required this.currency});

  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analytics = ref.watch(analyticsProvider);
    final budgets = ref.watch(budgetStatusProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        analytics.when(
          data: (value) => _MonthStrip(value: value, currency: currency),
          loading: () => const AppLoadingCard(height: 150),
          error: (error, _) => AppErrorCard(
            error: error,
            onRetry: () => ref.invalidate(analyticsProvider),
          ),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 820;
            final chart = analytics.value == null
                ? const SizedBox.shrink()
                : SurfaceCard(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeading(
                          title: 'Daily rhythm',
                          subtitle: 'Spending across this month',
                          padding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: 18),
                        MiniBarChart(
                          values: analytics.value!.dailySpending
                              .map((d) => d.amountMinor)
                              .toList(),
                          height: 130,
                          color: AppColors.blue,
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                analytics.value!.topMerchant == null
                                    ? 'No merchant pattern yet'
                                    : 'Most frequent: ${analytics.value!.topMerchant}',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ),
                            Text(
                              '${analytics.value!.transactionCount} entries',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
            final list = budgets.when(
              data: (items) {
                if (items.isEmpty) {
                  return AppEmptyState(
                    icon: Icons.tune_rounded,
                    title: 'No guardrails yet',
                    message:
                        'Set an overall monthly limit or give a category its own ceiling. Budgets update as you log expenses.',
                    action: FilledButton.icon(
                      onPressed: () => showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        useSafeArea: true,
                        builder: (_) => const _BudgetSheet(),
                      ),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Set first budget'),
                    ),
                  );
                }
                return SurfaceCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final item in items) ...[
                        _BudgetRow(item: item, currency: currency),
                        if (item != items.last) const SizedBox(height: 18),
                      ],
                    ],
                  ),
                );
              },
              loading: () => const AppLoadingCard(),
              error: (error, _) => AppErrorCard(
                error: error,
                onRetry: () => ref.invalidate(budgetStatusProvider),
              ),
            );
            if (!wide) {
              return Column(
                children: [chart, const SizedBox(height: 16), list],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: list),
                const SizedBox(width: 16),
                Expanded(flex: 4, child: chart),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _MonthStrip extends StatelessWidget {
  const _MonthStrip({required this.value, required this.currency});

  final MonthlyAnalytics value;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Income', formatMoney(value.incomeMinor, currency), AppColors.mint),
      ('Expenses', formatMoney(value.expenseMinor, currency), AppColors.coral),
      (
        'Net',
        formatMoney(value.netMinor, currency, showSign: true),
        value.netMinor < 0 ? AppColors.coral : AppColors.acid,
      ),
      ('Savings rate', '${value.savingsRatePercent}%', AppColors.sun),
    ];
    return SurfaceCard(
      color: AppColors.ink,
      borderColor: AppColors.ink,
      padding: const EdgeInsets.all(20),
      child: Wrap(
        spacing: 28,
        runSpacing: 16,
        children: [
          for (final item in items)
            SizedBox(
              width: 150,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.$1.toUpperCase(),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      letterSpacing: 1.2,
                      color: AppColors.paper.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.$2,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: item.$3,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _BudgetRow extends ConsumerWidget {
  const _BudgetRow({required this.item, required this.currency});

  final BudgetStatus item;
  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = item.isOverBudget
        ? AppColors.coral
        : item.percentUsed >= 80
        ? AppColors.sun
        : categoryColor(item.colorHex);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CategoryGlyph(icon: 'other', color: item.colorHex, size: 34),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                item.name,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            StatusPill(
              label: item.isOverBudget ? 'OVER' : '${item.percentUsed}%',
              color: color,
            ),
            const SizedBox(width: 4),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz_rounded, size: 19),
              onSelected: (value) async {
                if (value == 'remove' && item.budgetId != null) {
                  await client.budget.remove(item.budgetId!);
                  ref.invalidate(budgetStatusProvider);
                  ref.invalidate(dashboardProvider);
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'remove', child: Text('Remove budget')),
              ],
            ),
          ],
        ),
        const SizedBox(height: 9),
        ThinProgress(
          value: item.percentUsed / 100,
          color: color,
          height: 9,
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Text(
              '${formatMoney(item.spentMinor, currency)} spent',
              style: Theme.of(context).textTheme.labelSmall,
            ),
            const Spacer(),
            Text(
              item.remainingMinor < 0
                  ? '${formatMoney(-item.remainingMinor, currency)} over'
                  : '${formatMoney(item.remainingMinor, currency)} left',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: item.remainingMinor < 0 ? AppColors.coral : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BillsSection extends ConsumerWidget {
  const _BillsSection({required this.currency});

  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bills = ref.watch(billsProvider);
    final subscriptions = ref.watch(subscriptionsProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 860;
        final billsCard = _BillsCard(bills: bills, currency: currency);
        final subsCard = _SubscriptionsCard(
          subscriptions: subscriptions,
          currency: currency,
        );
        if (!wide) {
          return Column(
            children: [
              billsCard,
              const SizedBox(height: 16),
              subsCard,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 6, child: billsCard),
            const SizedBox(width: 16),
            Expanded(flex: 5, child: subsCard),
          ],
        );
      },
    );
  }
}

class _BillsCard extends ConsumerWidget {
  const _BillsCard({required this.bills, required this.currency});

  final AsyncValue<List<RecurringBill>> bills;
  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Recurring bills',
            subtitle: 'Rent, phone, subscriptions and more',
            padding: EdgeInsets.zero,
            action: TextButton.icon(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                useSafeArea: true,
                builder: (_) => const _ObligationSheet(),
              ),
              icon: const Icon(Icons.add_rounded, size: 16),
              label: const Text('Add'),
            ),
          ),
          const SizedBox(height: 14),
          bills.when(
            data: (items) {
              if (items.isEmpty) {
                return Text(
                  'No recurring bills yet. Add rent, a phone plan or a streaming subscription.',
                  style: Theme.of(context).textTheme.bodySmall,
                );
              }
              return Column(
                children: [
                  for (final bill in items)
                    _BillRow(bill: bill, currency: currency),
                ],
              );
            },
            loading: () => const LinearProgressIndicator(minHeight: 2),
            error: (error, _) => AppErrorCard(
              error: error,
              onRetry: () => ref.invalidate(billsProvider),
            ),
          ),
        ],
      ),
    );
  }
}

class _BillRow extends ConsumerWidget {
  const _BillRow({required this.bill, required this.currency});

  final RecurringBill bill;
  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overdue = !bill.isPaid && bill.dueDate.isBefore(DateTime.now());
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: overdue
                  ? AppColors.coral.withValues(alpha: 0.18)
                  : AppColors.paperDeep,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              Icons.calendar_month_rounded,
              size: 19,
              color: overdue ? AppColors.coral : AppColors.ink,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(bill.name, style: Theme.of(context).textTheme.titleMedium),
                Text(
                  '${relativeDay(bill.dueDate)} · ${_frequencyLabel(bill.frequency)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatMoney(bill.amountMinor, currency),
                style: Theme.of(context).textTheme.labelLarge,
              ),
              if (bill.isPaid)
                const StatusPill(label: 'PAID', color: AppColors.mint)
              else
                GestureDetector(
                  onTap: () async {
                    await client.bill.markPaid(
                      billId: bill.id!,
                      createExpense: true,
                    );
                    refreshFinancialData(ref);
                  },
                  child: const Text(
                    'Mark paid',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
            ],
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded, size: 18),
            onSelected: (value) async {
              if (value == 'delete') {
                await client.bill.delete(bill.id!);
                ref.invalidate(billsProvider);
                ref.invalidate(upcomingBillsProvider);
                ref.invalidate(dashboardProvider);
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}

class _SubscriptionsCard extends ConsumerWidget {
  const _SubscriptionsCard({
    required this.subscriptions,
    required this.currency,
  });

  final AsyncValue<List<Subscription>> subscriptions;
  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Subscriptions',
            subtitle: 'The quiet monthly leaks',
            padding: EdgeInsets.zero,
            action: TextButton.icon(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                useSafeArea: true,
                builder: (_) => const _SubscriptionSheet(),
              ),
              icon: const Icon(Icons.add_rounded, size: 16),
              label: const Text('Add'),
            ),
          ),
          const SizedBox(height: 10),
          subscriptions.when(
            data: (items) {
              if (items.isEmpty) {
                return Text(
                  'No subscriptions tracked. Add one to see its true annual cost.',
                  style: Theme.of(context).textTheme.bodySmall,
                );
              }
              return Column(
                children: [
                  for (final item in items)
                    _SubscriptionRow(item: item, currency: currency),
                ],
              );
            },
            loading: () => const LinearProgressIndicator(minHeight: 2),
            error: (error, _) => AppErrorCard(
              error: error,
              onRetry: () => ref.invalidate(subscriptionsProvider),
            ),
          ),
        ],
      ),
    );
  }
}

class _SubscriptionRow extends ConsumerWidget {
  const _SubscriptionRow({required this.item, required this.currency});

  final Subscription item;
  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = item.status == SubscriptionStatus.active;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () async {
          await client.subscription.setStatus(
            subscriptionId: item.id!,
            status: active
                ? SubscriptionStatus.paused
                : SubscriptionStatus.active,
          );
          ref.invalidate(subscriptionsProvider);
          ref.invalidate(dashboardProvider);
        },
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: active
                    ? AppColors.lilac.withValues(alpha: 0.4)
                    : AppColors.paperDeep,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                active ? Icons.autorenew_rounded : Icons.pause_rounded,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    '${active ? 'Active' : 'Paused'} · renews ${shortDate(item.nextBillingDate)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Text(
              formatMoney(item.amountMinor, currency),
              style: Theme.of(context).textTheme.labelLarge,
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert_rounded, size: 18),
              onSelected: (value) async {
                if (value == 'delete') {
                  await client.subscription.delete(item.id!);
                  ref.invalidate(subscriptionsProvider);
                  ref.invalidate(dashboardProvider);
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalsSection extends ConsumerWidget {
  const _GoalsSection({required this.currency});

  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider);
    return goals.when(
      data: (items) {
        if (items.isEmpty) {
          return AppEmptyState(
            icon: Icons.flag_outlined,
            title: 'What are you saving toward?',
            message:
                'A laptop, a trip, an emergency cushion. Give it a name and a number, then let the app keep score.',
            action: FilledButton.icon(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                useSafeArea: true,
                builder: (_) => const _GoalSheet(),
              ),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Create a goal'),
            ),
          );
        }
        return Column(
          children: [
            for (final goal in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _GoalCard(goal: goal, currency: currency),
              ),
          ],
        );
      },
      loading: () => const AppLoadingCard(height: 200),
      error: (error, _) => AppErrorCard(
        error: error,
        onRetry: () => ref.invalidate(goalsProvider),
      ),
    );
  }
}

class _GoalCard extends ConsumerWidget {
  const _GoalCard({required this.goal, required this.currency});

  final SavingsGoal goal;
  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = goal.targetMinor <= 0
        ? 0.0
        : (goal.savedMinor / goal.targetMinor).clamp(0.0, 1.0);
    final complete = goal.status == GoalStatus.completed || progress >= 1;
    return SurfaceCard(
      color: complete
          ? AppColors.acid.withValues(alpha: 0.28)
          : AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.acid,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.ink, width: 1.1),
                ),
                alignment: Alignment.center,
                child: Text(
                  goal.emoji,
                  style: const TextStyle(fontSize: 26),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.name,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      complete
                          ? 'Target reached. Beautiful.'
                          : '${formatMoney(goal.targetMinor - goal.savedMinor, currency)} to go',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              StatusPill(
                label: complete ? 'DONE' : '${(progress * 100).round()}%',
                color: complete ? AppColors.mint : AppColors.sun,
              ),
            ],
          ),
          const SizedBox(height: 18),
          ThinProgress(value: progress, color: AppColors.ink, height: 10),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '${formatMoney(goal.savedMinor, currency)} saved',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const Spacer(),
              Text(
                formatMoney(goal.targetMinor, currency),
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 9,
            children: [
              OutlinedButton.icon(
                onPressed: () async {
                  final amount = await _askAmount(
                    context,
                    title: 'Add to ${goal.name}',
                    action: 'Add money',
                    currency: currency,
                  );
                  if (amount == null) return;
                  await client.goal.contribute(
                    goalId: goal.id!,
                    amountMinor: amount,
                  );
                  refreshFinancialData(ref);
                },
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Add'),
              ),
              TextButton.icon(
                onPressed: goal.savedMinor <= 0
                    ? null
                    : () async {
                        final amount = await _askAmount(
                          context,
                          title: 'Withdraw from ${goal.name}',
                          action: 'Withdraw',
                          currency: currency,
                        );
                        if (amount == null) return;
                        await client.goal.withdraw(
                          goalId: goal.id!,
                          amountMinor: amount,
                        );
                        refreshFinancialData(ref);
                      },
                icon: const Icon(Icons.remove_rounded, size: 18),
                label: const Text('Withdraw'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _frequencyLabel(BillFrequency frequency) {
  switch (frequency) {
    case BillFrequency.once:
      return 'one time';
    case BillFrequency.weekly:
      return 'weekly';
    case BillFrequency.monthly:
      return 'monthly';
    case BillFrequency.yearly:
      return 'yearly';
  }
}

Future<int?> _askAmount(
  BuildContext context, {
  required String title,
  required String action,
  required String currency,
}) {
  return showDialog<int>(
    context: context,
    builder: (context) => _AmountDialog(
      title: title,
      action: action,
      currency: currency,
    ),
  );
}

class _AmountDialog extends StatefulWidget {
  const _AmountDialog({
    required this.title,
    required this.action,
    required this.currency,
  });

  final String title;
  final String action;
  final String currency;

  @override
  State<_AmountDialog> createState() => _AmountDialogState();
}

class _AmountDialogState extends State<_AmountDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: 'Amount',
          prefixText: '${currencySymbol(widget.currency)} ',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final amount = parseMinorAmount(_controller.text);
            if (amount != null && amount > 0) Navigator.pop(context, amount);
          },
          child: Text(widget.action),
        ),
      ],
    );
  }
}

class _SheetShell extends StatelessWidget {
  const _SheetShell({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        22,
        12,
        22,
        MediaQuery.viewInsetsOf(context).bottom + 22,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.line,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(title, style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 4),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 20),
            child,
          ],
        ),
      ),
    );
  }
}

class _BudgetSheet extends ConsumerStatefulWidget {
  const _BudgetSheet();

  @override
  ConsumerState<_BudgetSheet> createState() => _BudgetSheetState();
}

class _BudgetSheetState extends ConsumerState<_BudgetSheet> {
  final _form = GlobalKey<FormState>();
  final _limit = TextEditingController();
  int? _categoryId;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _limit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider).value ?? [];
    final currency = ref.watch(profileProvider).value?.currencyCode ?? 'USD';
    return _SheetShell(
      title: 'Set a monthly guardrail',
      subtitle:
          'Choose an overall limit or a category-specific one. The same category updates if it already exists.',
      child: Form(
        key: _form,
        child: Column(
          children: [
            TextFormField(
              controller: _limit,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Monthly limit',
                prefixText: '${currencySymbol(currency)} ',
              ),
              validator: (value) {
                final amount = parseMinorAmount(value ?? '');
                if (amount == null || amount <= 0) return 'Enter a limit';
                return null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int?>(
              initialValue: _categoryId,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Applies to'),
              items: [
                const DropdownMenuItem<int?>(
                  value: null,
                  child: Text('Overall monthly budget'),
                ),
                for (final category in categories)
                  DropdownMenuItem<int?>(
                    value: category.id,
                    child: Text(category.name),
                  ),
              ],
              onChanged: (value) => _categoryId = value,
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              AppErrorCard(error: _error!),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving
                    ? null
                    : () async {
                        if (!_form.currentState!.validate()) return;
                        setState(() {
                          _saving = true;
                          _error = null;
                        });
                        try {
                          await client.budget.setBudget(
                            monthKey: currentMonthKey(),
                            limitMinor: parseMinorAmount(_limit.text)!,
                            categoryId: _categoryId,
                          );
                          refreshFinancialData(ref);
                          if (context.mounted) Navigator.pop(context);
                        } catch (error) {
                          if (mounted) setState(() => _error = '$error');
                        } finally {
                          if (mounted) setState(() => _saving = false);
                        }
                      },
                child: Text(_saving ? 'Saving...' : 'Save budget'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalSheet extends ConsumerStatefulWidget {
  const _GoalSheet();

  @override
  ConsumerState<_GoalSheet> createState() => _GoalSheetState();
}

class _GoalSheetState extends ConsumerState<_GoalSheet> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _target = TextEditingController();
  final _emoji = TextEditingController(text: '🎯');
  DateTime? _date;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _target.dispose();
    _emoji.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currency = ref.watch(profileProvider).value?.currencyCode ?? 'USD';
    return _SheetShell(
      title: 'Name the next milestone',
      subtitle:
          'Small, specific goals are easier to fund. Pick the number and, if you like, a deadline.',
      child: Form(
        key: _form,
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(
                  width: 72,
                  child: TextFormField(
                    controller: _emoji,
                    textAlign: TextAlign.center,
                    maxLength: 2,
                    decoration: const InputDecoration(labelText: 'Icon'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _name,
                    decoration: const InputDecoration(labelText: 'Goal name'),
                    validator: (value) =>
                        (value ?? '').trim().isEmpty ? 'Name your goal' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            TextFormField(
              controller: _target,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Target amount',
                prefixText: '${currencySymbol(currency)} ',
              ),
              validator: (value) {
                final amount = parseMinorAmount(value ?? '');
                if (amount == null || amount <= 0) return 'Enter a target';
                return null;
              },
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: () async {
                final value = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now().add(const Duration(days: 90)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 3650)),
                );
                if (value != null) setState(() => _date = value);
              },
              borderRadius: BorderRadius.circular(14),
              child: InputDecorator(
                decoration: const InputDecoration(labelText: 'Target date'),
                child: Row(
                  children: [
                    const Icon(Icons.event_outlined, size: 17),
                    const SizedBox(width: 8),
                    Text(_date == null ? 'No deadline' : shortDate(_date!)),
                    const Spacer(),
                    const Icon(Icons.expand_more_rounded, size: 18),
                  ],
                ),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              AppErrorCard(error: _error!),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving
                    ? null
                    : () async {
                        if (!_form.currentState!.validate()) return;
                        setState(() {
                          _saving = true;
                          _error = null;
                        });
                        try {
                          await client.goal.create(
                            name: _name.text.trim(),
                            targetMinor: parseMinorAmount(_target.text)!,
                            targetDate: _date,
                            emoji: _emoji.text.trim().isEmpty
                                ? '🎯'
                                : _emoji.text.trim(),
                          );
                          refreshFinancialData(ref);
                          if (context.mounted) Navigator.pop(context);
                        } catch (error) {
                          if (mounted) setState(() => _error = '$error');
                        } finally {
                          if (mounted) setState(() => _saving = false);
                        }
                      },
                child: Text(_saving ? 'Creating...' : 'Create goal'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ObligationSheet extends ConsumerStatefulWidget {
  const _ObligationSheet();

  @override
  ConsumerState<_ObligationSheet> createState() => _ObligationSheetState();
}

class _ObligationSheetState extends ConsumerState<_ObligationSheet> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _amount = TextEditingController();
  DateTime _due = DateTime.now().add(const Duration(days: 7));
  BillFrequency _frequency = BillFrequency.monthly;
  int _reminderDays = 3;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currency = ref.watch(profileProvider).value?.currencyCode ?? 'USD';
    return _SheetShell(
      title: 'Add a recurring bill',
      subtitle:
          'Put the date in the ledger before it surprises you. Reminders will surface on Home.',
      child: Form(
        key: _form,
        child: Column(
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Bill name'),
              validator: (value) =>
                  (value ?? '').trim().isEmpty ? 'Name the bill' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _amount,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Amount',
                prefixText: '${currencySymbol(currency)} ',
              ),
              validator: (value) {
                final amount = parseMinorAmount(value ?? '');
                if (amount == null || amount <= 0) return 'Enter an amount';
                return null;
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _due,
                        firstDate: DateTime.now().subtract(
                          const Duration(days: 30),
                        ),
                        lastDate: DateTime.now().add(
                          const Duration(days: 3650),
                        ),
                      );
                      if (date != null) setState(() => _due = date);
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: InputDecorator(
                      decoration: const InputDecoration(labelText: 'Next due'),
                      child: Text(shortDate(_due)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<BillFrequency>(
                    initialValue: _frequency,
                    decoration: const InputDecoration(labelText: 'Repeats'),
                    items: [
                      for (final frequency in BillFrequency.values)
                        DropdownMenuItem(
                          value: frequency,
                          child: Text(_frequencyLabel(frequency)),
                        ),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => _frequency = value);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Remind me',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                DropdownButton<int>(
                  value: _reminderDays,
                  underline: const SizedBox.shrink(),
                  items: const [
                    DropdownMenuItem(value: 1, child: Text('1 day before')),
                    DropdownMenuItem(value: 2, child: Text('2 days before')),
                    DropdownMenuItem(value: 3, child: Text('3 days before')),
                    DropdownMenuItem(value: 5, child: Text('5 days before')),
                    DropdownMenuItem(value: 7, child: Text('1 week before')),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => _reminderDays = value);
                  },
                ),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              AppErrorCard(error: _error!),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving
                    ? null
                    : () async {
                        if (!_form.currentState!.validate()) return;
                        setState(() {
                          _saving = true;
                          _error = null;
                        });
                        try {
                          await client.bill.create(
                            name: _name.text.trim(),
                            amountMinor: parseMinorAmount(_amount.text)!,
                            dueDate: _due,
                            frequency: _frequency,
                            reminderDaysBefore: _reminderDays,
                          );
                          refreshFinancialData(ref);
                          if (context.mounted) Navigator.pop(context);
                        } catch (error) {
                          if (mounted) setState(() => _error = '$error');
                        } finally {
                          if (mounted) setState(() => _saving = false);
                        }
                      },
                child: Text(_saving ? 'Saving...' : 'Add bill'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SubscriptionSheet extends ConsumerStatefulWidget {
  const _SubscriptionSheet();

  @override
  ConsumerState<_SubscriptionSheet> createState() => _SubscriptionSheetState();
}

class _SubscriptionSheetState extends ConsumerState<_SubscriptionSheet> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _amount = TextEditingController();
  DateTime _next = DateTime.now().add(const Duration(days: 30));
  BillFrequency _frequency = BillFrequency.monthly;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currency = ref.watch(profileProvider).value?.currencyCode ?? 'USD';
    return _SheetShell(
      title: 'Track a subscription',
      subtitle:
          'A small monthly charge becomes a real annual number. Keep the quiet leaks visible.',
      child: Form(
        key: _form,
        child: Column(
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Service name'),
              validator: (value) =>
                  (value ?? '').trim().isEmpty ? 'Name the service' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _amount,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Amount',
                prefixText: '${currencySymbol(currency)} ',
              ),
              validator: (value) {
                final amount = parseMinorAmount(value ?? '');
                if (amount == null || amount <= 0) return 'Enter an amount';
                return null;
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _next,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(
                          const Duration(days: 3650),
                        ),
                      );
                      if (date != null) setState(() => _next = date);
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Next charge',
                      ),
                      child: Text(shortDate(_next)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<BillFrequency>(
                    initialValue: _frequency,
                    decoration: const InputDecoration(labelText: 'Repeats'),
                    items: [
                      for (final frequency in BillFrequency.values)
                        DropdownMenuItem(
                          value: frequency,
                          child: Text(_frequencyLabel(frequency)),
                        ),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => _frequency = value);
                    },
                  ),
                ),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              AppErrorCard(error: _error!),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving
                    ? null
                    : () async {
                        if (!_form.currentState!.validate()) return;
                        setState(() {
                          _saving = true;
                          _error = null;
                        });
                        try {
                          await client.subscription.create(
                            name: _name.text.trim(),
                            amountMinor: parseMinorAmount(_amount.text)!,
                            nextBillingDate: _next,
                            frequency: _frequency,
                          );
                          refreshFinancialData(ref);
                          if (context.mounted) Navigator.pop(context);
                        } catch (error) {
                          if (mounted) setState(() => _error = '$error');
                        } finally {
                          if (mounted) setState(() => _saving = false);
                        }
                      },
                child: Text(_saving ? 'Saving...' : 'Add subscription'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
