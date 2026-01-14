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

import 'dart:async';
import 'dart:math';

class TimeDisplayWidget extends StatefulWidget {
  const TimeDisplayWidget({
    Key? key,
    required this.time,
    this.width,
    this.height,
    this.fontSize = 18.0,
    this.textColor = Colors.white,
    this.backgroundColor = Colors.grey,
    this.backgroundRadius = 8.0,
    this.textMargin = 4.0,
  }) : super(key: key);

  /// Initial countdown time in milliseconds
  final int time;

  /// Optional overall width
  final double? width;

  /// Optional overall height; also used as each box's size if provided
  final double? height;

  /// Font size for digits & colon
  final double fontSize;

  /// Color of the text
  final Color textColor;

  /// Background color for each digit box
  final Color backgroundColor;

  /// Corner radius of each box
  final double backgroundRadius;

  /// Padding inside each box
  final double textMargin;

  @override
  _TimeDisplayWidgetState createState() => _TimeDisplayWidgetState();
}

class _TimeDisplayWidgetState extends State<TimeDisplayWidget> {
  late int _remainingMs;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _remainingMs = widget.time;
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        _remainingMs = max(0, _remainingMs - 1000);
      });
      if (_remainingMs <= 0) {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalSec = _remainingMs ~/ 1000;
    final mins = (totalSec ~/ 60).clamp(0, 99).toString().padLeft(2, '0');
    final secs = (totalSec % 60).clamp(0, 59).toString().padLeft(2, '0');

    // boxSize: use overall height if provided, otherwise fontSize + padding*2
    final boxSize = widget.height ?? (widget.fontSize + widget.textMargin * 2);

    final textStyle = TextStyle(
      fontSize: widget.fontSize,
      color: widget.textColor,
    );

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildBox(mins[0], boxSize, textStyle),
          const SizedBox(width: 5),
          _buildBox(mins[1], boxSize, textStyle),
          const SizedBox(width: 5),
          Text(':', style: textStyle),
          const SizedBox(width: 5),
          _buildBox(secs[0], boxSize, textStyle),
          const SizedBox(width: 5),
          _buildBox(secs[1], boxSize, textStyle),
        ],
      ),
    );
  }

  Widget _buildBox(String char, double size, TextStyle style) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(widget.backgroundRadius),
      ),
      child: Text(char, style: style),
    );
  }
}
