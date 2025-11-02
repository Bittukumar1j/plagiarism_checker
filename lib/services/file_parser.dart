import 'dart:io';
import 'dart:typed_data';
import 'package:pdf_text/pdf_text.dart';
import 'package:docx_to_text/docx_to_text.dart';

class FileParser {
  static Future<String> extractText(String filePath) async {
    final extension = filePath.split('.').last.toLowerCase();

    if (extension == 'txt') {
      // Read plain text file
      return await File(filePath).readAsString();
    }
    else if (extension == 'pdf') {
      // Extract text from PDF using pdf_text package
      final pdf = await PDFDoc.fromPath(filePath);
      final text = await pdf.text;
      return text;
    }
    else if (extension == 'docx') {
      // Extract text from DOCX using docx_to_text package
      final bytes = await File(filePath).readAsBytes(); // Convert file to Uint8List
      final text = await docxToText(bytes); // Pass Uint8List to function
      return text ?? '';
    }
    else {
      throw Exception('Unsupported file type: $extension');
    }
  }
}
