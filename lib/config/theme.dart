import 'package:flutter/material.dart';

class AppTheme {
  // Background Colors - LEGO vintage
  static const Color backgroundColor = Color(0xFF1A1A2E); // Dark navy
  static const Color surfaceColor = Color(0xFF16213E); // Darker navy
  static const Color accentColor = Color(0xFFFFD700); // Bright yellow

  // Text Styles
  static const TextStyle hudLabelStyle = TextStyle(
    color: Colors.white,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    shadows: [Shadow(color: Colors.black, blurRadius: 2)],
  );

  static const TextStyle hudValueStyle = TextStyle(
    color: Color(0xFFFFD700),
    fontSize: 14,
    fontWeight: FontWeight.bold,
    shadows: [Shadow(color: Colors.black, blurRadius: 2)],
  );

  static const TextStyle gameOverStyle = TextStyle(
    color: Colors.white70,
    fontSize: 13,
  );

  static const TextStyle transitionCaptionStyle = TextStyle(
    color: Color(0xFFFFD700),
    fontSize: 15,
    fontWeight: FontWeight.w600,
    shadows: [Shadow(color: Colors.black, blurRadius: 3)],
  );

  // UI Constants
  static const double hudSpacing = 16.0;
  static const double cornerRadius = 8.0;

  // Game Colors - LEGO Bright Vibrant Theme
  static const Map<String, Color> characterColors = {
    'dino': Color(0xFF27AE60), // Bright green
    'whale': Color(0xFF3498DB), // Bright blue
    'rat': Color(0xFF8B4513), // Brown
    'monkey': Color(0xFFE67E22), // Bright orange
    'human': Color(0xFF2980B9), // Royal blue
    'bulkyhuman': Color(0xFFE74C3C), // Bright red
    'suit': Color(0xFF34495E), // Dark gray
  };

  // Accent colors for body parts
  static const Map<String, Color> characterAccents = {
    'dino': Color(0xFFFFF000), // Bright yellow
    'whale': Color(0xFFFFFFFF), // White
    'rat': Color(0xFFFFD700), // Gold
    'monkey': Color(0xFFFFF000), // Yellow
    'human': Color(0xFFF4A460), // Sandy brown (skin)
    'bulkyhuman': Color(0xFFF4A460), // Sandy brown (skin)
    'suit': Color(0xFF1ABC9C), // Turquoise
  };

  // Gradients for UI
  static LinearGradient scoreGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
  );

  static BoxShadow hudShadow = BoxShadow(
    color: Colors.black.withOpacity(0.5),
    blurRadius: 4,
    offset: const Offset(2, 2),
  );
}
