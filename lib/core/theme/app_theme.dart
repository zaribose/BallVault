// lib/core/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'tournament_colors.dart';
import '../constants/app_constants.dart';

/// Application theme configuration
class AppTheme {
  /// Light theme data
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // Color Scheme
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.background,
        error: AppColors.error,
        onPrimary: AppColors.textOnPrimary,
        onSecondary: AppColors.textOnPrimary,
        onSurface: AppColors.textPrimary,
        onError: AppColors.textOnPrimary,
      ),

      // Scaffold
      scaffoldBackgroundColor: AppColors.background,

      // AppBar
      appBarTheme: const AppBarTheme(
        elevation: AppConstants.appBarElevation,
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
      ),

      // Card
      cardTheme: CardThemeData(
        elevation: AppConstants.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        ),
        color: AppColors.surface,
      ),

      // Text Theme
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: AppConstants.boldWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: AppConstants.boldWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: AppConstants.boldWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        headlineLarge: TextStyle(
          fontSize: AppConstants.titleFontSize,
          fontWeight: AppConstants.boldWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: AppConstants.semiBoldWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        headlineSmall: TextStyle(
          fontSize: AppConstants.headingFontSize,
          fontWeight: AppConstants.semiBoldWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        titleLarge: TextStyle(
          fontSize: 17,
          fontWeight: AppConstants.semiBoldWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        titleMedium: TextStyle(
          fontSize: AppConstants.subheadingFontSize,
          fontWeight: AppConstants.mediumWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        titleSmall: TextStyle(
          fontSize: AppConstants.bodyFontSize,
          fontWeight: AppConstants.mediumWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: AppConstants.regularWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
          height: AppConstants.defaultLineHeight,
        ),
        bodyMedium: TextStyle(
          fontSize: AppConstants.bodyFontSize,
          fontWeight: AppConstants.regularWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
          height: AppConstants.defaultLineHeight,
        ),
        bodySmall: TextStyle(
          fontSize: AppConstants.captionFontSize,
          fontWeight: AppConstants.regularWeight,
          color: AppColors.textSecondary,
          letterSpacing: AppConstants.defaultLetterSpacing,
          height: AppConstants.defaultLineHeight,
        ),
        labelLarge: TextStyle(
          fontSize: AppConstants.bodyFontSize,
          fontWeight: AppConstants.mediumWeight,
          color: AppColors.textPrimary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        labelMedium: TextStyle(
          fontSize: AppConstants.captionFontSize,
          fontWeight: AppConstants.mediumWeight,
          color: AppColors.textSecondary,
          letterSpacing: AppConstants.defaultLetterSpacing,
        ),
        labelSmall: TextStyle(
          fontSize: AppConstants.smallFontSize,
          fontWeight: AppConstants.regularWeight,
          color: AppColors.textTertiary,
          letterSpacing: AppConstants.tightLetterSpacing,
        ),
      ),

      // Icon Theme
      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
        size: AppConstants.defaultIconSize,
      ),

      // Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: AppConstants.cardElevation,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.largePadding,
            vertical: AppConstants.defaultPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(AppConstants.defaultBorderRadius),
          ),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: AppConstants.defaultPadding,
        ),
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: AppConstants.defaultPadding,
      ),
    );
  }

  // ===== TOURNAMENT-SPECIFIC THEME HELPERS =====

  /// Get tournament accent color (legacy method for backward compatibility)
  static Color accentFor(String tournamentName) {
    return TournamentColors.getAccentColor(tournamentName);
  }

  /// Get tournament background gradient (white + accent)
  static LinearGradient backgroundWhiteAccent(String tournamentName) {
    return TournamentColors.getBackgroundGradient(tournamentName);
  }

  /// Get tournament card gradient (white with subtle accent)
  static LinearGradient cardWhiteAccent(String tournamentName) {
    return TournamentColors.getCardGradient(tournamentName);
  }

  /// Get darker accent color
  static Color darkerAccentFor(String tournamentName, [double factor = 0.2]) {
    return TournamentColors.getDarkerAccent(tournamentName, factor);
  }

  /// Get lighter accent color
  static Color lighterAccentFor(String tournamentName, [double factor = 0.3]) {
    return TournamentColors.getLighterAccent(tournamentName, factor);
  }

  // ===== UTILITY METHODS =====

  /// Create a BoxDecoration with tournament gradient
  static BoxDecoration tournamentGradientDecoration(String tournamentName) {
    return BoxDecoration(
      gradient: backgroundWhiteAccent(tournamentName),
    );
  }

  /// Create a BoxDecoration with tournament card gradient and border radius
  static BoxDecoration tournamentCardDecoration(String tournamentName) {
    return BoxDecoration(
      gradient: cardWhiteAccent(tournamentName),
      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      boxShadow: const [
        BoxShadow(
          color: AppColors.shadow,
          blurRadius: 8,
          offset: Offset(0, 4),
        ),
      ],
    );
  }

  /// Private constructor to prevent instantiation
  AppTheme._();
}
