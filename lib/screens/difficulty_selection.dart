import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class DifficultySelectionScreen extends StatelessWidget {
  final String ageGroup;
  const DifficultySelectionScreen({super.key, required this.ageGroup});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Difficulty'),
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
            _buildDifficultyCard(context, 'Easy', Icons.tag_faces, Colors.green),
            _buildDifficultyCard(context, 'Medium', Icons.psychology, Colors.orange),
            _buildDifficultyCard(context, 'Hard', Icons.stars, Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildDifficultyCard(BuildContext context, String difficulty, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: ListTile(
        leading: Icon(icon, size: 36, color: color),
        title: Text(
          difficulty,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => QuizScreen(ageGroup: ageGroup, difficulty: difficulty.toLowerCase()),
            ),
          );
        },
      ),
    );
  }
}