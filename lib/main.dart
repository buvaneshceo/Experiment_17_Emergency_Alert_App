import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import 'screens/alert_dashboard_screen.dart';

void main() {
  debugPrint('AlertNow starting...');

  runApp(const AlertNowApp());
}

class AlertNowApp extends StatelessWidget {
  const AlertNowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AlertNow',

      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor:
            const Color(0xFFF8F8F8),
        inputDecorationTheme:
            const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
        ),
      ),

      home: const AlertDashboardScreen(),
    );
  }
}