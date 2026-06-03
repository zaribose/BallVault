// lib/core/utils/asset_helper.dart

import '../config/app_config.dart';

/// Helper methods for asset URL generation
class AssetHelper {
  /// Generate hosted URL for an asset path
  ///
  /// Converts local asset path to Firebase Hosting URL:
  /// 'assets/premierleague.png' → 'https://ballvault-e0d50.web.app/assets/premierleague.png'
  static String hostedUrlForAsset(String assetPath) {
    return AppConfig.getRemoteAssetUrl(assetPath);
  }

  /// Generate hosted URL for logo
  static String? hostedLogoUrl(String? logoPath) {
    if (logoPath == null || logoPath.isEmpty) return null;
    return hostedUrlForAsset(logoPath);
  }

  /// Generate hosted URL for trophy
  static String? hostedTrophyUrl(String? trophyPath) {
    if (trophyPath == null || trophyPath.isEmpty) return null;
    return hostedUrlForAsset(trophyPath);
  }

  /// Generate hosted URL for team/country image
  static String? hostedImageUrl(String? imagePath) {
    if (imagePath == null || imagePath.isEmpty) return null;
    return hostedUrlForAsset(imagePath);
  }

  /// Generate hosted URLs for a list of asset paths
  static List<String> hostedUrlsForAssets(List<String> assetPaths) {
    return assetPaths.map((path) => hostedUrlForAsset(path)).toList();
  }

  /// Generate hosted URLs for champions (can be list of team logos)
  static List<String?> hostedChampions(List<String>? championPaths) {
    if (championPaths == null || championPaths.isEmpty) return [];
    return championPaths.map((path) => hostedImageUrl(path)).toList();
  }

  /// Check if a path is a remote URL
  static bool isRemoteUrl(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  /// Get local asset path from remote URL or return as-is if already local
  static String getLocalPath(String pathOrUrl) {
    if (isRemoteUrl(pathOrUrl)) {
      // Extract the asset path from the URL
      final uri = Uri.parse(pathOrUrl);
      final segments = uri.pathSegments;
      if (segments.isNotEmpty) {
        return 'assets/${segments.last}';
      }
    }
    return pathOrUrl;
  }

  /// Private constructor to prevent instantiation
  AssetHelper._();
}
