import 'package:flutter/material.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F3EF),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Choose Your Role",
          style: TextStyle(
            color: Color(0xFF2E2E2E),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 40),

            _roleCard(
              context,
              title: "I am a Patient",
              icon: Icons.spa, // 🌼 flower-like icon
              color: const Color(0xFFF7AFA0),
              onTap: () {
                Navigator.pushNamed(context, '/patient_tutorial');
              },
            ),

            const SizedBox(height: 30),

            _roleCard(
              context,
              title: "I am a Caregiver",
              icon: Icons.eco, // 🌿 leaf-like icon
              color: const Color(0xFFC8E6C9),
              onTap: () {
                Navigator.pushNamed(context, '/caregiver_tutorial');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleCard(BuildContext context,
      {required String title,
      required IconData icon,
      required Color color,
      required Function onTap}) {
    return InkWell(
      onTap: () => onTap(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 35,
              backgroundColor: color,
              child: Icon(icon, size: 40, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF2E2E2E),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
