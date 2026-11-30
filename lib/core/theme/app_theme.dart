import 'package:fake_medicine_detection_app/core/constants/app_constants.dart';
import 'package:flutter/material.dart';

/// AppTheme defines the visual design system for the Fake Medicine Detection App.
/// Colors are chosen for healthcare trust: teal/blue primary, with distinct
/// risk-level colors that always include icons and text (never colour alone).
class AppTheme {
  // Brand colors
  static const Color primaryColor = Color(0xFF0E7C7B);   // Teal - trust, healthcare
  static const Color secondaryColor = Color(0xFF12B886); // Green - safety
  static const Color accentColor = Color(0xFFFFB400);    // Amber - caution

  // Risk level colors (always paired with icons and text labels)
  static const Color riskLowColor = Color(0xFF12B886);      // Green
  static const Color riskMediumColor = Color(0xFFFFB400);   // Amber
  static const Color riskHighColor = Color(0xFFE74C3C);     // Red
  static const Color riskUnknownColor = Color(0xFF95A5A6);  // Grey
  static const Color riskOfflineColor = Color(0xFF3498DB);  // Blue

  // Neutral colors
  static const Color backgroundColor = Color(0xFFF8F9FA);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF2C3E50);
  static const Color textSecondary = Color(0xFF7F8C8D);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color dividerColor = Color(0xFFE0E0E0);
  static const Color errorColor = Color(0xFFE74C3C);
  static const Color successColor = Color(0xFF27AE60);

  // Typography scale
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 20.0;
  static const double fontSizeHeading = 24.0;

  /// Light theme data
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: secondaryColor,
        surface: surfaceColor,
        background: backgroundColor,
        error: errorColor,
      ),
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: textOnPrimary,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: textOnPrimary,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: fontSizeLarge,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: dividerColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: dividerColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: primaryColor,
        unselectedItemColor: textSecondary,
        backgroundColor: surfaceColor,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontSize: fontSizeHeading, fontWeight: FontWeight.bold, color: textPrimary),
        titleLarge: TextStyle(fontSize: fontSizeXLarge, fontWeight: FontWeight.w600, color: textPrimary),
        bodyLarge: TextStyle(fontSize: fontSizeLarge, color: textPrimary),
        bodyMedium: TextStyle(fontSize: fontSizeMedium, color: textSecondary),
        labelLarge: TextStyle(fontSize: fontSizeMedium, fontWeight: FontWeight.w600, color: textPrimary),
      ),
    );
  }

  /// Returns the color for a given risk level
  static Color riskColor(String riskLevel) {
    switch (riskLevel) {
      case AppConstants.riskLow:
        return riskLowColor;
      case AppConstants.riskMedium:
        return riskMediumColor;
      case AppConstants.riskHigh:
        return riskHighColor;
      case AppConstants.riskUnknown:
        return riskUnknownColor;
      default:
        return riskUnknownColor;
    }
  }

  /// Returns the icon for a given risk level
  static IconData riskIcon(String riskLevel) {
    switch (riskLevel) {
      case AppConstants.riskLow:
        return Icons.check_circle;
      case AppConstants.riskMedium:
        return Icons.warning;
      case AppConstants.riskHigh:
        return Icons.error;
      case AppConstants.riskUnknown:
        return Icons.help_outline;
      default:
        return Icons.help_outline;
    }
  }
}