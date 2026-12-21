import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/format.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../client.dart';
import '../widgets/editorial.dart';

class GroupDetailScreen extends ConsumerStatefulWidget {
  const GroupDetailScreen({super.key, required this.groupId});

  final int groupId;

  @override
  ConsumerState<GroupDetailScreen> createState() => _GroupDetailScreenState();
}

int? _parseMoneyMinor(String value) {
  final normalized = value.trim().replaceAll(',', '');
  if (!RegExp(r'^(?:\d+(?:\.\d{0,2})?|\.\d{1,2})$').hasMatch(normalized)) {
    return null;
  }
  return parseMinorAmount(normalized);
}

class _GroupDetailScreenState extends ConsumerState<GroupDetailScreen> {
  bool _working = false;

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(groupDetailProvider(widget.groupId));
    final currency = ref.watch(profileProvider).value?.currencyCode ?? 'INR';
    final wide = MediaQuery.sizeOf(context).width >= 900;

    return detail.when(
      loading: () => const Center(child: AppLoadingCard(height: 140)),
      error: (error, _) => ListView(
        padding: const EdgeInsets.all(24),
        children: [
          AppErrorCard(
            error: error,
            onRetry: () => ref.invalidate(groupDetailProvider(widget.groupId)),
          ),
        ],
      ),
      data: (group) => RefreshIndicator(
        color: AppColors.ink,
        backgroundColor: AppColors.acid,
        onRefresh: () async {
          ref.invalidate(groupDetailProvider(widget.groupId));
          await ref.read(groupDetailProvider(widget.groupId).future);
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(wide ? 30 : 20, 12, wide ? 30 : 20, 34),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1050),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EditorialHeader(
                      eyebrow: 'Shared spending',
                      title: group.group.name,
                      subtitle:
                          'Log a shared cost, see everyone’s balance, and keep track of who has paid whom.',
                      trailing: IconButton(
                        tooltip: 'Copy invite code',
                        onPressed: () async {
                          await Clipboard.setData(
                            ClipboardData(text: group.group.inviteCode),
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Invite code copied.'),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.copy_rounded),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SurfaceCard(
                      color: AppColors.ink,
                      borderColor: AppColors.ink,
                      child: Row(
                        children: [
                          const Icon(
                            Icons.group_add_outlined,
                            color: AppColors.acid,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'INVITE CODE',
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(color: AppColors.acid),
                                ),
                                const SizedBox(height: 4),
                                SelectableText(
                                  group.group.inviteCode,
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(color: AppColors.paper),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${group.members.length} members',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.paper),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_working) const LinearProgressIndicator(minHeight: 2),
                    const SizedBox(height: 16),
                    _MembersCard(
                      group: group,
                      currency: currency,
                      onAddMember: _working ? null : _addMember,
                    ),
                    const SizedBox(height: 16),
                    _ExpensesCard(
                      group: group,
                      currency: currency,
                      onAddExpense: _working ? null : () => _addExpense(group),
                    ),
                    const SizedBox(height: 16),
                    _SettlementsCard(
                      group: group,
                      currency: currency,
                      working: _working,
                      onRecord: _recordSettlement,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addMember() async {
    final entry = await showDialog<_MemberEntry>(
      context: context,
      builder: (context) => const _AddMemberDialog(),
    );
    if (entry == null) return;
    await _mutate(
      () => client.group.addMember(
        groupId: widget.groupId,
        displayName: entry.name,
        email: entry.email,
      ),
    );
  }

  Future<void> _addExpense(GroupDetail detail) async {
    final entry = await showDialog<_ExpenseEntry>(
      context: context,
      builder: (context) => _AddExpenseDialog(group: detail),
    );
    if (entry == null) return;
    await _mutate(
      () => client.group.addExpense(
        groupId: widget.groupId,
        paidByMemberId: entry.paidByMemberId,
        description: entry.description,
        amountMinor: entry.amountMinor,
        participantMemberIds: entry.participantMemberIds,
        customShares: entry.customShares,
      ),
    );
  }

  Future<void> _recordSettlement(SuggestedSettlement transfer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Record this payment?'),
        content: Text(
          '${transfer.fromMemberName} paid ${formatMoney(transfer.amountMinor, ref.read(profileProvider).value?.currencyCode ?? 'INR')} to ${transfer.toMemberName}.\n\nThis records the payment in the group ledger; it does not transfer money.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Record paid'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _mutate(
      () => client.group.settle(
        groupId: widget.groupId,
        fromMemberId: transfer.fromMemberId,
        toMemberId: transfer.toMemberId,
        amountMinor: transfer.amountMinor,
        note: 'Recorded from suggested settlement',
      ),
      successMessage: 'Payment recorded in the group ledger.',
    );
  }

  Future<void> _mutate(
    Future<GroupDetail> Function() action, {
    String successMessage = 'Group updated.',
  }) async {
    setState(() {
      _working = true;
    });
    try {
      await action();
      if (!mounted) return;
      refreshGroupData(ref, widget.groupId);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(successMessage)));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update group: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }
}

class _MembersCard extends StatelessWidget {
  const _MembersCard({
    required this.group,
    required this.currency,
    required this.onAddMember,
  });

  final GroupDetail group;
  final String currency;
  final VoidCallback? onAddMember;

  @override
  Widget build(BuildContext context) {
    final balances = {
      for (final balance in group.balances) balance.memberId: balance,
    };
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Balances',
            subtitle: 'Positive means owed; negative means to pay.',
            padding: EdgeInsets.zero,
            action: IconButton(
              tooltip: 'Add member',
              onPressed: onAddMember,
              icon: const Icon(Icons.person_add_alt_1_rounded),
            ),
          ),
          const SizedBox(height: 8),
          for (final member in group.members)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: AppColors.lilac.withValues(alpha: 0.35),
                child: Text(initials(member.displayName)),
              ),
              title: Text(member.displayName),
              subtitle: Text(
                member.isOwner ? 'Group owner' : (member.email ?? 'Member'),
              ),
              trailing: Text(
                formatMoney(
                  balances[member.id]?.netMinor ?? 0,
                  currency,
                  showSign: true,
                ),
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: (balances[member.id]?.netMinor ?? 0) < 0
                      ? AppColors.coral
                      : AppColors.ink,
                ),
              ),
            ),
          if (group.members.length == 1)
            Text(
              'Share the invite code so friends can join this group.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
        ],
      ),
    );
  }
}

class _ExpensesCard extends StatelessWidget {
  const _ExpensesCard({
    required this.group,
    required this.currency,
    required this.onAddExpense,
  });

  final GroupDetail group;
  final String currency;
  final VoidCallback? onAddExpense;

  @override
  Widget build(BuildContext context) {
    final members = {
      for (final member in group.members) member.id: member.displayName,
    };
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Shared bills',
            subtitle: '${group.expenses.length} recorded',
            padding: EdgeInsets.zero,
            action: FilledButton.icon(
              onPressed: onAddExpense,
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Add bill'),
            ),
          ),
          const SizedBox(height: 8),
          if (group.expenses.isEmpty)
            Text(
              'Add a shared bill to start calculating everyone’s share.',
              style: Theme.of(context).textTheme.bodySmall,
            )
          else
            for (final expense in group.expenses)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: AppColors.sun,
                  child: Icon(Icons.receipt_long_rounded, size: 19),
                ),
                title: Text(expense.description),
                subtitle: Text(
                  'Paid by ${members[expense.paidByMemberId] ?? 'member'} · ${expense.splitType.name} split · ${shortDate(expense.createdAt)}',
                ),
                trailing: Text(
                  formatMoney(expense.amountMinor, currency),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
        ],
      ),
    );
  }
}

