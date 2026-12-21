import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../widgets/editorial.dart';
import 'group_dialogs.dart';

class SharedGroupsDashboardCard extends ConsumerWidget {
  const SharedGroupsDashboardCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groups = ref.watch(groupsProvider);

    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Split bills with friends',
            subtitle: 'Add shared costs, see balances, and settle up.',
            padding: EdgeInsets.zero,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: () => _createGroup(context, ref),
                icon: const Icon(Icons.group_add_outlined, size: 18),
                label: const Text('Create group'),
              ),
              OutlinedButton.icon(
                onPressed: () => _joinGroup(context, ref),
                icon: const Icon(Icons.login_rounded, size: 18),
                label: const Text('Join with code'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          groups.when(
            data: (items) {
              if (items.isEmpty) {
                return Text(
                  'Create a group or join with an invite code to start splitting bills.',
                  style: Theme.of(context).textTheme.bodySmall,
                );
              }
              return Column(
                children: [
                  for (final group in items)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const CircleAvatar(
                        backgroundColor: AppColors.lilac,
                        child: Icon(Icons.groups_2_outlined),
                      ),
                      title: Text(group.name),
                      subtitle: Text('Invite code · ${group.inviteCode}'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _openGroup(context, group),
                    ),
                ],
              );
            },
            loading: () => const LinearProgressIndicator(minHeight: 2),
            error: (error, _) => AppErrorCard(
              error: error,
              onRetry: () => ref.invalidate(groupsProvider),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _createGroup(BuildContext context, WidgetRef ref) async {
    final detail = await showCreateGroupDialog(context);
    if (detail == null || !context.mounted) return;
    refreshSocialData(ref);
    _openGroup(context, detail.group);
  }

  Future<void> _joinGroup(BuildContext context, WidgetRef ref) async {
    final detail = await showJoinGroupDialog(context);
    if (detail == null || !context.mounted) return;
    refreshSocialData(ref);
    _openGroup(context, detail.group);
  }

  void _openGroup(BuildContext context, SpendGroup group) {
    final groupId = group.id;
    if (groupId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This group is missing its ID.')),
      );
      return;
    }
    context.push('/profile/groups/$groupId');
  }
}
