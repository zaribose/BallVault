// lib/core/widgets/network_or_asset_image.dart

import 'package:flutter/material.dart';
import '../config/app_config.dart';
import '../constants/app_constants.dart';

/// Widget that attempts to load an image from a remote URL first and
/// falls back to a local asset when the network image fails or the URL
/// is not provided.
///
/// This widget supports:
/// - Remote URL loading from Firebase Hosting
/// - Automatic fallback to local assets
/// - Placeholder during loading
/// - Error handling with broken image icon
/// - Customizable border radius and dimensions
class NetworkOrAssetImage extends StatefulWidget {
  /// Optional remote URL for the image
  final String? remoteUrl;

  /// Local asset path (required as fallback)
  final String assetPath;

  /// How the image should fit in the box
  final BoxFit fit;

  /// Optional height constraint
  final double? height;

  /// Optional width constraint
  final double? width;

  /// Optional border radius for rounded corners
  final BorderRadius? borderRadius;

  /// Optional placeholder widget while loading
  final Widget? placeholder;

  const NetworkOrAssetImage({
    super.key,
    this.remoteUrl,
    required this.assetPath,
    this.fit = BoxFit.cover,
    this.height,
    this.width,
    this.borderRadius,
    this.placeholder,
  });

  @override
  State<NetworkOrAssetImage> createState() => _NetworkOrAssetImageState();
}

class _NetworkOrAssetImageState extends State<NetworkOrAssetImage> {
  bool _networkFailed = false;
  bool _checked = false;

  @override
  void initState() {
    super.initState();
    // Determine an effective remote URL. If the widget provided one, use it.
    // Otherwise, if the assetPath looks like a bundled asset (starts with
    // 'assets/'), derive a hosting URL using AppConfig.firebaseHostingBaseUrl
    // which should point to your Firebase Hosting site.
    final effective = _effectiveRemoteUrl();
    if (effective != null && effective.isNotEmpty) {
      _precacheNetwork(effective);
    } else {
      _checked = true;
    }
  }

  /// Attempt to precache the network image
  Future<void> _precacheNetwork(String url) async {
    try {
      final image = NetworkImage(url);
      await precacheImage(image, context);
      if (mounted) {
        setState(() {
          _networkFailed = false;
          _checked = true;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _networkFailed = true;
          _checked = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final border = widget.borderRadius ??
        BorderRadius.circular(AppConstants.smallBorderRadius);

    Widget child;

    // If we haven't checked yet and we have a placeholder, show it while
    // the precache is running. Otherwise, show the asset immediately if no
    // effective remote URL was available.
    final effUrl = _effectiveRemoteUrl();
    if (!_checked && (effUrl ?? '').isNotEmpty) {
      child = widget.placeholder ?? _buildDefaultPlaceholder();
    } else if ((effUrl ?? '').isEmpty || _networkFailed) {
      child = _buildAssetImage();
    } else {
      // network available and precache succeeded — use effective URL
      child = _buildNetworkImage(effUrl!);
    }

    return ClipRRect(
      borderRadius: border,
      child: child,
    );
  }

  /// Build the asset image widget
  Widget _buildAssetImage() {
    return Image.asset(
      widget.assetPath,
      fit: widget.fit,
      height: widget.height,
      width: widget.width,
      errorBuilder: (c, e, s) => _buildErrorWidget(),
    );
  }

  /// Build the network image widget
  Widget _buildNetworkImage(String url) {
    return Image.network(
      url,
      fit: widget.fit,
      height: widget.height,
      width: widget.width,
      loadingBuilder: (c, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return widget.placeholder ??
            const Center(child: CircularProgressIndicator());
      },
      errorBuilder: (c, e, s) {
        // if network fails during actual render, fall back to asset
        return _buildAssetImage();
      },
    );
  }

  /// Build default placeholder
  Widget _buildDefaultPlaceholder() {
    return Container(
      color: Colors.black12,
      height: widget.height,
      width: widget.width,
      child: const Center(
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    );
  }

  /// Build error widget
  Widget _buildErrorWidget() {
    return Container(
      color: Colors.black12,
      height: widget.height,
      width: widget.width,
      child: const Center(
        child: Icon(Icons.broken_image, color: Colors.grey),
      ),
    );
  }

  /// Get the effective remote URL
  ///
  /// If remoteUrl is provided, use it directly.
  /// If assetPath starts with 'assets/', generate Firebase Hosting URL.
  String? _effectiveRemoteUrl() {
    if ((widget.remoteUrl ?? '').isNotEmpty) return widget.remoteUrl;

    // If the asset path starts with 'assets/' (common Flutter convention),
    // generate a hosting URL like: https://<site>.web.app/assets/<file>
    final a = widget.assetPath;
    if (a.isEmpty) return null;

    if (a.startsWith('assets/')) {
      return AppConfig.getRemoteAssetUrl(a);
    }

    return null;
  }
}
