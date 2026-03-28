import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'design_tokens.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppTokens.primaryBlue,
        brightness: Brightness.light,
        surface: AppTokens.surfaceLight,
      ),
      scaffoldBackgroundColor: AppTokens.backgroundLight,
      
      // Adaptív Tipográfia (Tokens & Google Fonts)
      textTheme: GoogleFonts.interTextTheme(
        ThemeData.light().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: AppTokens.fontDisplay, 
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: AppTokens.fontHeadline, 
          fontWeight: FontWeight.w700,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: AppTokens.fontTitle, 
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: AppTokens.fontBodyLarge, 
          fontWeight: FontWeight.normal,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: AppTokens.fontBodyMedium, 
          fontWeight: FontWeight.normal,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: AppTokens.fontCaption,
          fontWeight: FontWeight.w500,
        ),
      ),

      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: AppTokens.elevationNone,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: AppTokens.elevationLow,
      ),

      cardTheme: CardThemeData(
        elevation: AppTokens.elevationLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusXL),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(44, 44),
          backgroundColor: AppTokens.primaryBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusL),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppTokens.spacingL,
            vertical: AppTokens.spacingM,
          ),
        ),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(44, 44),
        ),
      ),
      
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusM),
        ),
        padding: const EdgeInsets.all(AppTokens.spacingS),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppTokens.primaryBlue,
        brightness: Brightness.dark,
        surface: AppTokens.surfaceDark,
      ),
      scaffoldBackgroundColor: AppTokens.backgroundDark,
      
      textTheme: GoogleFonts.interTextTheme(
        ThemeData.dark().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: AppTokens.fontDisplay, 
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: AppTokens.fontHeadline, 
          fontWeight: FontWeight.w700,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: AppTokens.fontTitle, 
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: AppTokens.fontBodyLarge, 
          fontWeight: FontWeight.normal,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: AppTokens.fontBodyMedium, 
          fontWeight: FontWeight.normal,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: AppTokens.fontCaption,
          fontWeight: FontWeight.w500,
        ),
      ),

      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: AppTokens.elevationNone,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: AppTokens.elevationLow,
      ),

      cardTheme: CardThemeData(
        elevation: AppTokens.elevationLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusXL),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(44, 44),
          backgroundColor: AppTokens.primaryBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusL),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppTokens.spacingL,
            vertical: AppTokens.spacingM,
          ),
        ),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(44, 44),
        ),
      ),

      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusM),
        ),
        padding: const EdgeInsets.all(AppTokens.spacingS),
      ),
    );
  }
}
