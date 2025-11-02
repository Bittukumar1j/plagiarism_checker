import 'package:flutter/material.dart';
import '../widgets/result_card.dart';
import '../utils/theme.dart';

class ResultScreen extends StatelessWidget {
  final double score;
  final List<String> sources;

  const ResultScreen({super.key, required this.score, required this.sources});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text("Result"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ResultCard(score: score),
            const SizedBox(height: 20),
            const Text(
              "Matched Sources:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: sources.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.link),
                      title: Text(sources[index]),
                      onTap: () {},
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                ),
                child: const Text("Check Another"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
