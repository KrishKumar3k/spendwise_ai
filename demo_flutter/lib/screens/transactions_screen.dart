import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/format.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../client.dart';
import '../widgets/editorial.dart';
import 'add_transaction_sheet.dart';

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  final _search = TextEditingController();
  TransactionType? _filter;
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _delete(SpendTransaction transaction) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this entry?'),
        content: Text(
          '“${transaction.description}” will disappear from your ledger and the wallet balance will be corrected.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep it'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await client.transaction.delete(transaction.id!);
      refreshFinancialData(ref);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Entry deleted.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not delete: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final transactions = ref.watch(transactionsProvider);
    final categories = ref.watch(categoriesProvider);
    final profile = ref.watch(profileProvider).value;
    final currency = profile?.currencyCode ?? 'USD';
    final categoryMap = {
      for (final category in categories.value ?? <ExpenseCategory>[])
        if (category.id != null) category.id!: category,
    };

    return ListView(
      padding: EdgeInsets.fromLTRB(
        MediaQuery.sizeOf(context).width >= 900 ? 30 : 20,
        12,
        MediaQuery.sizeOf(context).width >= 900 ? 30 : 20,
        34,
      ),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(
                      child: EditorialHeader(
                        eyebrow: 'The full ledger',
                        title: 'Activity',
                        subtitle:
                            'Every rupee, dollar or euro you have logged, in one honest stream.',
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.icon(
                      onPressed: () => showAddTransactionSheet(context, ref),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('New entry'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                transactions.when(
                  data: (items) {
                    final filtered = items.where((item) {
                      if (_filter != null && item.type != _filter) return false;
                      if (_query.isEmpty) return true;
                      final category = item.categoryId == null
                          ? null
                          : categoryMap[item.categoryId];
                      final haystack = [
                        item.description,
                        item.merchant ?? '',
                        item.note ?? '',
                        category?.name ?? '',
                      ].join(' ').toLowerCase();
                      return haystack.contains(_query.toLowerCase());
                    }).toList();
                    final income = filtered
                        .where((t) => t.type == TransactionType.income)
                        .fold<int>(0, (sum, t) => sum + t.amountMinor);
                    final expense = filtered
                        .where((t) => t.type == TransactionType.expense)
                        .fold<int>(0, (sum, t) => sum + t.amountMinor);
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _LedgerSummary(
                          count: filtered.length,
                          income: income,
                          expense: expense,
                          currency: currency,
                        ),
                        const SizedBox(height: 14),
                        _FilterBar(
                          controller: _search,
                          selected: _filter,
                          onQueryChanged: (value) =>
                              setState(() => _query = value),
                          onFilterChanged: (value) =>
                              setState(() => _filter = value),
                        ),
                        const SizedBox(height: 18),
                        if (filtered.isEmpty)
                          AppEmptyState(
                            icon: Icons.search_off_rounded,
                            title: 'Nothing matches',
                            message:
                                'Try a different search, clear the filter, or add a new entry.',
                            action: OutlinedButton(
                              onPressed: () {
                                _search.clear();
                                setState(() {
                                  _query = '';
                                  _filter = null;
                                });
                              },
                              child: const Text('Clear filters'),
                            ),
                          )
                        else
                          for (final group in _groupByDay(filtered))
                            _DayGroup(
                              label: group.label,
                              transactions: group.items,
                              categoryMap: categoryMap,
                              currency: currency,
                              onEdit: (transaction) => showAddTransactionSheet(
                                context,
                                ref,
                                existing: transaction,
                              ),
                              onDelete: _delete,
                            ),
                      ],
                    );
                  },
                  loading: () => const AppLoadingCard(height: 260),
                  error: (error, _) => AppErrorCard(
                    error: error,
                    onRetry: () => ref.invalidate(transactionsProvider),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<_DayData> _groupByDay(List<SpendTransaction> transactions) {
    final groups = <String, List<SpendTransaction>>{};
    for (final transaction in transactions) {
      final label = relativeDay(transaction.occurredAt);
      groups.putIfAbsent(label, () => []).add(transaction);
    }
    return [
      for (final entry in groups.entries)
        _DayData(label: entry.key, items: entry.value),
    ];
  }
}

class _DayData {
  const _DayData({required this.label, required this.items});
  final String label;
  final List<SpendTransaction> items;
}

class _LedgerSummary extends StatelessWidget {
  const _LedgerSummary({
    required this.count,
    required this.income,
    required this.expense,
    required this.currency,
  });

  final int count;
  final int income;
  final int expense;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      color: AppColors.ink,
      borderColor: AppColors.ink,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Wrap(
        spacing: 26,
        runSpacing: 16,
        children: [
          _SummaryItem(
            label: 'Entries',
            value: '$count',
            accent: AppColors.paper,
          ),
          _SummaryItem(
            label: 'In',
            value: formatMoney(income, currency),
            accent: AppColors.mint,
          ),
          _SummaryItem(
            label: 'Out',
            value: formatMoney(expense, currency),
            accent: AppColors.coral,
          ),
          _SummaryItem(
            label: 'Net',
            value: formatMoney(income - expense, currency, showSign: true),
            accent: AppColors.acid,
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.paper.withValues(alpha: 0.55),
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: accent,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.controller,
    required this.selected,
    required this.onQueryChanged,
    required this.onFilterChanged,
  });

  final TextEditingController controller;
  final TransactionType? selected;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<TransactionType?> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: controller,
          onChanged: onQueryChanged,
          decoration: const InputDecoration(
            hintText: 'Search description, merchant or category',
            prefixIcon: Icon(Icons.search_rounded, size: 20),
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: selected == null,
                onSelected: (_) => onFilterChanged(null),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Expenses'),
                selected: selected == TransactionType.expense,
                onSelected: (_) => onFilterChanged(TransactionType.expense),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Income'),
                selected: selected == TransactionType.income,
                onSelected: (_) => onFilterChanged(TransactionType.income),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DayGroup extends StatelessWidget {
  const _DayGroup({
    required this.label,
    required this.transactions,
    required this.categoryMap,
    required this.currency,
    required this.onEdit,
    required this.onDelete,
  });

  final String label;
  final List<SpendTransaction> transactions;
  final Map<int, ExpenseCategory> categoryMap;
  final String currency;
  final ValueChanged<SpendTransaction> onEdit;
  final ValueChanged<SpendTransaction> onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label.toUpperCase(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(child: Divider()),
            ],
          ),
          const SizedBox(height: 10),
          SurfaceCard(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            child: Column(
              children: [
                for (final transaction in transactions)
                  _LedgerRow(
                    transaction: transaction,
                    category: transaction.categoryId == null
                        ? null
                        : categoryMap[transaction.categoryId],
                    currency: currency,
                    onEdit: () => onEdit(transaction),
                    onDelete: () => onDelete(transaction),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LedgerRow extends StatelessWidget {
  const _LedgerRow({
    required this.transaction,
    required this.category,
    required this.currency,
    required this.onEdit,
    required this.onDelete,
  });

  final SpendTransaction transaction;
  final ExpenseCategory? category;
  final String currency;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == TransactionType.income;
    return InkWell(
      onTap: onEdit,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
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
                    [
                      category?.name ?? (isIncome ? 'Income' : 'Uncategorised'),
                      if (transaction.merchant?.isNotEmpty ?? false)
                        transaction.merchant!,
                      shortDate(transaction.occurredAt),
                    ].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  if (transaction.note?.isNotEmpty ?? false) ...[
                    const SizedBox(height: 3),
                    Text(
                      transaction.note!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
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
            PopupMenuButton<String>(
              tooltip: 'Entry options',
              icon: const Icon(Icons.more_vert_rounded, size: 18),
              onSelected: (value) {
                if (value == 'edit') onEdit();
                if (value == 'delete') onDelete();
              },
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit')),
                PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
