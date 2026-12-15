// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/format.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../widgets/editorial.dart';
import 'notifications_sheet.dart';

class AppScaffold extends ConsumerWidget {
  const AppScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _destinations = [
    (label: 'Home', icon: Icons.grid_view_rounded),
    (label: 'Activity', icon: Icons.receipt_long_rounded),
    (label: 'Udhar', icon: Icons.handshake_rounded),
    (label: 'Plan', icon: Icons.donut_large_rounded),
    (label: 'Coach', icon: Icons.auto_awesome_rounded),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final index = navigationShell.currentIndex;
    final navIndex = index < _destinations.length ? index : 0;
    final unread = ref.watch(unreadNotificationsProvider).value ?? 0;

    final topBar = _TopBar(
      unread: unread,
      onNotifications: () => showNotificationsSheet(context, ref),
      onProfile: () => navigationShell.goBranch(5),
      wide: wide,
    );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Row(
          children: [
            if (wide)
              Container(
                width: 92,
                margin: const EdgeInsets.fromLTRB(12, 12, 0, 12),
                decoration: BoxDecoration(
                  color: AppColors.ink,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: NavigationRail(
                  selectedIndex: index < _destinations.length ? index : null,
                  onDestinationSelected: (value) => navigationShell.goBranch(
                    value,
                    initialLocation: value == index,
                  ),
                  labelType: NavigationRailLabelType.all,
                  leading: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 18),
                    child: AppLogo(compact: true, light: true, iconOnly: true),
                  ),
                  destinations: [
                    for (final destination in _destinations)
                      NavigationRailDestination(
                        icon: Icon(destination.icon),
                        label: Text(destination.label),
                      ),
                  ],
                ),
              ),
            Expanded(
              child: Column(
                children: [
                  topBar,
                  Expanded(
                    child: ClipRect(child: navigationShell),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: navIndex,
              onDestinationSelected: (value) => navigationShell.goBranch(
                value,
                initialLocation: value == index,
              ),
              destinations: [
                for (final destination in _destinations)
                  NavigationDestination(
                    icon: Icon(destination.icon),
                    label: destination.label,
                  ),
              ],
            ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.unread,
    required this.onNotifications,
    required this.onProfile,
    required this.wide,
  });

  final int unread;
  final VoidCallback onNotifications;
  final VoidCallback onProfile;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 30 : 20, 14, wide ? 30 : 16, 8),
      child: Row(
        children: [
          if (!wide) const AppLogo(compact: true),
          if (wide) ...[
            Text(
              monthLabel(DateTime.now()).toUpperCase(),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(width: 12),
            const StatusPill(
              label: 'LIVE LEDGER',
              color: AppColors.acid,
              icon: Icons.bolt_rounded,
            ),
          ],
          const Spacer(),
          _CircleAction(
            icon: Icons.notifications_none_rounded,
            badge: unread,
            onTap: onNotifications,
            tooltip: 'Notifications',
          ),
          const SizedBox(width: 8),
          _CircleAction(
            icon: Icons.person_outline_rounded,
            onTap: onProfile,
            tooltip: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({
    required this.icon,
    required this.onTap,
    required this.tooltip,
    this.badge = 0,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;
  final int badge;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(100),
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.line, width: 1.1),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, size: 20, color: AppColors.ink),
              if (badge > 0)
                Positioned(
                  right: 7,
                  top: 6,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 15),
                    height: 15,
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color: AppColors.coral,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: AppColors.white, width: 1.2),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      badge > 9 ? '9+' : '$badge',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.white,
                        fontSize: 8,
                        height: 1,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
