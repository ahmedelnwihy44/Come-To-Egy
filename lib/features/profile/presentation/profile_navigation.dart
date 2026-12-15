import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/routes_manager.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/main_nav_provider.dart';

/// Profile screens without the bottom nav (Edit profile, My reviews, My
/// interests, My Discoveries, settings, Help centre) open on the root
/// navigator, above the main screen.
Future<T?> openProfilePage<T>(BuildContext context, String route) =>
    Navigator.of(context, rootNavigator: true).pushNamed<T>(route);

/// After Log out or Delete account: forget the user, reset the tabs and go
/// to Log in with nothing to go back to.
void goToLogin(BuildContext context) {
  context.read<AuthProvider>().logout();
  context.read<MainNavProvider>().select(MainTab.home);
  Navigator.of(
    context,
    rootNavigator: true,
  ).pushNamedAndRemoveUntil(RoutesManager.login, (_) => false);
}
