import 'package:flutter/material.dart';
import '../utils/theme.dart';

class TextInputArea extends StatelessWidget {
  final TextEditingController controller;
  const TextInputArea({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: 10,
      decoration: InputDecoration(
        hintText: "Paste or type your text here...",
        filled: true,
        fillColor: AppTheme.cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}
