import 'package:flutter/material.dart';
import 'screens/intro_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const URideApp());
}

class URideApp extends StatelessWidget {
  const URideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'URide',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const IntroScreen(),
    );
  }
}