class ApiEndpoints {
  // 🔹 Replace with your backend URL
  static const String baseUrl = "http://localhost:5000/api";

  // 🔹 Endpoint for plagiarism checking
  static const String plagiarismCheck = "$baseUrl/plagiarism_check";

  // 🔹 Optional: endpoint for AI content detection
  static const String aiDetection = "$baseUrl/ai_detect";
}
