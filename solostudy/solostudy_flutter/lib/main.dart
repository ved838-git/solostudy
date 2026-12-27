// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/calm_study_screen.dart';
import 'theme/calm_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const CalmStudyApp());
}

class CalmStudyApp extends StatelessWidget {
  const CalmStudyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CalmStudy AI',
      debugShowCheckedModeBanner: false,
      theme: buildCalmDarkTheme(),
      darkTheme: buildCalmDarkTheme(),
      themeMode: ThemeMode.dark,
      home: const CalmStudyScreen(),
    );
  }
}
