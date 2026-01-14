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

class RippleImage extends StatefulWidget {
  const RippleImage({
    Key? key,
    this.width,
    this.height,
    this.size,
    required this.image,
    required this.image2,
    required this.condition,
    required this.radius,
    this.padding = 0.0,
    this.action,
  }) : super(key: key);

  /// Explicit width (overridden by [size] if provided)
  final double? width;

  /// Explicit height (overridden by [size] if provided)
  final double? height;

  /// If provided, both width & height = size
  final double? size;

  /// First Base64‐encoded image
  final String image;

  /// Second Base64‐encoded image
  final String image2;

  /// When true shows [image2], otherwise [image]
  final bool condition;

  /// Corner radius of the image
  final double radius;

  /// Inner padding around the image
  final double padding;

  /// Action to run on tap
  final VoidCallback? action;

  @override
  State<RippleImage> createState() => _RippleImageState();
}

class _RippleImageState extends State<RippleImage> {
  late final MemoryImage _img1;
  late final MemoryImage _img2;
  late final double _w, _h;

  @override
  void initState() {
    super.initState();
    // Decode images once
    _img1 = MemoryImage(_decodeBase64(widget.image));
    _img2 = MemoryImage(_decodeBase64(widget.image2));
    // Determine final width & height
    if (widget.size != null) {
      _w = _h = widget.size!;
    } else {
      _w = widget.width ?? double.infinity;
      _h = widget.height ?? double.infinity;
    }
  }

  Uint8List _decodeBase64(String data) {
    final raw = data.contains(',') ? data.split(',').last : data;
    try {
      return base64Decode(raw.trim());
    } catch (_) {
      return Uint8List(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = widget.condition ? _img2 : _img1;
    return SizedBox(
      width: _w,
      height: _h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.radius),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.action,
            borderRadius: BorderRadius.circular(widget.radius),
            // slightly lighter ripple effect
            splashColor: Colors.black.withOpacity(0.04),
            highlightColor: Colors.black.withOpacity(0.04),
            child: Padding(
              padding: EdgeInsets.all(widget.padding),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(widget.radius),
                child: Image(
                  image: provider,
                  width: _w - widget.padding * 2,
                  height: _h - widget.padding * 2,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
