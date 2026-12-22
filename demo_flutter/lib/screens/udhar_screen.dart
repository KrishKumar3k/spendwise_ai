import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/format.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../client.dart';
import '../widgets/editorial.dart';
import '../widgets/magic_ui.dart';

class UdharScreen extends ConsumerStatefulWidget {
  const UdharScreen({super.key});

  @override
  ConsumerState<UdharScreen> createState() => _UdharScreenState();
}

class _UdharScreenState extends ConsumerState<UdharScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final profile = ref.watch(profileProvider).value;
    final currency = profile?.currencyCode ?? 'INR';
    final summaryAsync = ref.watch(debtSummaryProvider);
    final peopleAsync = ref.watch(debtPeopleProvider);
    final recordsAsync = ref.watch(debtRecordsProvider);

    return RefreshIndicator(
      color: AppColors.ink,
      backgroundColor: AppColors.acid,
      onRefresh: () async {
        refreshDebtData(ref);
        await ref.read(debtSummaryProvider.future);
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(wide ? 30 : 20, 12, wide ? 30 : 20, 34),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EditorialHeader(
                    eyebrow: 'Udhar & personal dues',
                    title: 'Track who owes whom.',
                    subtitle:
                        'Receivables and payables stay separate — never silently netted — with partial repayments and overdue alerts.',
                    trailing: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => showAddDebtSheet(
                            context,
                            ref,
                            initialDirection: DebtDirection.borrowed,
                          ),
                          icon: const Icon(Icons.south_west_rounded, size: 18),
                          label: const Text('Borrowed'),
                        ),
                        FilledButton.icon(
                          onPressed: () => showAddDebtSheet(
                            context,
                            ref,
                            initialDirection: DebtDirection.lent,
                          ),
                          icon: const Icon(Icons.north_east_rounded, size: 18),
                          label: const Text('Lent'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  summaryAsync.when(
                    data: (summary) => MagicBentoGrid(
                      children: [
                        _SummaryTile(
                          label: 'TO RECEIVE',
                          amountMinor: summary.receivableMinor,
                          currency: currency,
                          accent: AppColors.mint,
                          note: summary.overdueReceivableMinor > 0
                              ? '${formatMoney(summary.overdueReceivableMinor, currency)} overdue'
                              : 'Money others owe you',
                        ),
                        _SummaryTile(
                          label: 'TO PAY',
                          amountMinor: summary.payableMinor,
                          currency: currency,
                          accent: AppColors.coral,
                          note: summary.overduePayableMinor > 0
                              ? '${formatMoney(summary.overduePayableMinor, currency)} overdue'
                              : 'Money you owe others',
                        ),
                        _SummaryTile(
                          label: 'TOTAL LENT',
                          amountMinor: summary.totalLentMinor,
                          currency: currency,
                          accent: AppColors.acid,
                          note: 'Historical lent principal',
                        ),
                        _SummaryTile(
                          label: 'TOTAL BORROWED',
                          amountMinor: summary.totalBorrowedMinor,
                          currency: currency,
                          accent: AppColors.lilac,
                          note: '${summary.personCount} people tracked',
                        ),
                      ],
                    ),
                    loading: () => const AppLoadingCard(height: 120),
                    error: (error, _) => AppErrorCard(
                      error: error,
                      onRetry: () => ref.invalidate(debtSummaryProvider),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 0, label: Text('By person')),
                      ButtonSegment(value: 1, label: Text('All records')),
                      ButtonSegment(value: 2, label: Text('Activity')),
                    ],
                    selected: {_tab},
                    onSelectionChanged: (values) =>
                        setState(() => _tab = values.first),
                  ),
                  const SizedBox(height: 16),
                  if (_tab == 0)
                    peopleAsync.when(
                      data: (people) => people.isEmpty
                          ? AppEmptyState(
                              icon: Icons.handshake_outlined,
                              title: 'No Udhar records yet',
                              message:
                                  'Log money lent to or borrowed from friends to keep dues crystal clear.',
                              action: FilledButton.icon(
                                onPressed: () => showAddDebtSheet(context, ref),
                                icon: const Icon(Icons.add_rounded),
                                label: const Text('Add first entry'),
                              ),
                            )
                          : Column(
                              children: [
                                for (var i = 0; i < people.length; i++) ...[
                                  MagicBlurFade(
                                    delay: Duration(milliseconds: i * 40),
                                    child: _PersonCard(
                                      person: people[i],
                                      currency: currency,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                ],
                              ],
                            ),
                      loading: () => const AppLoadingCard(height: 180),
                      error: (error, _) => AppErrorCard(
                        error: error,
                        onRetry: () => ref.invalidate(debtPeopleProvider),
                      ),
                    )
                  else if (_tab == 1)
                    recordsAsync.when(
                      data: (records) => records.isEmpty
                          ? AppEmptyState(
                              icon: Icons.receipt_long_outlined,
                              title: 'No debt entries',
                              message:
                                  'Your lent and borrowed entries appear here.',
                            )
                          : Column(
                              children: [
                                for (final record in records) ...[
                                  _DebtRecordTile(
                                    record: record,
                                    currency: currency,
                                  ),
                                  const SizedBox(height: 10),
                                ],
                              ],
                            ),
                      loading: () => const AppLoadingCard(height: 180),
                      error: (error, _) => AppErrorCard(
                        error: error,
                        onRetry: () => ref.invalidate(debtRecordsProvider),
                      ),
                    )
                  else
                    recordsAsync.when(
                      data: (records) => _DebtActivityView(
                        records: records,
                        currency: currency,
                      ),
                      loading: () => const AppLoadingCard(height: 180),
                      error: (error, _) => AppErrorCard(
                        error: error,
                        onRetry: () => ref.invalidate(debtRecordsProvider),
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
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.amountMinor,
    required this.currency,
    required this.accent,
    required this.note,
  });

  final String label;
  final int amountMinor;
  final String currency;
  final Color accent;
  final String note;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(label, style: Theme.of(context).textTheme.labelMedium),
            ],
          ),
          const SizedBox(height: 10),
          MagicNumberTicker(
            amountMinor: amountMinor,
            currencyCode: currency,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(note, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _PersonCard extends ConsumerWidget {
  const _PersonCard({required this.person, required this.currency});

  final PersonDebtProfile person;
  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SurfaceCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.paperDeep,
                child: Text(
                  initials(person.personName),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      person.personName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (person.personPhone != null)
                      Text(
                        person.personPhone!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  ],
                ),
              ),
              if (person.receivableMinor > 0)
                StatusPill(
                  label:
                      'Owes you ${formatMoney(person.receivableMinor, currency)}',
                  color: AppColors.mint,
                ),
              if (person.receivableMinor > 0 && person.payableMinor > 0)
                const SizedBox(width: 8),
              if (person.payableMinor > 0)
                StatusPill(
                  label:
                      'You owe ${formatMoney(person.payableMinor, currency)}',
                  color: AppColors.coral,
                ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 10),
          for (final record in person.records)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _DebtRecordTile(
                record: record,
                currency: currency,
                compact: true,
              ),
            ),
        ],
      ),
    );
  }
}

