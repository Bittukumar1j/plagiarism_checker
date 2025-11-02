import 'package:flutter/material.dart';
import '../utils/theme.dart';

class UploadButton extends StatelessWidget {
  const UploadButton({super.key});

  void _pickFile(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("File picker not connected yet!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => _pickFile(context),
      icon: const Icon(Icons.upload_file),
      label: const Text("Upload File"),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        textStyle: const TextStyle(fontSize: 16),
      ),
    );
  }
}
