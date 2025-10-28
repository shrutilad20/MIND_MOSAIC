import 'package:flutter/material.dart';

class MoodTracker extends StatelessWidget {
  const MoodTracker({super.key});

  @override
  Widget build(BuildContext context) {
    final moods = [
      {"emoji": "😀", "label": "Happy"},
      {"emoji": "🙂", "label": "Okay"},
      {"emoji": "😟", "label": "Worried"},
      {"emoji": "😢", "label": "Sad"},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF6F3EF),
        title: const Text(
          "How are you feeling?",
          style: TextStyle(color: Color(0xFF2E2E2E)),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: moods.map((m) {
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: ListTile(
                leading: Text(m["emoji"]!, style: const TextStyle(fontSize: 32)),
                title: Text(
                  m["label"]!,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w500),
                ),
                onTap: () {},
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