class _DebtRecordTile extends ConsumerWidget {
  const _DebtRecordTile({
    required this.record,
    required this.currency,
    this.compact = false,
  });

  final DebtRecord record;
  final String currency;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final remaining = (record.principalMinor - record.repaidMinor).clamp(
      0,
      record.principalMinor,
    );
    final isLent = record.direction == DebtDirection.lent;
    final statusColor = switch (record.status) {
      DebtStatus.settled => AppColors.mint,
      DebtStatus.overdue => AppColors.coral,
      DebtStatus.partial => AppColors.sun,
      DebtStatus.pending => AppColors.paperDeep,
    };

    final content = Row(
      children: [
        Icon(
          isLent ? Icons.north_east_rounded : Icons.south_west_rounded,
          color: isLent ? const Color(0xFF146B4A) : AppColors.coral,
          size: 20,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                compact
                    ? record.reason
                    : '${record.personName} · ${record.reason}',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 2),
              Text(
                '${isLent ? 'Lent' : 'Borrowed'} ${formatMoney(record.principalMinor, currency)} · '
                '${record.dueDate != null ? 'Due ${shortDate(record.dueDate!)}' : relativeDay(record.occurredAt)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              remaining == 0 ? 'Settled' : formatMoney(remaining, currency),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: remaining == 0 ? const Color(0xFF146B4A) : AppColors.ink,
              ),
            ),
            const SizedBox(height: 4),
            StatusPill(
              label: record.status.name.toUpperCase(),
              color: statusColor,
            ),
          ],
        ),
        if (remaining > 0) ...[
          const SizedBox(width: 8),
          TextButton(
            onPressed: () => showRepaymentSheet(context, ref, record, currency),
            child: Text(isLent ? 'Received' : 'Repay'),
          ),
        ],
        IconButton(
          tooltip: 'Delete',
          icon: const Icon(Icons.delete_outline_rounded, size: 18),
          onPressed: () async {
            await client.debt.delete(record.id!);
            refreshDebtData(ref);
          },
        ),
      ],
    );

    if (compact) return content;
    return SurfaceCard(padding: const EdgeInsets.all(14), child: content);
  }
}

