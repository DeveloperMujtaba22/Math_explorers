import 'package:flutter/material.dart';
import 'difficulty_selection.dart';

class AgeSelectionScreen extends StatelessWidget {
  const AgeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Age Group'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.lightBlueAccent, Colors.white],
          ),
        ),
        child: ListView(
          children: [
            _buildAgeCard(context, 'Elementary (5-8)', 'elementary', Icons.child_care),
            _buildAgeCard(context, 'Middle Elementary (8-10)', 'middle', Icons.school),
            _buildAgeCard(context, 'Upper Elementary (10-12)', 'upper', Icons.emoji_events),
          ],
        ),
      ),
    );
  }

  Widget _buildAgeCard(BuildContext context, String title, String ageGroup, IconData icon) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: ListTile(
        leading: Icon(icon, size: 36, color: Colors.lightBlue),
        title: Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DifficultySelectionScreen(ageGroup: ageGroup),
            ),
          );
        },
      ),
    );
  }
}