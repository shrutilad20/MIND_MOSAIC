import 'package:flutter/material.dart';
import 'splashscreen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'role_selection.dart';
import 'tutorial_screen.dart';
import 'patient_dashboard.dart';
import 'mood_tracker.dart';
import 'daily_routine.dart';
import 'journal_voice_page.dart';
import 'games_list_page.dart';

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
        scaffoldBackgroundColor: const Color(0xFFFFF5F7),
        fontFamily: 'Poppins', // Optional: Use a custom font
        useMaterial3: true,
      ),

      // ✅ Start from Splash
      initialRoute: '/splash',

      routes: {
        // ✅ Onboarding Flow
        '/splash': (context) => const Splashscreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/role': (context) => const RoleSelectionScreen(),
        '/patient_tutorial': (context) => const TutorialScreen(isPatient: true),
        '/caregiver_tutorial': (context) => const TutorialScreen(isPatient: false),

        // ✅ Patient Navigation
        '/patient_home': (context) => const PatientDashboard(),
        '/mood': (context) => const MoodTracker(),
        '/routine': (context) => const DailyRoutinePage(),
        '/journal': (context) => const JournalPage(),
        '/games': (context) => const GamesListPage(),
      },
    );
  }
}