import 'package:flutter/material.dart';

class AppTheme {
  // Background color for all pages
  static const Color bgColor = Color(0xFFF8F9FA);

  // Primary and secondary colors
  static const Color primaryColor = Color(0xFFFF6347); // 🔥 Tomato Red
  static const Color accentColor = Color(0xFFFFA07A); // Light Salmon for highlights

  // Text colors
  static const Color textColor = Colors.black87; // Updated for better readability
  static const Color subTextColor = Color(0xFF6C757D);

  // Card and container colors
  static const Color cardColor = Colors.white; // Keep clean contrast

  // ThemeData for the whole app
  static ThemeData lightTheme = ThemeData(
    primaryColor: primaryColor,
    scaffoldBackgroundColor: bgColor,

    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      titleTextStyle: TextStyle(
        color: Colors.black87, // Title color changed to black87
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'Poppins',
      ),
      iconTheme: IconThemeData(color: Colors.black87),
      centerTitle: true,
      elevation: 0,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.black87, // Button text in black87
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      ),
    ),

    textTheme: const TextTheme(
      bodyMedium: TextStyle(
        color: Colors.black87,
        fontFamily: 'Poppins',
      ),
      bodyLarge: TextStyle(
        color: Colors.black87,
        fontFamily: 'Poppins',
      ),
      titleLarge: TextStyle(
        color: Colors.black87,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
      foregroundColor: Colors.black87,
    ),

    cardColor: cardColor,
    fontFamily: 'Poppins',
  );
}
