import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'config/theme_manager.dart';
import 'core/routes/routes_manager.dart';
import 'features/auth/data/repositories/mock_auth_repository.dart';
import 'features/interests/data/repositories/mock_interests_repository.dart';
import 'providers/auth_provider.dart';
import 'providers/interests_provider.dart';

void main() {
  runApp(const ComeToEgyApp());
}

class ComeToEgyApp extends StatelessWidget {
  const ComeToEgyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Swap the mocks for the real API repositories here; nothing else changes.
        ChangeNotifierProvider(create: (_) => AuthProvider(MockAuthRepository())),
        ChangeNotifierProvider(create: (_) => InterestsProvider(MockInterestsRepository())),
      ],
      child: MaterialApp(
        title: 'ComeToEgy',
        debugShowCheckedModeBanner: false,
        theme: ThemeManager.light,
        initialRoute: RoutesManager.splash,
        onGenerateRoute: RoutesManager.onGenerateRoute,
      ),
    );
  }
}
