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

class ChoiceChipWidget extends StatelessWidget {
  const ChoiceChipWidget({
    Key? key,
    this.width,
    this.height,
    required this.backgroundColor,
    required this.border,
    required this.borderRadius,
    required this.icon,
    required this.text,
    required this.fontSize,
    required this.fontWeight,
    required this.fontColor,
    required this.rippleColor,
    this.action,
  }) : super(key: key);

  /// optional fixed width
  final double? width;

  /// optional fixed height
  final double? height;

  /// chip fill
  final Color backgroundColor;

  /// border thickness
  final double border;

  /// corner radius
  final double borderRadius;

  /// icon on the left
  final Widget icon;

  /// label text
  final String text;

  /// label font size
  final double fontSize;

  /// numeric font weight 100–900
  final double fontWeight;

  /// label color
  final Color fontColor;

  /// ripple/highlight color
  final Color rippleColor;

  /// tap callback
  final VoidCallback? action;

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

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: action,
        borderRadius: BorderRadius.circular(borderRadius),
        splashColor: rippleColor.withOpacity(0.3),
        highlightColor: rippleColor.withOpacity(0.15),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(color: rippleColor, width: border),
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              icon,
              const SizedBox(width: 6),
              Text(
                text,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: _mapWeight(fontWeight),
                  color: fontColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
