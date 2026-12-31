import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const TiuStudentHub());
}

class TiuStudentHub extends StatelessWidget {
  const TiuStudentHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TIU Student Hub',
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}
