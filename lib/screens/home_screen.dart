import 'package:flutter/material.dart';
import '../widgets/text_input_area.dart';
import '../widgets/upload_button.dart';
import '../widgets/progress_loader.dart';
import '../screens/result_screen.dart';
import '../utils/theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _textController = TextEditingController();
  bool _isLoading = false;

  void _analyzeText() async {
    if (_textController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter or upload text.")),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Simulate backend call delay
    await Future.delayed(const Duration(seconds: 3));

    setState(() => _isLoading = false);

    // Navigate to result screen with dummy score
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          score: 18.5,
          sources: [
            "https://example.com/source1",
            "https://example.com/source2",
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text("AI Plagiarism Checker"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              const UploadButton(),
              const SizedBox(height: 20),
              TextInputArea(controller: _textController),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _analyzeText,
                icon: const Icon(Icons.search),
                label: const Text(
                  "Analyze Text",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              if (_isLoading) const ProgressLoader(),

              // 🔹 Attractive Footer (About Section)
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E2C),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  children: [
                    Text(
                      'About Plagiarism Checker AI',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Our AI tool helps detect copied or duplicated content accurately. '
                          'It compares your text with online databases, highlights matches, '
                          'and ensures your content’s originality and authenticity.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text(
                      '© 2025 Plagiarism Checker AI | Built with ❤️ using Flutter',
                      style: TextStyle(color: Colors.white38, fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
