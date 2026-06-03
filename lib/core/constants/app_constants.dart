// lib/core/constants/app_constants.dart

import 'package:flutter/material.dart';

/// Application-level constants
class AppConstants {
  // App Info
  static const String appName = 'BallVault';
  static const String appVersion = '1.0.0';

  // Animation Durations
  static const Duration splashDuration = Duration(seconds: 3);
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration slowAnimationDuration = Duration(milliseconds: 600);
  static const Duration fastAnimationDuration = Duration(milliseconds: 150);

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double extraLargePadding = 32.0;

  static const double defaultBorderRadius = 16.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 20.0;
  static const double extraLargeBorderRadius = 24.0;

  static const double cardElevation = 4.0;
  static const double appBarElevation = 0.0;

  // Timeline Constants (from history_page)
  static const double timelineTileHeight = 140.0;
  static const double timelineVerticalSpacing = 35.0;
  static const double timelineDotSize = 24.0;
  static const double timelineLineWidth = 3.0;

  // Icon Sizes
  static const double smallIconSize = 20.0;
  static const double defaultIconSize = 24.0;
  static const double largeIconSize = 32.0;
  static const double extraLargeIconSize = 48.0;

  // Font Sizes
  static const double titleFontSize = 22.0;
  static const double headingFontSize = 18.0;
  static const double subheadingFontSize = 15.0;
  static const double bodyFontSize = 14.0;
  static const double captionFontSize = 12.0;
  static const double smallFontSize = 10.0;

  // Font Weights
  static const FontWeight lightWeight = FontWeight.w300;
  static const FontWeight regularWeight = FontWeight.w400;
  static const FontWeight mediumWeight = FontWeight.w500;
  static const FontWeight semiBoldWeight = FontWeight.w600;
  static const FontWeight boldWeight = FontWeight.w700;
  static const FontWeight extraBoldWeight = FontWeight.w800;
  static const FontWeight blackWeight = FontWeight.w900;

  // Letter Spacing
  static const double defaultLetterSpacing = 0.5;
  static const double tightLetterSpacing = 0.3;
  static const double wideLetterSpacing = 0.8;
  static const double extraWideLetterSpacing = 1.1;
  static const double superWideLetterSpacing = 1.5;

  // Line Height
  static const double defaultLineHeight = 1.5;
  static const double tightLineHeight = 1.3;
  static const double relaxedLineHeight = 1.6;

  // Tournament Types
  static const String clubTournamentType = 'club';
  static const String internationalTournamentType = 'international';

  // Player Stat Types
  static const String goalsStatType = 'goals';
  static const String assistsStatType = 'assists';
  static const String cleanSheetsStatType = 'cleansheets';
  static const String potmStatType = 'potm';

  // Tab Labels
  static const String clubFootballTab = 'Club Football';
  static const String internationalFootballTab = 'International Football';
  static const String groupStageTab = 'Group Stage';
  static const String knockoutStageTab = 'Knockout Stage';

  // Placeholder Texts
  static const String comingSoonText = 'Coming soon';
  static const String noDataAvailable = 'No data available';
  static const String searchHintText = 'Search leagues or tournaments...';

  // Error Messages
  static const String genericErrorMessage =
      'Something went wrong. Please try again.';
  static const String noInternetMessage =
      'No internet connection. Please check your network.';
  static const String dataNotFoundMessage = 'Data not found.';

  // Private constructor to prevent instantiation
  AppConstants._();
}
