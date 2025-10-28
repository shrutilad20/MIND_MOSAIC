import 'package:flutter/material.dart';

class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF6F3EF),
        title: const Text(
          "Write Your Thoughts",
          style: TextStyle(color: Color(0xFF2E2E2E)),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            TextField(
              controller: controller,
              maxLines: 8,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: "How was your day?",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.mic),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF7AFA0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              label: const Text("Record Voice"),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
