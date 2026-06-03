import 'package:flutter/material.dart';
import '../config.dart';

/// Widget that attempts to load an image from a remote URL first and
/// falls back to a local asset when the network image fails or the URL
/// is not provided.
class NetworkOrAssetImage extends StatefulWidget {
  final String? remoteUrl;
  final String assetPath;
  final BoxFit fit;
  final double? height;
  final double? width;
  final BorderRadius? borderRadius;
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
    // which should point to your Firebase Hosting site (e.g. https://ballvault.web.app).
    final effective = _effectiveRemoteUrl();
    if (effective != null && effective.isNotEmpty) {
      _precacheNetwork(effective);
    } else {
      _checked = true;
    }
  }

  Future<void> _precacheNetwork(String url) async {
    try {
      final image = NetworkImage(url);
      // Add timeout to prevent long waits - fallback to assets after 2 seconds
      await precacheImage(image, context).timeout(
        const Duration(seconds: 1),
        onTimeout: () {
          // Timeout occurred, will fallback to asset
          throw Exception('Network image precache timeout');
        },
      );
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
    final border = widget.borderRadius ?? BorderRadius.circular(8);

    Widget child;

    // If we haven't checked yet and we have a placeholder, show it while
    // the precache is running. Otherwise, show the asset immediately if no
    // effective remote URL was available.
    final effUrl = _effectiveRemoteUrl();
    if (!_checked && (effUrl ?? '').isNotEmpty) {
      child = widget.placeholder ?? Container(color: Colors.black12);
    } else if ((effUrl ?? '').isEmpty || _networkFailed) {
      child = Image.asset(
        widget.assetPath,
        fit: widget.fit,
        height: widget.height,
        width: widget.width,
        errorBuilder: (c, e, s) => Container(
          color: Colors.black12,
          height: widget.height,
          width: widget.width,
          child: const Center(child: Icon(Icons.broken_image)),
        ),
      );
    } else {
      // network available and precache succeeded — use effective URL
      final url = effUrl!;
      child = Image.network(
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
          return Image.asset(
            widget.assetPath,
            fit: widget.fit,
            height: widget.height,
            width: widget.width,
            errorBuilder: (c2, e2, s2) => Container(
              color: Colors.black12,
              height: widget.height,
              width: widget.width,
              child: const Center(child: Icon(Icons.broken_image)),
            ),
          );
        },
      );
    }

    return ClipRRect(borderRadius: border, child: child);
  }

  String? _effectiveRemoteUrl() {
    if ((widget.remoteUrl ?? '').isNotEmpty) return widget.remoteUrl;
    // If the asset path starts with 'assets/' (common Flutter convention),
    // generate a hosting URL like: https://<site>.web.app/assets/<file>
    final a = widget.assetPath;
    if (a.isEmpty) return null;
    if (a.startsWith('assets/')) {
      final trimmed = a.replaceFirst('assets/', '');
      final base = AppConfig.firebaseHostingBaseUrl;
      if (base.endsWith('/')) {
        return '$base$trimmed';
      }
      return '$base/assets/$trimmed';
    }
    return null;
  }
}
