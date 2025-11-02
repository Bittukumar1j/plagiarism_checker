import 'package:flutter/material.dart';

class ProgressLoader extends StatelessWidget {
  const ProgressLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        children: [
          SizedBox(height: 20),
          CircularProgressIndicator(strokeWidth: 4),
          SizedBox(height: 10),
          Text(
            "Analyzing text, please wait...",
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
