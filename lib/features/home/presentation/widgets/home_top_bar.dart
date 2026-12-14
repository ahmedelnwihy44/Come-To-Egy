import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/strings.dart';
import '../../../../core/widgets/large_top_bar.dart';
import '../../../../providers/auth_provider.dart';

/// Top Bar, Large (Figma 6:134) on Home: greeting + "Explore Egypt".
class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final fullName = context.select<AuthProvider, String?>(
      (p) => p.user?.fullName,
    );
    final firstName = fullName?.trim().split(' ').first;
    final greeting = (firstName == null || firstName.isEmpty)
        ? AppStrings.welcomeGuest
        : AppStrings.welcomeBack(firstName);

    return LargeTopBar(subtitle: greeting, title: AppStrings.exploreEgypt);
  }
}