class _SettlementsCard extends StatelessWidget {
  const _SettlementsCard({
    required this.group,
    required this.currency,
    required this.working,
    required this.onRecord,
  });

  final GroupDetail group;
  final String currency;
  final bool working;
  final ValueChanged<SuggestedSettlement> onRecord;

  @override
  Widget build(BuildContext context) {
    final members = {
      for (final member in group.members) member.id: member.displayName,
    };
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Settle up',
            subtitle: 'Suggested transfers to bring balances to zero.',
            padding: EdgeInsets.zero,
          ),
          const SizedBox(height: 8),
          if (group.suggestedSettlements.isEmpty)
            Text(
              'Everyone is settled up.',
              style: Theme.of(context).textTheme.bodyMedium,
            )
          else
            for (final transfer in group.suggestedSettlements)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  '${transfer.fromMemberName} pays ${transfer.toMemberName}',
                ),
                subtitle: Text(formatMoney(transfer.amountMinor, currency)),
                trailing: OutlinedButton(
                  onPressed: working ? null : () => onRecord(transfer),
                  child: const Text('Record paid'),
                ),
              ),
          if (group.settlements.isNotEmpty) ...[
            const Divider(height: 20),
            Text(
              'RECORDED PAYMENTS',
              style: Theme.of(context).textTheme.labelSmall,
            ),
            const SizedBox(height: 4),
            for (final settlement in group.settlements.take(5))
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  '${members[settlement.fromMemberId] ?? 'Member'} paid ${members[settlement.toMemberId] ?? 'member'}',
                ),
                subtitle: Text(
                  settlement.note?.isNotEmpty == true
                      ? settlement.note!
                      : shortDate(settlement.createdAt),
                ),
                trailing: Text(formatMoney(settlement.amountMinor, currency)),
              ),
          ],
        ],
      ),
    );
  }
}

