import 'package:flutter/material.dart';

class DailyRoutinePage extends StatelessWidget {
  const DailyRoutinePage({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = [
      {"icon": Icons.medication, "label": "Medicine"},
      {"icon": Icons.local_hospital, "label": "Doctor Visit"},
      {"icon": Icons.spa, "label": "Relax Time"},
      {"icon": Icons.walk, "label": "Short Walk"},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF6F3EF),
        title: const Text(
          "Today's Routine",
          style: TextStyle(color: Color(0xFF2E2E2E)),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(22),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Card(
            child: CheckboxListTile(
              title: Text(tasks[index]["label"] as String),
              value: false,
              secondary:
                  Icon(tasks[index]["icon"] as IconData, color: Colors.grey),
              onChanged: (val) {},
            ),
          );
        },
      ),
    );
  }
}