class _DebtActivityView extends StatefulWidget {
  const _DebtActivityView({
    required this.records,
    required this.currency,
  });

  final List<DebtRecord> records;
  final String currency;

  @override
  State<_DebtActivityView> createState() => _DebtActivityViewState();
}

class _DebtActivityViewState extends State<_DebtActivityView> {
  late Future<List<_UdharActivityEntry>> _activityFuture;

  @override
  void initState() {
    super.initState();
    _activityFuture = _loadActivity(widget.records);
  }

  @override
  void didUpdateWidget(covariant _DebtActivityView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.records, widget.records)) {
      _activityFuture = _loadActivity(widget.records);
    }
  }

  Future<List<_UdharActivityEntry>> _loadActivity(
    List<DebtRecord> records,
  ) async {
    final repaymentsByRecord = await Future.wait(
      records.where((record) => record.id != null).map((record) async {
        final repayments = await client.debt.repayments(record.id!);
        return (record: record, repayments: repayments);
      }),
    );

    final entries = <_UdharActivityEntry>[];
    for (final item in repaymentsByRecord) {
      final record = item.record;
      final isLent = record.direction == DebtDirection.lent;
      entries.add(
        _UdharActivityEntry(
          occurredAt: record.occurredAt,
          personName: record.personName,
          description: record.note ?? record.reason,
          label: isLent ? 'Lent' : 'Borrowed',
          amountMinor: record.principalMinor,
          isIncoming: !isLent,
        ),
      );
      for (final repayment in item.repayments) {
        entries.add(
          _UdharActivityEntry(
            occurredAt: repayment.paidAt,
            personName: record.personName,
            description: repayment.note ?? record.reason,
            label: isLent ? 'Received' : 'Repaid',
            amountMinor: repayment.amountMinor,
            isIncoming: isLent,
          ),
        );
      }
    }
    entries.sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    return entries;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<_UdharActivityEntry>>(
      future: _activityFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const AppLoadingCard(height: 180);
        }
        if (snapshot.hasError) {
          return AppErrorCard(
            error: snapshot.error!,
            onRetry: () => setState(
              () => _activityFuture = _loadActivity(widget.records),
            ),
          );
        }

        final entries = snapshot.data ?? const <_UdharActivityEntry>[];
        if (entries.isEmpty) {
          return const AppEmptyState(
            icon: Icons.history_rounded,
            title: 'No Udhar activity yet',
            message:
                'Your lent, borrowed, and repayment activity will appear here.',
          );
        }

        var receivedMinor = 0;
        var givenMinor = 0;
        for (final entry in entries) {
          if (entry.isIncoming) {
            receivedMinor += entry.amountMinor;
          } else {
            givenMinor += entry.amountMinor;
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SurfaceCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _ActivityTotal(
                      label: 'RECEIVED',
                      amountMinor: receivedMinor,
                      currency: widget.currency,
                      color: const Color(0xFF146B4A),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ActivityTotal(
                      label: 'GIVEN',
                      amountMinor: givenMinor,
                      currency: widget.currency,
                      color: AppColors.coral,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            for (final entry in entries) ...[
              _UdharActivityTile(entry: entry, currency: widget.currency),
              const SizedBox(height: 8),
            ],
          ],
        );
      },
    );
  }
}

class _UdharActivityEntry {
  const _UdharActivityEntry({
    required this.occurredAt,
    required this.personName,
    required this.description,
    required this.label,
    required this.amountMinor,
    required this.isIncoming,
  });

  final DateTime occurredAt;
  final String personName;
  final String description;
  final String label;
  final int amountMinor;
  final bool isIncoming;
}

class _ActivityTotal extends StatelessWidget {
  const _ActivityTotal({
    required this.label,
    required this.amountMinor,
    required this.currency,
    required this.color,
  });

