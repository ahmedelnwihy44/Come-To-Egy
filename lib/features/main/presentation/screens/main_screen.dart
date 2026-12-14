import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_bottom_nav.dart';
import '../../../../providers/main_nav_provider.dart';
import 'tab_placeholder_screen.dart';

/// Main shell with the bottom nav (Figma 6:363). Tabs live in an
/// [IndexedStack] so each keeps its state. The Home tab has its own
/// navigator, so Search, Category, All categories and Notifications keep the
/// bottom nav (CLAUDE.md §5); Place details and Camera open above it.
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
  final GlobalKey<NavigatorState> _homeNavigator = GlobalKey<NavigatorState>();

  void _onSelect(int index) {
    final nav = context.read<MainNavProvider>();
    final tab = MainTab.values[index];
    if (tab == nav.tab && tab == MainTab.home) {
      // Re-tapping Home goes back to the top of the Home tab.
      _homeNavigator.currentState?.popUntil((route) => route.isFirst);
      return;
    }
    nav.select(tab);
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
            NavigatorPopHandler(
              enabled: tab == MainTab.home,
              onPopWithResult: (_) => _homeNavigator.currentState?.maybePop(),
              child: Navigator(
                key: _homeNavigator,
                onGenerateInitialRoutes: (_, _) => [
                  RoutesManager.onGenerateRoute(
                    const RouteSettings(name: RoutesManager.home),
                  ),
                ],
                onGenerateRoute: RoutesManager.onGenerateRoute,
              ),
            ),
            const TabPlaceholderScreen(
              icon: AppIcons.sparkles,
              title: AppStrings.navSmartTrip,
            ),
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
