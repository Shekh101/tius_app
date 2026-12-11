import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import '../data/sample_user.dart';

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

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF780A3D),
        ),

        scaffoldBackgroundColor: const Color(0xFFF7F4F6),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF780A3D),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),


   home: const LoginScreen(),
    );
  }
}