  final String label;
  final int amountMinor;
  final String currency;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 4),
        Text(
          formatMoney(amountMinor, currency),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _UdharActivityTile extends StatelessWidget {
  const _UdharActivityTile({required this.entry, required this.currency});

  final _UdharActivityEntry entry;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final color = entry.isIncoming ? const Color(0xFF146B4A) : AppColors.coral;
    return SurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Icon(
            entry.isIncoming
                ? Icons.south_west_rounded
                : Icons.north_east_rounded,
            color: color,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${entry.label} · ${entry.personName}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Text(
                  '${shortDate(entry.occurredAt)} · ${entry.description}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${entry.isIncoming ? '+' : '−'}${formatMoney(entry.amountMinor, currency)}',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> showAddDebtSheet(
  BuildContext context,
  WidgetRef ref, {
  DebtDirection initialDirection = DebtDirection.lent,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _AddDebtSheet(initialDirection: initialDirection),
  );
}

class _AddDebtSheet extends ConsumerStatefulWidget {
  const _AddDebtSheet({required this.initialDirection});

  final DebtDirection initialDirection;

  @override
  ConsumerState<_AddDebtSheet> createState() => _AddDebtSheetState();
}

class _AddDebtSheetState extends ConsumerState<_AddDebtSheet> {
  late DebtDirection _direction;
  final _person = TextEditingController();
  final _phone = TextEditingController();
  final _amount = TextEditingController();
  final _reason = TextEditingController();
  DateTime? _dueDate;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _direction = widget.initialDirection;
  }

  @override
  void dispose() {
    _person.dispose();
    _phone.dispose();
    _amount.dispose();
    _reason.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final amountMinor = parseMinorAmount(_amount.text);
    if (_person.text.trim().isEmpty) {
      setState(() => _error = 'Enter the person\'s name.');
      return;
    }
    if (amountMinor == null || amountMinor <= 0) {
      setState(() => _error = 'Enter a valid positive amount.');
      return;
    }
    if (_reason.text.trim().isEmpty) {
      setState(() => _error = 'Enter a short reason (e.g. Mess fee, Canteen).');
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await client.debt.create(
        personName: _person.text.trim(),
        personPhone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
        direction: _direction,
        principalMinor: amountMinor,
        reason: _reason.text.trim(),
        dueDate: _dueDate,
      );
      refreshDebtData(ref);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Record Udhar',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 14),
            SegmentedButton<DebtDirection>(
              segments: const [
                ButtonSegment(
                  value: DebtDirection.lent,
                  label: Text('I lent money'),
                ),
                ButtonSegment(
                  value: DebtDirection.borrowed,
                  label: Text('I borrowed'),
                ),
              ],
              selected: {_direction},
              onSelectionChanged: (v) => setState(() => _direction = v.first),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _person,
              decoration: const InputDecoration(labelText: 'Person name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _phone,
              decoration: const InputDecoration(
                labelText: 'Phone or handle (optional)',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _amount,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _reason,
              decoration: const InputDecoration(labelText: 'Reason'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  _dueDate == null
                      ? 'No due date'
                      : 'Due: ${shortDate(_dueDate!)}',
                ),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      firstDate: DateTime.now().subtract(
                        const Duration(days: 365),
                      ),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                      initialDate: DateTime.now().add(const Duration(days: 7)),
                    );
                    if (picked != null) setState(() => _dueDate = picked);
                  },
                  child: const Text('Pick due date'),
                ),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving ? null : _save,
                child: Text(_saving ? 'Saving...' : 'Save record'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> showRepaymentSheet(
  BuildContext context,
  WidgetRef ref,
  DebtRecord record,
  String currency,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _RepaymentSheet(record: record, currency: currency),
  );
}

class _RepaymentSheet extends ConsumerStatefulWidget {
  const _RepaymentSheet({required this.record, required this.currency});

  final DebtRecord record;
  final String currency;

  @override
  ConsumerState<_RepaymentSheet> createState() => _RepaymentSheetState();
}

class _RepaymentSheetState extends ConsumerState<_RepaymentSheet> {
  late final TextEditingController _amount;
  final _note = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final remaining = (widget.record.principalMinor - widget.record.repaidMinor)
        .clamp(
          0,
          widget.record.principalMinor,
        );
    _amount = TextEditingController(text: (remaining / 100).toStringAsFixed(2));
  }

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final amountMinor = parseMinorAmount(_amount.text);
    final remaining = widget.record.principalMinor - widget.record.repaidMinor;
    if (amountMinor == null || amountMinor <= 0) {
      setState(() => _error = 'Enter a positive repayment amount.');
      return;
    }
    if (amountMinor > remaining) {
      setState(
        () => _error =
            'Cannot exceed remaining ${formatMoney(remaining, widget.currency)}.',
      );
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await client.debt.recordRepayment(
        debtId: widget.record.id!,
        amountMinor: amountMinor,
        note: _note.text.trim().isEmpty ? null : _note.text.trim(),
      );
      refreshDebtData(ref);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final remaining = widget.record.principalMinor - widget.record.repaidMinor;
    final isLent = widget.record.direction == DebtDirection.lent;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isLent
                ? 'Record received · ${widget.record.personName}'
                : 'Record repayment · ${widget.record.personName}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            'Remaining: ${formatMoney(remaining, widget.currency)}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: isLent ? 'Amount received' : 'Repayment amount',
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _note,
            decoration: const InputDecoration(labelText: 'Note (optional)'),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _saving ? null : _submit,
              child: Text(
                _saving
                    ? 'Recording...'
                    : (isLent ? 'Confirm received' : 'Confirm repayment'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
