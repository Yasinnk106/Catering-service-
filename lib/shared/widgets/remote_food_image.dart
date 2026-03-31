import 'dart:io';

import 'package:caterflow_app/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class RemoteFoodImage extends StatelessWidget {
  const RemoteFoodImage({
    super.key,
    required this.imageUrl,
    required this.height,
    this.width,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
  });

  final String imageUrl;
  final double height;
  final double? width;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    if (_isTestEnvironment) {
      return _FallbackImage(
        height: height,
        width: width,
        borderRadius: borderRadius,
      );
    }

    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }

          return _FallbackImage(
            height: height,
            width: width,
            borderRadius: borderRadius,
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return _FallbackImage(
            height: height,
            width: width,
            borderRadius: borderRadius,
          );
        },
      ),
    );
  }
}

class _FallbackImage extends StatelessWidget {
  const _FallbackImage({
    required this.height,
    required this.width,
    required this.borderRadius,
  });

  final double height;
  final double? width;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: const LinearGradient(
          colors: [AppPalette.gold, AppPalette.orange, AppPalette.terracotta],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(
          Icons.restaurant_menu_rounded,
          color: Colors.white.withValues(alpha: 0.9),
          size: 34,
        ),
      ),
    );
  }
}

bool get _isTestEnvironment {
  try {
    return Platform.environment.containsKey('FLUTTER_TEST');
  } catch (_) {
    return false;
  }
}
