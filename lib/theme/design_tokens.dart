import 'package:flutter/material.dart';

/// Centralized Design Tokens for the SzeMenet application.
/// Provides consistent values for colors, spacing, typography, and shape.
class AppTokens {
  // --- Colors ---
  static const Color primaryBlue = Color(0xFF0D47A1);
  static const Color secondaryBlue = Color(0xFF1976D2);
  static const Color accentColor = Color(0xFFFFC107);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color errorColor = Color(0xFFD32F2F);
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = Color(0xFF1E1E1E);

  // --- Spacing ---
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;

  // --- Border Radius ---
  static const double radiusS = 4.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;
  static const double radiusXL = 16.0;
  static const double radiusXXL = 24.0;

  // --- Typography Scale ---
  static const double fontDisplay = 32.0;
  static const double fontHeadline = 24.0;
  static const double fontTitle = 20.0;
  static const double fontBodyLarge = 16.0;
  static const double fontBodyMedium = 14.0;
  static const double fontCaption = 12.0;

  // --- Elevations ---
  static const double elevationNone = 0.0;
  static const double elevationLow = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationHigh = 8.0;
}
