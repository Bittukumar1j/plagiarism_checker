import 'package:flutter/material.dart';
import '../utils/theme.dart';

class ResultCard extends StatelessWidget {
  final double score;
  const ResultCard({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final isHigh = score > 40; // >40% considered high plagiarism

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      color: isHigh ? Colors.red[100] : Colors.green[100],
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Plagiarism Score",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isHigh ? Colors.red[800] : Colors.green[800],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "${score.toStringAsFixed(1)}%",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: isHigh ? Colors.red : Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              isHigh ? "High similarity detected!" : "Content looks original.",
              style: TextStyle(
                fontSize: 16,
                color: isHigh ? Colors.red[700] : Colors.green[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
