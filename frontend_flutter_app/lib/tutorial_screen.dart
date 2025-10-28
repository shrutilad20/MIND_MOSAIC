import 'package:flutter/material.dart';

class TutorialScreen extends StatelessWidget {
  final bool isPatient;

  const TutorialScreen({super.key, required this.isPatient});

  @override
  Widget build(BuildContext context) {
    final pages = isPatient ? patientSteps : caregiverSteps;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),
      body: PageView.builder(
        itemCount: pages.length,
        itemBuilder: (context, index) {
          final page = pages[index];
          final isLast = index == pages.length - 1;

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(page['icon'], size: 100, color: page['color']),
                const SizedBox(height: 30),
                Text(
                  page['title'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E2E2E),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  page['desc'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6D6D6D),
                  ),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF7AFA0),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    if (isLast) {
                      Navigator.pushReplacementNamed(
                          context, isPatient ? '/patient_home' : '/caregiver_home');
                    } else {
                      PageController().nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(isLast ? "Get Started" : "Next",
                      style: const TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Map<String, dynamic>> get patientSteps => [
        {
          'icon': Icons.sentiment_satisfied_alt,
          'title': "Track Your Mood 🌸",
          'desc': "Let us know how you're feeling each day.",
          'color': const Color(0xFFF7AFA0)
        },
        {
          'icon': Icons.task_alt,
          'title': "Stay on Routine ⏰",
          'desc': "Follow daily reminders & care activities.",
          'color': const Color(0xFFC8B5E8)
        },
      ];

  List<Map<String, dynamic>> get caregiverSteps => [
        {
          'icon': Icons.monitor_heart,
          'title': "Monitor Patient Care 💗",
          'desc': "View updates and send reminders easily.",
          'color': const Color(0xFFF7AFA0)
        },
        {
          'icon': Icons.chat_bubble_outline,
          'title': "Stay Connected 💬",
          'desc': "Support your loved one anytime, anywhere.",
          'color': const Color(0xFFC8B5E8)
        },
      ];
}
