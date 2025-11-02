import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/plagiarism_result.dart';
import '../constants/api_endpoints.dart';

class ApiService {
  // Send text or file to backend for plagiarism check
  static Future<PlagiarismResult?> checkPlagiarism({String? text, String? filePath}) async {
    try {
      final uri = Uri.parse(ApiEndpoints.plagiarismCheck);

      var request = http.MultipartRequest('POST', uri);

      if (text != null && text.isNotEmpty) {
        request.fields['text'] = text;
      }

      if (filePath != null && filePath.isNotEmpty) {
        request.files.add(await http.MultipartFile.fromPath('file', filePath));
      }

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        return PlagiarismResult.fromJson(json.decode(responseBody));
      } else {
        print("❌ API Error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("⚠️ Error in ApiService: $e");
      return null;
    }
  }
}
