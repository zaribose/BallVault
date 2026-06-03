// lib/core/theme/tournament_colors.dart

import 'package:flutter/material.dart';

/// Tournament-specific color mappings
class TournamentColors {
  // Tournament Names (Keys)
  static const String premierLeague = 'Premier League';
  static const String laLiga = 'La Liga';
  static const String bundesliga = 'Bundesliga';
  static const String serieA = 'Serie A';
  static const String ligue1 = 'Ligue 1';
  static const String championsLeague = 'Champions League';
  static const String europaLeague = 'Europa League';
  static const String worldCup = 'World Cup';
  static const String euros = 'Euros';
  static const String copaAmerica = 'Copa America';
  static const String afcon = 'AFCON';
  static const String asianCup = 'Asian Cup';
  static const String conferenceLeague = 'Conference League';

  // Color Map
  static final Map<String, Color> tournamentColorMap = {
    premierLeague: const Color(0xFF7C3FDB), // Purple
    laLiga: const Color(0xFFF97316), // Orange
    bundesliga: const Color(0xFFEF4444), // Red
    serieA: const Color(0xFF1D8DA6), // Cyan/Teal
    ligue1: const Color(0xFF0EA5E9), // Sky blue
    championsLeague: const Color(0xFF6366F1), // Indigo
    europaLeague: const Color(0xFFF97316), // Orange
    worldCup: const Color(0xFFF59E0B), // Amber/Gold
    euros: const Color(0xFF3B82F6), // Blue
    copaAmerica: const Color(0xFF10B981), // Green
    afcon: const Color(0xFF22C55E), // Green
    asianCup: const Color(0xFFEC4899), // Pink
    conferenceLeague: const Color(0xFF10B981), // Green
  };

  /// Get accent color for a tournament
  static Color getAccentColor(String tournamentName) {
    return tournamentColorMap[tournamentName] ?? Colors.blue;
  }

  /// Get gradient for a tournament (white to very subtle accent)
  static LinearGradient getBackgroundGradient(String tournamentName) {
    final accent = getAccentColor(tournamentName);
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.white,
        accent.withOpacity(0.02), // Very subtle accent, almost pure white
      ],
    );
  }

  /// Get card gradient for a tournament (white with accent tint)
  static LinearGradient getCardGradient(String tournamentName) {
    final accent = getAccentColor(tournamentName);
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.white,
        accent.withOpacity(0.05),
      ],
    );
  }

  /// Get a darker shade of the accent color
  static Color getDarkerAccent(String tournamentName, [double factor = 0.2]) {
    final accent = getAccentColor(tournamentName);
    return Color.lerp(accent, Colors.black, factor) ?? accent;
  }

  /// Get a lighter shade of the accent color
  static Color getLighterAccent(String tournamentName, [double factor = 0.3]) {
    final accent = getAccentColor(tournamentName);
    return Color.lerp(accent, Colors.white, factor) ?? accent;
  }

  /// Get the DetailScreen splash gradient colors (matches detailscreen.dart)
  /// Returns [topColor, bottomColor] for creating LinearGradient
  static List<Color> getSplashGradient(String tournamentName) {
    final map = {
      "Premier League": [Colors.purple.shade400, Colors.black],
      "Bundesliga": [Colors.red.shade400, Colors.black],
      "UEFA Champions League": [
        const Color(0xFF3B5998), // Indigo/royal blue (top)
        const Color(0xFF0B1B3D), // Deep navy (bottom) - official UCL branding
      ],
      "Europa League": [Colors.deepOrange.shade400, Colors.black],
      "Conference League": [Colors.green.shade400, Colors.black],
      "Asian Cup": [Colors.deepOrange.shade300, Colors.black],
      "La Liga": [Colors.red.shade700, Colors.black],
      "Serie A": [Colors.blueAccent, Colors.black],
      "Ligue 1": [Colors.blue.shade700, Colors.black],
      "FIFA World Cup": [Colors.teal.shade700, Colors.black],
      "UEFA Euro": [Colors.blue.shade700, Colors.black],
      "Copa América": [Colors.amber.shade900, Colors.black],
      "AFCON": [Colors.green.shade700, Colors.black],
    };
    return map[tournamentName] ?? [Colors.grey.shade800, Colors.black];
  }

  /// Get the primary accent color from splash gradient (first color)
  static Color getPrimaryColorFromGradient(String tournamentName) {
    return getSplashGradient(tournamentName)[0];
  }

  /// Private constructor to prevent instantiation
  TournamentColors._();
}