typedef _MemberEntry = ({String name, String? email});

class _AddMemberDialog extends StatefulWidget {
  const _AddMemberDialog();

  @override
  State<_AddMemberDialog> createState() => _AddMemberDialogState();
}

class _AddMemberDialogState extends State<_AddMemberDialog> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add a person'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            autofocus: true,
            maxLength: 60,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          TextField(
            controller: _email,
            maxLength: 120,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email (optional)',
              helperText:
                  'Use an invite code to let friends join with their own account.',
            ),
          ),
          if (_error != null)
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final name = _name.text.trim();
            if (name.isEmpty) {
              setState(() => _error = 'Enter a name.');
              return;
            }
            Navigator.pop(
              context,
              (
                name: name,
                email: _email.text.trim().isEmpty ? null : _email.text.trim(),
              ),
            );
          },
          child: const Text('Add person'),
        ),
      ],
    );
  }
}

typedef _ExpenseEntry = ({
  String description,
  int amountMinor,
  int paidByMemberId,
  List<int> participantMemberIds,
  Map<int, int>? customShares,
});

class _AddExpenseDialog extends StatefulWidget {
  const _AddExpenseDialog({required this.group});

  final GroupDetail group;

  @override
  State<_AddExpenseDialog> createState() => _AddExpenseDialogState();
}

class _AddExpenseDialogState extends State<_AddExpenseDialog> {
  final _description = TextEditingController();
  final _amount = TextEditingController();
  final Map<int, TextEditingController> _shares = {};
  late int _paidByMemberId;
  late Set<int> _participants;
  bool _customSplit = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _paidByMemberId = widget.group.members.first.id!;
    _participants = widget.group.members.map((member) => member.id!).toSet();
    for (final member in widget.group.members) {
      _shares[member.id!] = TextEditingController();
    }
  }

  @override
  void dispose() {
    _description.dispose();
    _amount.dispose();
    for (final controller in _shares.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add a shared bill'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _description,
                autofocus: true,
                maxLength: 100,
                decoration: const InputDecoration(
                  labelText: 'What was it for?',
                ),
              ),
              TextField(
                controller: _amount,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(labelText: 'Total amount'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _paidByMemberId,
                decoration: const InputDecoration(labelText: 'Paid by'),
                items: [
                  for (final member in widget.group.members)
                    DropdownMenuItem(
                      value: member.id!,
                      child: Text(member.displayName),
                    ),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _paidByMemberId = value);
                },
              ),
              const SizedBox(height: 14),
              Text(
                'Split between',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              for (final member in widget.group.members)
                CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(member.displayName),
                  value: _participants.contains(member.id),
                  onChanged: (selected) {
                    setState(() {
                      if (selected == true) {
                        _participants.add(member.id!);
                      } else {
                        _participants.remove(member.id);
                      }
                    });
                  },
                ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Set custom shares'),
                subtitle: const Text('Otherwise the total is split evenly.'),
                value: _customSplit,
                onChanged: (value) => setState(() {
                  _customSplit = value;
                  _error = null;
                }),
              ),
              if (_customSplit)
                for (final member in widget.group.members)
                  if (_participants.contains(member.id))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: TextField(
                        controller: _shares[member.id],
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: '${member.displayName}’s share',
                        ),
                      ),
                    ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Save bill'),
        ),
      ],
    );
  }

  void _submit() {
    final description = _description.text.trim();
    final amount = _parseMoneyMinor(_amount.text);
    if (description.isEmpty) {
      setState(() => _error = 'Enter a description.');
      return;
    }
    if (amount == null || amount <= 0) {
      setState(() => _error = 'Enter a valid amount greater than zero.');
      return;
    }
    if (_participants.isEmpty) {
      setState(() => _error = 'Choose at least one participant.');
      return;
    }
    Map<int, int>? shares;
    if (_customSplit) {
      shares = {};
      var total = 0;
      for (final memberId in _participants) {
        final share = _parseMoneyMinor(_shares[memberId]!.text);
        if (share == null || share < 0) {
          setState(() => _error = 'Enter a valid share for each participant.');
          return;
        }
        shares[memberId] = share;
        total += share;
      }
      if (total != amount) {
        setState(
          () => _error = 'Shares must add up to ${(_amount.text.trim())}.',
        );
        return;
      }
    }
    Navigator.pop(
      context,
      (
        description: description,
        amountMinor: amount,
        paidByMemberId: _paidByMemberId,
        participantMemberIds: _participants.toList(),
        customShares: shares,
      ),
    );
  }
}
