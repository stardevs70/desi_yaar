// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

class Base64ImageViewer extends StatefulWidget {
  const Base64ImageViewer({
    Key? key,
    required this.imageTextDataBase64,
    this.width,
    this.height,
    this.borderRadius,
  }) : super(key: key);

  final String? imageTextDataBase64;
  final double? width;
  final double? height;
  final double? borderRadius;

  @override
  _Base64ImageViewerState createState() => _Base64ImageViewerState();
}

class _Base64ImageViewerState extends State<Base64ImageViewer> {
  // static cache to hold decoded MemoryImages
  static final Map<String, MemoryImage> _imageCache = {};

  MemoryImage? _imageProvider;

  @override
  void initState() {
    super.initState();
    _prepareImage();
  }

  Future<void> _prepareImage() async {
    final data = widget.imageTextDataBase64;
    if (data == null || data.isEmpty) return;

    // Use full string as cache key
    final key = data;
    if (_imageCache.containsKey(key)) {
      _imageProvider = _imageCache[key];
    } else {
      try {
        final bytes = await compute(_decodeBase64InBackground, data);
        final provider = MemoryImage(bytes);
        _imageCache[key] = provider;
        _imageProvider = provider;
      } catch (_) {
        // decode failed, leave _imageProvider null
      }
    }
    if (mounted) setState(() {});
  }

  static Uint8List _decodeBase64InBackground(String base64String) {
    final raw = base64String.contains(',')
        ? base64String.split(',').last
        : base64String;
    return base64Decode(raw.trim());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // precache to avoid flicker
    if (_imageProvider != null) {
      precacheImage(_imageProvider!, context);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_imageProvider == null) {
      return const SizedBox.shrink();
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius ?? 0),
      child: Image(
        image: _imageProvider!,
        width: widget.width,
        height: widget.height,
        fit: BoxFit.contain,
        gaplessPlayback: true,
      ),
    );
  }
}
