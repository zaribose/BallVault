import 'package:flutter/material.dart';
import '../config.dart';

class Tournament {
  final String name;
  final String logo;
  final String trophy;
  final List<String> years;
  final Map<String, String> champions;
  final Map<String, Map<String, dynamic>> seasonDetails;
  final List<Color> themeGradient;
  final String type; // "club" or "international"
  final String? description;

  Tournament({
    required this.name,
    required this.logo,
    required this.trophy,
    required this.years,
    required this.champions,
    required this.seasonDetails,
    required this.themeGradient,
    required this.type,
    this.description,
  });

  static String? hostedUrlForAsset(String assetPath) {
    if (assetPath.isEmpty) return null;
    if (!assetPath.startsWith('assets/')) return null;
    final trimmed = assetPath.replaceFirst('assets/', '');
    final base = AppConfig.firebaseHostingBaseUrl;
    if (base.endsWith('/')) return '$base$trimmed';
    return '$base/assets/$trimmed';
  }

  String? get hostedLogoUrl => hostedUrlForAsset(logo);
  String? get hostedTrophyUrl => hostedUrlForAsset(trophy);

  Map<String, String?> get hostedChampions {
    final out = <String, String?>{};
    champions.forEach((year, assetPath) {
      out[year] = hostedUrlForAsset(assetPath);
    });
    return out;
  }

  String? seasonHostedAsset(String year, String key) {
    final info = seasonDetails[year];
    if (info == null) return null;
    final val = info[key];
    if (val is String) return hostedUrlForAsset(val);
    return null;
  }
}
