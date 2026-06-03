import 'package:flutter/material.dart';

class AppTheme {
  static List<Color> _themeGradient(String name) {
    final map = {
      'Premier League': [Colors.purple.shade400, Colors.black],
      'Bundesliga': [Colors.red.shade400, Colors.black],
      'UEFA Champions League': [
        const Color(0xFF001A3D),
        const Color(0xFF000000)
      ],
      'Europa League': [Colors.deepOrange.shade400, Colors.black],
      'Conference League': [Colors.green.shade400, Colors.black],
      'Asian Cup': [Colors.deepOrange.shade300, Colors.black],
      'La Liga': [Colors.red.shade700, Colors.black],
      'Serie A': [Colors.blueAccent, Colors.black],
      'Ligue 1': [Colors.blue.shade700, Colors.black],
      'FIFA World Cup': [Colors.teal.shade700, Colors.black],
      'UEFA Euro': [Colors.blue.shade700, Colors.black],
      'Copa América': [Colors.amber.shade900, Colors.black],
      'AFCON': [Colors.green.shade700, Colors.black],
    };
    return map[name] ?? [Colors.grey.shade800, Colors.black];
  }

  static Color accentFor(String name) {
    // Use the first color of the tournament gradient as the accent.
    return _themeGradient(name).first;
  }

  static LinearGradient backgroundWhiteAccent(String name) {
    // Home-like: tournament accent at top, then soft white down to white.
    return const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        // top uses accent, we blend at render time using AppBar + content
        // but here we mimic the home-style: accent overlay to soft white
        // Note: first color will come from AppBar itself; gradient starts soft
        Color(0xFFEFF3F9),
        Colors.white,
      ],
      stops: [0.0, 1.0],
    );
  }

  static LinearGradient cardWhiteAccent(String name) {
    final pair = _themeGradient(name);
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        pair.first.withOpacity(0.9),
        Color.lerp(
            pair.last, Colors.white, 0.08)!, // keep mostly tournament tone
      ],
    );
  }
}
