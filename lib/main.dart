import 'package:flutter/material.dart';

import 'config/theme_manager.dart';
import 'core/routes/routes_manager.dart';

void main() {
  runApp(const ComeToEgyApp());
}

class ComeToEgyApp extends StatelessWidget {
  const ComeToEgyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ComeToEgy',
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.light,
      initialRoute: RoutesManager.splash,
      onGenerateRoute: RoutesManager.onGenerateRoute,
    );
  }
}
