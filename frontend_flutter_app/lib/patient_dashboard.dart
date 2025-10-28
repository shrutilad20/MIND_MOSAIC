import 'package:flutter/material.dart';

class PatientDashboard extends StatelessWidget {
  const PatientDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF6F3EF),
        title: const Text(
          "Welcome 🌸",
          style: TextStyle(
            color: Color(0xFF2E2E2E),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 18,
          mainAxisSpacing: 18,
          children: [
            _dashboardCard(
              icon: Icons.mood,
              title: "Mood",
              color: const Color(0xFFF7AFA0),
              onTap: () => Navigator.pushNamed(context, '/mood'),
            ),
            _dashboardCard(
              icon: Icons.task_alt,
              title: "Routine",
              color: const Color(0xFFC8B5E8),
              onTap: () => Navigator.pushNamed(context, '/routine'),
            ),
            _dashboardCard(
              icon: Icons.edit_note,
              title: "Journal",
              color: const Color(0xFFA7E9C0),
              onTap: () => Navigator.pushNamed(context, '/journal'),
            ),
            _dashboardCard(
              icon: Icons.warning_rounded,
              title: "Help",
              color: const Color(0xFFFFD1DC),
              onTap: () => Navigator.pushNamed(context, '/help'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dashboardCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color,
              child: Icon(icon, color: Colors.white, size: 32),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF2E2E2E),
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
