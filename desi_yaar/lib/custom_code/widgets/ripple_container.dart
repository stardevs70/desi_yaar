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

class RippleContainer extends StatelessWidget {
  const RippleContainer({
    Key? key,
    this.width,
    this.height,
    required this.text,
    required this.radius,
    required this.textColor,
    required this.background,
    required this.icon1,
    required this.icon2,
    required this.condition,
    this.action,
    this.border = 0.0,
    this.borderColor = Colors.transparent,
    required this.fontSize,
    required this.fontWeight,
  }) : super(key: key);

  /// Canvas width
  final double? width;

  /// Canvas height
  final double? height;

  /// Text to display inside the container
  final String text;

  /// Corner radius of the container
  final double radius;

  /// Color of the text
  final Color textColor;

  /// Background color of the container
  final Color background;

  /// Widget to show when condition is false
  final Widget icon1;

  /// Widget to show when condition is true
  final Widget icon2;

  /// Which icon to show
  final bool condition;

  /// Action to run on tap/long-press
  final VoidCallback? action;

  /// Border thickness
  final double border;

  /// Border color
  final Color borderColor;

  /// Font size in pixels
  final double fontSize;

  /// Numeric font weight (100, 200, …, 900)
  final double fontWeight;

  static FontWeight _mapFontWeight(double w) {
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

  @override
  Widget build(BuildContext context) {
    // Use the app’s global font via FlutterFlowTheme
    final baseStyle = FlutterFlowTheme.of(context).bodyText1;

    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(width: border, color: borderColor),
        ),
        child: InkWell(
          onTap: action,
          onLongPress: action,
          borderRadius: BorderRadius.circular(radius),
          splashColor: textColor.withOpacity(0.2),
          highlightColor: textColor.withOpacity(0.1),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left‐aligned text using global font family
                Text(
                  text,
                  style: baseStyle.override(
                    fontSize: fontSize,
                    fontWeight: _mapFontWeight(fontWeight),
                    color: textColor,
                  ),
                ),
                // Conditionally show one of two icons
                condition ? icon2 : icon1,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
