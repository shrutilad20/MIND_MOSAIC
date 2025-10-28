import 'package:flutter/material.dart';
import 'splashscreen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mind Mosaic',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F3EF), // Pastel Cream
        fontFamily: 'Roboto',
      ),
      home: const Splashscreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
      },
    );
  }
}
