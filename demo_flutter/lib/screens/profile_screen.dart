import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

import '../app/format.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../client.dart';
import '../widgets/editorial.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final wallets = ref.watch(walletsProvider);
    final groups = ref.watch(groupsProvider);
    final currency = profile.value?.currencyCode ?? 'USD';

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
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EditorialHeader(
                  eyebrow: 'Your account',
                  title: 'Profile & settings',
                  subtitle:
                      'The context that makes every number, budget and coaching note more useful.',
                ),
                const SizedBox(height: 20),
                profile.when(
                  data: (value) => _ProfileCard(profile: value),
                  loading: () => const AppLoadingCard(),
                  error: (error, _) => AppErrorCard(
                    error: error,
                    onRetry: () => ref.invalidate(profileProvider),
                  ),
                ),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth >= 720;
                    final walletCard = SurfaceCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionHeading(
                            title: 'Wallets',
                            subtitle: 'Where your money lives',
                            padding: EdgeInsets.zero,
                            action: IconButton(
                              tooltip: 'Add wallet',
                              onPressed: () => _showWalletSheet(context, ref),
                              icon: const Icon(Icons.add_rounded),
                            ),
                          ),
                          const SizedBox(height: 12),
                          wallets.when(
                            data: (items) => Column(
                              children: [
                                for (final wallet in items)
                                  _WalletRow(
                                    wallet: wallet,
                                    currency: currency,
                                  ),
                              ],
                            ),
                            loading: () => const LinearProgressIndicator(
                              minHeight: 2,
                            ),
                            error: (error, _) => AppErrorCard(error: error),
                          ),
                        ],
                      ),
                    );
                    final groupCard = SurfaceCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionHeading(
                            title: 'Shared groups',
                            subtitle: 'Trips, flats and shared dinners',
                            padding: EdgeInsets.zero,
                            action: IconButton(
                              tooltip: 'Create group',
                              onPressed: () => _showGroupSheet(context, ref),
                              icon: const Icon(Icons.add_rounded),
                            ),
                          ),
                          const SizedBox(height: 12),
                          groups.when(
                            data: (items) {
                              if (items.isEmpty) {
                                return Text(
                                  'No groups yet. Create one to split shared costs.',
                                  style: Theme.of(context).textTheme.bodySmall,
                                );
                              }
                              return Column(
                                children: [
                                  for (final group in items)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 10,
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          onTap: () => context.push(
                                            '/profile/groups/${group.id}',
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(6),
                                            child: Row(
                                              children: [
                                                Container(
                                                  width: 40,
                                                  height: 40,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.lilac
                                                        .withValues(
                                                          alpha: 0.35,
                                                        ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          11,
                                                        ),
                                                  ),
                                                  child: const Icon(
                                                    Icons.groups_2_outlined,
                                                    size: 20,
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        group.name,
                                                        style: Theme.of(
                                                          context,
                                                        ).textTheme.titleMedium,
                                                      ),
                                                      Text(
                                                        'Invite code · ${group.inviteCode}',
                                                        style: Theme.of(
                                                          context,
                                                        ).textTheme.bodySmall,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                IconButton(
                                                  tooltip: 'Copy invite code',
                                                  onPressed: () async {
                                                    await Clipboard.setData(
                                                      ClipboardData(
                                                        text: group.inviteCode,
                                                      ),
                                                    );
                                                    if (context.mounted) {
                                                      ScaffoldMessenger.of(
                                                        context,
                                                      ).showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                            'Invite code copied.',
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                  icon: const Icon(
                                                    Icons.copy_rounded,
                                                    size: 18,
                                                  ),
                                                ),
                                                const Icon(
                                                  Icons.chevron_right_rounded,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            },
                            loading: () => const LinearProgressIndicator(
                              minHeight: 2,
                            ),
                            error: (error, _) => AppErrorCard(error: error),
                          ),
                          const SizedBox(height: 8),
                          OutlinedButton.icon(
                            onPressed: () => _showJoinGroupDialog(context, ref),
                            icon: const Icon(Icons.login_rounded, size: 18),
                            label: const Text('Join with code'),
                          ),
                        ],
                      ),
                    );
                    if (!wide) {
                      return Column(
                        children: [
                          walletCard,
                          const SizedBox(height: 16),
                          groupCard,
                        ],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: walletCard),
                        const SizedBox(width: 16),
                        Expanded(child: groupCard),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),
                SurfaceCard(
                  color: AppColors.ink,
                  borderColor: AppColors.ink,
                  child: Row(
                    children: [
                      const AppLogo(compact: true, light: true),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          'SpendWise AI · Student Personal Finance',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.paper.withValues(alpha: 0.6),
                              ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () async {
                          await client.auth.signOutDevice();
                        },
                        icon: const Icon(Icons.logout_rounded, size: 17),
                        label: const Text('Sign out'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.coral,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileCard extends ConsumerWidget {
  const _ProfileCard({required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SurfaceCard(
      color: AppColors.acid.withValues(alpha: 0.32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: AppColors.ink,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.ink, width: 2),
            ),
            alignment: Alignment.center,
            child: Text(
              initials(profile.displayName),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.acid,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.displayName,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 3),
                Text(
                  [
                    if (profile.college?.isNotEmpty ?? false) profile.college!,
                    profile.currencyCode,
                  ].join(' · '),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    StatusPill(
                      label:
                          '${formatMoney(profile.monthlyIncomeMinor, profile.currencyCode)} / month',
                      color: AppColors.white,
                    ),
                    StatusPill(
                      label: profile.financialGoal ?? 'No goal set',
                      color: AppColors.white,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'Edit profile',
            onPressed: () => _showProfileSheet(context, ref, profile),
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
    );
  }
}

class _WalletRow extends StatelessWidget {
  const _WalletRow({required this.wallet, required this.currency});

  final Wallet wallet;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: wallet.isDefault
                  ? AppColors.acid.withValues(alpha: 0.5)
                  : AppColors.paperDeep,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(walletIcon(wallet.type), size: 19),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  wallet.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '${walletLabel(wallet.type)}${wallet.isDefault ? ' · default' : ''}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Text(
            formatMoney(wallet.balanceMinor, currency),
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ],
      ),
    );
  }
}

Future<void> _showProfileSheet(
  BuildContext context,
  WidgetRef ref,
  UserProfile profile,
) async {
  final name = TextEditingController(text: profile.displayName);
  final college = TextEditingController(text: profile.college ?? '');
  final income = TextEditingController(
    text: (profile.monthlyIncomeMinor / 100).toStringAsFixed(2),
  );
  final goal = TextEditingController(text: profile.financialGoal ?? '');
  var currency = profile.currencyCode;
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => Padding(
        padding: EdgeInsets.fromLTRB(
          22,
          18,
          22,
          MediaQuery.viewInsetsOf(context).bottom + 22,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit your context',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Display name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: college,
                decoration: const InputDecoration(labelText: 'College or work'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: income,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Monthly income',
                  prefixText: '${currencySymbol(currency)} ',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: goal,
                decoration: const InputDecoration(labelText: 'Financial goal'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: currency,
                decoration: const InputDecoration(labelText: 'Currency'),
                items: const [
                  DropdownMenuItem(
                    value: 'USD',
                    child: Text('USD · US Dollar'),
                  ),
                  DropdownMenuItem(value: 'EUR', child: Text('EUR · Euro')),
                  DropdownMenuItem(value: 'GBP', child: Text('GBP · Pound')),
                  DropdownMenuItem(value: 'INR', child: Text('INR · Rupee')),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => currency = value);
                },
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    await client.profile.update(
                      displayName: name.text.trim(),
                      college: college.text.trim(),
                      monthlyIncomeMinor: parseMinorAmount(income.text) ?? 0,
                      currencyCode: currency,
                      financialGoal: goal.text.trim(),
                      onboardingComplete: true,
                    );
                    refreshFinancialData(ref);
                    if (context.mounted) Navigator.pop(context);
                  },
                  child: const Text('Save profile'),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

Future<void> _showWalletSheet(BuildContext context, WidgetRef ref) async {
  final name = TextEditingController();
  var type = WalletType.bank;
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => Padding(
        padding: EdgeInsets.fromLTRB(
          22,
          18,
          22,
          MediaQuery.viewInsetsOf(context).bottom + 22,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add a wallet',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Wallet name'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<WalletType>(
              initialValue: type,
              decoration: const InputDecoration(labelText: 'Type'),
              items: [
                for (final value in WalletType.values)
                  DropdownMenuItem(
                    value: value,
                    child: Text(walletLabel(value)),
                  ),
              ],
              onChanged: (value) {
                if (value != null) setState(() => type = value);
              },
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () async {
                  await client.profile.createWallet(
                    name: name.text.trim(),
                    type: type,
                    balanceMinor: 0,
                    isDefault: false,
                  );
                  ref.invalidate(walletsProvider);
                  ref.invalidate(dashboardProvider);
                  if (context.mounted) Navigator.pop(context);
                },
                child: const Text('Add wallet'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Future<void> _showGroupSheet(BuildContext context, WidgetRef ref) async {
  final name = TextEditingController();
  final groupId = await showDialog<int>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Create a group'),
      content: TextField(
        controller: name,
        decoration: const InputDecoration(labelText: 'Group name'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () async {
            if (name.text.trim().isEmpty) return;
            try {
              final detail = await client.group.createGroup(
                name: name.text.trim(),
              );
              if (context.mounted) Navigator.pop(context, detail.group.id);
            } catch (error) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Could not create group: $error')),
                );
              }
            }
          },
          child: const Text('Create'),
        ),
      ],
    ),
  );
  name.dispose();
  if (groupId != null && context.mounted) {
    refreshSocialData(ref);
    context.push('/profile/groups/$groupId');
  }
}

Future<void> _showJoinGroupDialog(BuildContext context, WidgetRef ref) async {
  final code = TextEditingController();
  final groupId = await showDialog<int>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Join a group'),
      content: TextField(
        controller: code,
        textCapitalization: TextCapitalization.characters,
        decoration: const InputDecoration(labelText: 'Invite code'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () async {
            try {
              final detail = await client.group.joinGroup(
                inviteCode: code.text.trim(),
              );
              if (context.mounted) Navigator.pop(context, detail.group.id);
            } catch (error) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Could not join group: $error')),
                );
              }
            }
          },
          child: const Text('Join'),
        ),
      ],
    ),
  );
  code.dispose();
  if (groupId != null && context.mounted) {
    refreshSocialData(ref);
    context.push('/profile/groups/$groupId');
  }
}
