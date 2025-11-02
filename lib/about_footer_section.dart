import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class AboutFooterSection extends StatelessWidget {
  const AboutFooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ResponsiveRowColumn(
            layout: ResponsiveRowColumnType.COLUMN,
            children: [
              ResponsiveRowColumnItem(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Center(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/icons/plagiarism_icon.png',
                            height: 80,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'The Free Online Plagiarism Checker',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Compare your document against billions of online pages and sources.\nHighlight copied sections and view exact matches instantly.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),

                    // INFO SECTIONS
                    _buildSection(
                      title: 'How Original Is Your Text?',
                      content:
                      'Our plagiarism checker scans over 10 billion+ documents worldwide. '
                          'We never store or reuse your submissions — your text remains 100% confidential.',
                      icon: 'assets/icons/search.png',
                    ),
                    _buildSection(
                      title: 'Why Avoid Plagiarism?',
                      content:
                      'Plagiarism can ruin academic and professional reputations. '
                          'Students risk failing grades; professionals lose credibility. '
                          'Write with integrity — originality always wins!',
                      icon: 'assets/icons/warning.png',
                    ),
                    _buildSection(
                      title: 'Is It Really Free?',
                      content:
                      'Yes! Our mission is to make quality plagiarism detection free for everyone. '
                          'A premium version is available for longer documents, but 99.9% of users love our free service.',
                      icon: 'assets/icons/free.png',
                    ),

                    const SizedBox(height: 30),
                    Divider(color: Colors.grey[400]),
                    const SizedBox(height: 20),

                    // FOOTER
                    Center(
                      child: Column(
                        children: [
                          Text(
                            'PlagiarismChecker.AI',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'A free online tool for detecting plagiarism, grammar issues,\nand AI-generated text.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 13,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const SizedBox(height: 10),

                          // Social Icons Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset('assets/icons/facebook.png', height: 25),
                              const SizedBox(width: 15),
                              Image.asset('assets/icons/twitter.png', height: 25),
                              const SizedBox(width: 15),
                              Image.asset('assets/icons/youtube.png', height: 25),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Footer Text
                          Text(
                            '© 2025 PlagiarismChecker.AI — All Rights Reserved.',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Developed with ❤️ using Flutter & Dart',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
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

  Widget _buildSection({
    required String title,
    required String content,
    required String icon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(icon, height: 30, width: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 13,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
