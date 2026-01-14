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
import 'dart:async'; // ← Добавлено для Timer

class RippleImageTextWidget extends StatefulWidget {
  const RippleImageTextWidget({
    Key? key,
    this.width,
    this.height,
    required this.backgroundColor,
    required this.radius,
    required this.imageLight,
    required this.imageDark,
    required this.text,
    required this.fontSize,
    required this.fontWeight,
    required this.textColor,
    this.imageSize = 24.0,
    this.border = 0.0,
    this.borderColor = Colors.transparent,
    this.action,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Color backgroundColor;
  final double radius;
  final String imageLight;
  final String imageDark;
  final String text;
  final double fontSize;
  final double fontWeight;
  final Color textColor;
  final double imageSize;
  final double border;
  final Color borderColor;
  final VoidCallback? action;

  @override
  _RippleImageTextWidgetState createState() => _RippleImageTextWidgetState();
}

class _RippleImageTextWidgetState extends State<RippleImageTextWidget> {
  static final Map<String, MemoryImage> _cache = {};
  late final MemoryImage _lightImg, _darkImg;
  bool _showHoldOverlay = false;
  Timer? _holdTimer;

  @override
  void initState() {
    super.initState();
    _lightImg = _getImage(widget.imageLight);
    _darkImg = _getImage(widget.imageDark);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(_lightImg, context);
    precacheImage(_darkImg, context);
  }

  MemoryImage _getImage(String data) {
    if (_cache.containsKey(data)) return _cache[data]!;
    final raw = data.contains(',') ? data.split(',').last : data;
    Uint8List bytes;
    try {
      bytes = base64Decode(raw.trim());
    } catch (_) {
      bytes = Uint8List(0);
    }
    final img = MemoryImage(bytes);
    _cache[data] = img;
    return img;
  }

  FontWeight _mapWeight(double w) {
    switch (w.toInt()) {
      case 100:
        return FontWeight.w100;
      case 200:
        return FontWeight.w200;
      case 300:
        return FontWeight.w300;
      case 400:
        return FontWeight.w400;
      case 500:
        return FontWeight.w500;
      case 600:
        return FontWeight.w600;
      case 700:
        return FontWeight.w700;
      case 800:
        return FontWeight.w800;
      case 900:
        return FontWeight.w900;
      default:
        return FontWeight.normal;
    }
  }

  void _onTapDown(TapDownDetails details) {
    _holdTimer?.cancel();
    _holdTimer = Timer(const Duration(seconds: 1), () {
      setState(() => _showHoldOverlay = true);
    });
  }

  void _onTapUp(TapUpDetails details) {
    _holdTimer?.cancel();
    setState(() => _showHoldOverlay = false);
    widget.action?.call();
  }

  void _onTapCancel() {
    _holdTimer?.cancel();
    setState(() => _showHoldOverlay = false);
  }

  @override
  Widget build(BuildContext context) {
    final provider =
        Theme.of(context).brightness == Brightness.dark ? _darkImg : _lightImg;

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Material(
        color: widget.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.radius),
          side: BorderSide(width: widget.border, color: widget.borderColor),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTapDown: _onTapDown,
          onTapUp: _onTapUp,
          onTapCancel: _onTapCancel,
          onTap: widget.action,
          borderRadius: BorderRadius.circular(widget.radius),
          splashColor: Colors.black.withOpacity(0.2),
          highlightColor: Colors.black.withOpacity(0.1),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image(
                      image: provider,
                      width: widget.imageSize,
                      height: widget.imageSize,
                      fit: BoxFit.contain,
                      gaplessPlayback: true,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      widget.text,
                      style: TextStyle(
                        fontSize: widget.fontSize,
                        fontWeight: _mapWeight(widget.fontWeight),
                        color: widget.textColor,
                      ),
                    ),
                  ],
                ),
              ),
              if (_showHoldOverlay)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(widget.radius),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
