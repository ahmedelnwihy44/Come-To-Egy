import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_bottom_nav.dart';
import '../../../../providers/main_nav_provider.dart';
import 'tab_placeholder_screen.dart';

/// Main shell with the bottom nav (Figma 6:363). Tabs live in an
/// [IndexedStack] so each keeps its state. Home and Smart Trip have their own
/// navigators, so the screens they open (Search, Category, Notifications,
/// Active trip, Memories) keep the bottom nav (CLAUDE.md §5); Place details,
/// the Create trip wizard and Camera open above it on the root navigator.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  static const List<AppNavItemData> navItems = [
    AppNavItemData(icon: AppIcons.house, label: AppStrings.navHome),
    AppNavItemData(icon: AppIcons.sparkles, label: AppStrings.navSmartTrip),
    AppNavItemData(icon: AppIcons.hotel, label: AppStrings.navHotels),
    AppNavItemData(icon: AppIcons.user, label: AppStrings.navProfile),
  ];

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  /// Tabs with their own navigator, and the route each one starts on.
  static const Map<MainTab, String> _tabRoots = {
    MainTab.home: RoutesManager.home,
    MainTab.smartTrip: RoutesManager.myTrips,
  };

  final Map<MainTab, GlobalKey<NavigatorState>> _navigators = {
    for (final tab in _tabRoots.keys) tab: GlobalKey<NavigatorState>(),
  };

  void _onSelect(int index) {
    final nav = context.read<MainNavProvider>();
    final tab = MainTab.values[index];
    if (tab == nav.tab) {
      // Re-tapping a tab goes back to its first screen.
      _navigators[tab]?.currentState?.popUntil((route) => route.isFirst);
      return;
    }
    nav.select(tab);
  }

  Widget _tabNavigator(MainTab tab, MainTab selected) {
    final key = _navigators[tab]!;
    return NavigatorPopHandler(
      enabled: tab == selected,
      onPopWithResult: (_) => key.currentState?.maybePop(),
      child: Navigator(
        key: key,
        onGenerateInitialRoutes: (_, _) => [
          RoutesManager.onGenerateRoute(RouteSettings(name: _tabRoots[tab])),
        ],
        onGenerateRoute: RoutesManager.onGenerateRoute,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tab = context.watch<MainNavProvider>().tab;

    return PopScope(
      // Back on another tab returns to Home instead of leaving the app.
      canPop: tab == MainTab.home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && tab != MainTab.home) {
          context.read<MainNavProvider>().select(MainTab.home);
        }
      },
      child: Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: tab.index,
          children: [
            _tabNavigator(MainTab.home, tab),
            _tabNavigator(MainTab.smartTrip, tab),
            const TabPlaceholderScreen(
              icon: AppIcons.hotel,
              title: AppStrings.navHotels,
            ),
            const TabPlaceholderScreen(
              icon: AppIcons.user,
              title: AppStrings.navProfile,
            ),
          ],
        ),
        bottomNavigationBar: AppBottomNav(
          items: MainScreen.navItems,
          selectedIndex: tab.index,
          onSelect: _onSelect,
          onScan: () => Navigator.of(context).pushNamed(RoutesManager.camera),
        ),
      ),
    );
  }
}
