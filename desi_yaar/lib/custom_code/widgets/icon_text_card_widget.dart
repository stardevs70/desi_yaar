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
import 'dart:async';

class IconTextCardWidget extends StatefulWidget {
  const IconTextCardWidget({
    Key? key,
    this.width,
    this.height,
    required this.backgroundColor,
    required this.radius,
    required this.imageLight,
    required this.imageDark,
    required this.title,
    required this.subtitle,
    required this.titleSize,
    required this.titleWeight,
    required this.titleColor,
    required this.subtitleSize,
    required this.subtitleWeight,
    required this.subtitleColor,
    this.imageSize = 24.0,
    this.imageMargin = 0.0,
    this.textsLeftMargin = 12.0,
    this.textMargin = 4.0, // ← new parameter
    this.border = 0.0,
    this.borderColor = Colors.transparent,
    this.action,
  }) : super(key: key);

  /// Card width
  final double? width;

  /// Card height
  final double? height;

  /// Background color
  final Color backgroundColor;

  /// Corner radius
  final double radius;

  /// Base64 icon for light theme
  final String imageLight;

  /// Base64 icon for dark theme
  final String imageDark;

  /// Main title
  final String title;

  /// Subtitle
  final String subtitle;

  /// Title text style
  final double titleSize;
  final double titleWeight;
  final Color titleColor;

  /// Subtitle text style
  final double subtitleSize;
  final double subtitleWeight;
  final Color subtitleColor;

  /// Icon size
  final double imageSize;

  /// Margin around the icon
  final double imageMargin;

  /// Space between icon and texts
  final double textsLeftMargin;

  /// Space between title and subtitle
  final double textMargin; // ← new

  /// Border
  final double border;
  final Color borderColor;

  /// Action to run on tap
  final Future Function()? action;

  @override
  _IconTextCardWidgetState createState() => _IconTextCardWidgetState();
}

class _IconTextCardWidgetState extends State<IconTextCardWidget> {
  static final Map<String, MemoryImage> _cache = {};
  late final MemoryImage _lightImg, _darkImg;
  bool _showHoldOverlay = false;
  Timer? _holdTimer;

  @override
  void initState() {
    super.initState();
    _lightImg = _getCachedImage(widget.imageLight);
    _darkImg = _getCachedImage(widget.imageDark);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(_lightImg, context);
    precacheImage(_darkImg, context);
  }

  MemoryImage _getCachedImage(String data) {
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
    Future.delayed(const Duration(milliseconds: 150), () {
      widget.action?.call();
    });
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
          splashColor: Colors.black.withOpacity(0.05),
          highlightColor: Colors.black.withOpacity(0.05),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: EdgeInsets.all(widget.imageMargin),
                      child: Image(
                        image: provider,
                        width: widget.imageSize,
                        height: widget.imageSize,
                        fit: BoxFit.contain,
                        gaplessPlayback: true,
                      ),
                    ),
                    SizedBox(width: widget.textsLeftMargin),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: FlutterFlowTheme.of(context).title2.override(
                                fontSize: widget.titleSize,
                                fontWeight: _mapWeight(widget.titleWeight),
                                color: widget.titleColor,
                              ),
                        ),
                        SizedBox(height: widget.textMargin), // ← dynamic margin
                        Text(
                          widget.subtitle,
                          style: FlutterFlowTheme.of(context)
                              .bodyText2
                              .override(
                                fontSize: widget.subtitleSize,
                                fontWeight: _mapWeight(widget.subtitleWeight),
                                color: widget.subtitleColor,
                              ),
                        ),
                      ],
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
