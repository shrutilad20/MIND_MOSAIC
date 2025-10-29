import 'package:flutter/material.dart';

class TutorialScreen extends StatefulWidget {
  final bool isPatient;

  const TutorialScreen({super.key, required this.isPatient});

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get pages =>
      widget.isPatient ? patientSteps : caregiverSteps;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      widget.isPatient ? '/patient_home' : '/caregiver_home',
                    );
                  },
                  child: const Text(
                    "Skip",
                    style: TextStyle(
                      color: Color(0xFF6D6D6D),
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),

            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: pages.length,
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                page['color'],
                                page['color'].withOpacity(0.6),
                              ],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: page['color'].withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Icon(
                            page['icon'],
                            size: 80,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 50),
                        Text(
                          page['title'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E2E2E),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          page['desc'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF6D6D6D),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 30 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? const Color(0xFFF7AFA0)
                        : const Color(0xFFD0D0D0),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Next/Get Started button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF7AFA0),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 2,
                  ),
                  onPressed: () {
                    if (_currentPage == pages.length - 1) {
                      Navigator.pushReplacementNamed(
                        context,
                        widget.isPatient ? '/patient_home' : '/caregiver_home',
                      );
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(
                    _currentPage == pages.length - 1
                        ? "Get Started"
                        : "Next",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> get patientSteps => [
        {
          'icon': Icons.sentiment_satisfied_alt,
          'title': "Track Your Mood 🌸",
          'desc':
              "Let us know how you're feeling each day. We're here to support you.",
          'color': const Color(0xFFF7AFA0)
        },
        {
          'icon': Icons.task_alt,
          'title': "Stay on Routine ⏰",
          'desc':
              "Follow daily reminders for medications, meals, and activities.",
          'color': const Color(0xFFC8B5E8)
        },
        {
          'icon': Icons.photo_album,
          'title': "Remember Memories 💝",
          'desc': "Enjoy photos and games that help you remember loved ones.",
          'color': const Color(0xFFA7E9C0)
        },
      ];

  List<Map<String, dynamic>> get caregiverSteps => [
        {
          'icon': Icons.monitor_heart,
          'title': "Monitor Patient Care 💗",
          'desc': "View updates and send reminders to your loved one easily.",
          'color': const Color(0xFFF7AFA0)
        },
        {
          'icon': Icons.chat_bubble_outline,
          'title': "Stay Connected 💬",
          'desc': "Support and communicate with your loved one anytime.",
          'color': const Color(0xFFC8B5E8)
        },
      ];
}