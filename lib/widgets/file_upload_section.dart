import 'package:flutter/material.dart';
import '../utils/theme.dart';

class FileUploadSection extends StatefulWidget {
  const FileUploadSection({super.key});

  @override
  State<FileUploadSection> createState() => _FileUploadSectionState();
}

class _FileUploadSectionState extends State<FileUploadSection> {
  String? _selectedFileName;

  void _selectFile() {
    setState(() {
      _selectedFileName = "example_document.txt";
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("File uploaded successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.insert_drive_file, size: 30),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _selectedFileName ?? "No file selected",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                TextButton(
                  onPressed: _selectFile,
                  child: const Text("Choose File"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
