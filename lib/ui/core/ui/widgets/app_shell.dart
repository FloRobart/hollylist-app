import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Frame of the main pages, with the navigation between them: at the bottom of a phone, on the
/// left of a large screen.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  static const double _largeScreenWidth = 840;

  static const List<_MainPage> _mainPages = [
    _MainPage(
      label: 'À venir',
      icon: Icons.event_outlined,
      selectedIcon: Icons.event,
    ),
    _MainPage(
      label: 'Proches',
      icon: Icons.groups_outlined,
      selectedIcon: Icons.groups,
    ),
    _MainPage(
      label: 'Cadeaux',
      icon: Icons.card_giftcard_outlined,
      selectedIcon: Icons.card_giftcard,
    ),
    _MainPage(
      label: 'Mes listes',
      icon: Icons.favorite_outline,
      selectedIcon: Icons.favorite,
    ),
  ];

  final StatefulNavigationShell navigationShell;

  /// Opens a main page, as the user left it. A second tap goes back to its beginning.
  void _openPage(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.sizeOf(context).width >= _largeScreenWidth;

    return isLargeScreen ? _buildLargeScreen() : _buildPhone();
  }

  Widget _buildPhone() {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _openPage,
        destinations: [
          for (final page in _mainPages)
            NavigationDestination(
              icon: Icon(page.icon),
              selectedIcon: Icon(page.selectedIcon),
              label: page.label,
            ),
        ],
      ),
    );
  }

  Widget _buildLargeScreen() {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: _openPage,
            labelType: NavigationRailLabelType.all,
            groupAlignment: -0.9,
            destinations: [
              for (final page in _mainPages)
                NavigationRailDestination(
                  icon: Icon(page.icon),
                  selectedIcon: Icon(page.selectedIcon),
                  label: Text(page.label),
                  padding: const EdgeInsets.symmetric(vertical: 6),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: navigationShell),
        ],
      ),
    );
  }
}

/// A main page in the navigation.
class _MainPage {
  const _MainPage({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}
