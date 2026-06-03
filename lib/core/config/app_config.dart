// lib/core/config/app_config.dart

/// Application configuration
class AppConfig {
  /// Firebase hosting base URL for remote assets
  static const String firebaseHostingBaseUrl =
      'https://ballvault-e0d50.web.app/assets/';

  /// Enable/disable remote assets (Firebase hosting)
  static const bool useRemoteAssets = true;

  /// Enable/disable logging
  static const bool enableLogging = true;

  /// Enable/disable debug mode
  static const bool isDebugMode = true;

  /// API timeout duration
  static const Duration apiTimeout = Duration(seconds: 30);

  /// Cache duration for assets
  static const Duration assetCacheDuration = Duration(days: 7);

  /// Private constructor to prevent instantiation
  AppConfig._();

  /// Get full remote asset URL
  static String getRemoteAssetUrl(String assetPath) {
    // Remove 'assets/' prefix if present
    final cleanPath =
        assetPath.startsWith('assets/') ? assetPath.substring(7) : assetPath;
    return '$firebaseHostingBaseUrl$cleanPath';
  }

  /// Check if remote assets should be used
  static bool shouldUseRemoteAssets() {
    return useRemoteAssets && !isDebugMode;
  }
}
