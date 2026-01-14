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

import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

class CustomSliderWidget extends StatefulWidget {
  const CustomSliderWidget({
    super.key,
    this.width,
    this.height,
    required this.value,
    this.action, // ← callback with no args
  });

  /// The width the canvas will reserve.
  final double? width;

  /// The height the canvas will reserve.
  final double? height;

  /// Initial integer value (between 50 and 250).
  final int value;

  /// Action to run after the slider moves.
  /// You can bind any FlutterFlow Action here; read
  /// the new value from FFAppState().sliderValue.
  final Future<void> Function()? action;

  @override
  State<CustomSliderWidget> createState() => _CustomSliderWidgetState();
}

class _CustomSliderWidgetState extends State<CustomSliderWidget> {
  static const int _min = 50;
  static const int _max = 250;

  late double _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value.clamp(_min, _max).toDouble();
  }

  void _updateFromDx(double dx, double width) async {
    final ratio = (dx / width).clamp(0.0, 1.0);
    final newVal = (_min + ratio * (_max - _min)).round();

    setState(() => _currentValue = newVal.toDouble());

    // Save into AppState (optional)
    FFAppState().sliderValue = newVal;

    // ✅ Update existing tallHeight field in Firestore
    final userRef = currentUserReference;
    if (userRef != null) {
      await userRef.update({
        'tallHeigth': newVal, // <-- EXACT field name from Firebase
      });
    }

    // Trigger your bound Action (optional)
    widget.action?.call();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          const trackHeight = 8.0;
          const handleWidth = 6.0;
          final handleHeight = trackHeight * 2 + 5;
          final filledWidth = (_currentValue - _min) / (_max - _min) * w;
          final handleLeft = filledWidth - handleWidth / 2;

          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTapDown: (e) {
              final dx = (context.findRenderObject() as RenderBox)
                  .globalToLocal(e.globalPosition)
                  .dx;
              _updateFromDx(dx, w);
            },
            onPanStart: (details) => _updateFromDx(details.localPosition.dx, w),
            onPanUpdate: (details) =>
                _updateFromDx(details.localPosition.dx, w),
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                // Gray background track
                Container(
                  width: w,
                  height: trackHeight,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(trackHeight / 2),
                  ),
                ),
                // Filled (black) portion
                Container(
                  width: filledWidth,
                  height: trackHeight,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(trackHeight / 2),
                  ),
                ),
                // Custom rectangular thumb
                Positioned(
                  left: handleLeft.clamp(0.0, w - handleWidth),
                  child: Container(
                    width: handleWidth,
                    height: handleHeight,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(handleWidth / 2),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
