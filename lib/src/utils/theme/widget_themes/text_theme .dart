// filepath: /Users/abodimofleh/Documents/GitHub/zawajj/lib/src/utils/theme/widget_themes/text_theme.dart
import 'package:flutter/material.dart';

/* -- Light & Dark Text Themes -- */
class TTextTheme {
  TTextTheme._(); //To avoid creating instances

  static TextTheme _getTextTheme() {
    return const TextTheme(
      displayLarge: TextStyle(
        fontSize: 28.0,
        fontWeight: FontWeight.bold,
      ),
      displayMedium: TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.w700,
      ),
      displaySmall: TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.normal,
      ),
      headlineMedium: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.normal,
      ),
      titleLarge: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        fontSize: 14.0,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.0,
      ),
    );
  }

  static TextTheme get lightTextTheme {
    return _getTextTheme();
  }

  static TextTheme get darkTextTheme {
    return _getTextTheme();
  }
}
