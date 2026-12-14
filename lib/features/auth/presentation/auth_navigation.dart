import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/routes_manager.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/interests_provider.dart';
import '../../../providers/main_nav_provider.dart';

/// After a successful log in / verified sign up: save the interests picked
/// before auth, then open the main screen and clear the auth stack.
Future<void> completeSignIn(BuildContext context) async {
  final user = context.read<AuthProvider>().user;
  if (user != null) {
    // A failed save keeps the selection in InterestsProvider for a later retry;
    // it shouldn't block the user from entering the app.
    await context.read<InterestsProvider>().saveForUser(user.id);
  }
  if (!context.mounted) return;
  context.read<MainNavProvider>().reset();
  Navigator.of(
    context,
  ).pushNamedAndRemoveUntil(RoutesManager.main, (_) => false);
}
