import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';
import 'theme/app_theme.dart';
import 'pages/delulu_meter_screen.dart';
import 'pages/delulu_insights_dashboard.dart';   // 👈 FIXED

void main() {
  runApp(const DeluluInsightsApp());
}

class DeluluInsightsApp extends StatelessWidget {
  const DeluluInsightsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Delulu Insights',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const DeluluInsightsDashboard(),
    );
  }
}
