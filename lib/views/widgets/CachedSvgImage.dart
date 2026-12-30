import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

/// Network SVG that is cached on disk (survives app restarts).
/// Shows [placeholderAsset] while loading, on network error, or if the
/// downloaded file is not a valid SVG.
class CachedSvgImage extends StatefulWidget {
  const CachedSvgImage({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.fit = BoxFit.contain,
    this.placeholderAsset = "lib/assets/images/tradesmenplaceholdericon.svg",
  });

  final String url;
  final double? height;
  final double? width;
  final BoxFit fit;
  final String placeholderAsset;

  @override
  State<CachedSvgImage> createState() => _CachedSvgImageState();
}

class _CachedSvgImageState extends State<CachedSvgImage> {
  late Future<File> _file;

  @override
  void initState() {
    super.initState();
    _file = DefaultCacheManager().getSingleFile(widget.url);
  }

  @override
  void didUpdateWidget(CachedSvgImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url) {
      _file = DefaultCacheManager().getSingleFile(widget.url);
    }
  }

  Widget _placeholder() => SvgPicture.asset(
        widget.placeholderAsset,
        height: widget.height,
        width: widget.width,
        fit: widget.fit,
      );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<File>(
      future: _file,
      builder: (context, snap) {
        if (!snap.hasData) return _placeholder();
        return SvgPicture.file(
          snap.data!,
          color: Get.context!.appColors.blackColor,
          height: widget.height,
          width: widget.width,
          fit: widget.fit,
          placeholderBuilder: (_) => _placeholder(),
          errorBuilder: (_, __, ___) => _placeholder(),
        );
      },
    );
  }
}
