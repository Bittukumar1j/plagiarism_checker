class PlagiarismResult {
  final double score; // Plagiarism percentage
  final List<String> sources; // URLs or references of matched content
  final bool isAIContent; // Whether the text seems AI-generated
  final String summary; // Short analysis text

  PlagiarismResult({
    required this.score,
    required this.sources,
    required this.isAIContent,
    required this.summary,
  });

  factory PlagiarismResult.fromJson(Map<String, dynamic> json) {
    return PlagiarismResult(
      score: (json['score'] ?? 0).toDouble(),
      sources: List<String>.from(json['sources'] ?? []),
      isAIContent: json['isAIContent'] ?? false,
      summary: json['summary'] ?? "No summary available",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'score': score,
      'sources': sources,
      'isAIContent': isAIContent,
      'summary': summary,
    };
  }
}
