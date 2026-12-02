import 'package:flutter/material.dart';
import 'package:spacetrade/app/theme/app_colors.dart';
import 'package:spacetrade/app/theme/app_text_styles.dart';
import 'package:spacetrade/features/dashboard/presentation/dashboard_screen.dart';
import 'package:spacetrade/features/settings/presentation/settings_screen.dart';

/// Signed-in home: Home / P2P / Settings tabs.
///
/// Bottom [NavigationBar] on phones, [NavigationRail] from [wideBreakpoint]
/// up. Tabs live in an [IndexedStack] so each keeps its scroll position.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  static const wideBreakpoint = 600.0;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _tabs = [
    (icon: Icons.home_outlined, selected: Icons.home_rounded, label: 'Home'),
    (icon: Icons.people_outline, selected: Icons.people, label: 'P2P'),
    (
      icon: Icons.settings_outlined,
      selected: Icons.settings,
      label: 'Settings',
    ),
  ];

  void _select(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= HomeShell.wideBreakpoint;
    final body = IndexedStack(
      index: _index,
      children: const [DashboardScreen(), _P2pPlaceholder(), SettingsScreen()],
    );

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            SafeArea(
              right: false,
              child: NavigationRail(
                selectedIndex: _index,
                onDestinationSelected: _select,
                labelType: NavigationRailLabelType.all,
                destinations: [
                  for (final tab in _tabs)
                    NavigationRailDestination(
                      icon: Icon(tab.icon),
                      selectedIcon: Icon(tab.selected),
                      label: Text(tab.label),
                    ),
                ],
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: body),
          ],
        ),
      );
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _select,
        destinations: [
          for (final tab in _tabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              selectedIcon: Icon(tab.selected),
              label: tab.label,
            ),
        ],
      ),
    );
  }
}

class _P2pPlaceholder extends StatelessWidget {
  const _P2pPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'P2P transfers are coming soon',
          style: context.textStyles.body2Regular.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ),
    );
  }
}
