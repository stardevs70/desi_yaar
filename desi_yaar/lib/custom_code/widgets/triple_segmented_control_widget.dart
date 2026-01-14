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

class TripleSegmentedControlWidget extends StatefulWidget {
  const TripleSegmentedControlWidget({
    Key? key,
    this.width,
    this.height,
    required this.text1,
    required this.icon1,
    required this.action1,
    required this.text2,
    required this.icon2,
    required this.action2,
    required this.text3,
    required this.icon3,
    required this.action3,
    required this.background,
    required this.selectedBackground,
    required this.containerBorderRadius,
    required this.buttonBorderRadius,
    required this.inactiveTextColor,
    required this.activeTextColor,
    required this.inactiveIconColor,
    required this.activeIconColor,
    required this.segmentPadding,
    required this.textIconSpacing,
    required this.fontSize,
    required this.fontWeight,
  }) : super(key: key);

  final double? width;
  final double? height;

  final String text1;
  final Widget icon1;
  final VoidCallback action1;

  final String text2;
  final Widget icon2;
  final VoidCallback action2;

  final String text3;
  final Widget icon3;
  final VoidCallback action3;

  final Color background;
  final Color selectedBackground;

  // Border radii
  final double containerBorderRadius;
  final double buttonBorderRadius;

  final Color inactiveTextColor;
  final Color activeTextColor;
  final Color inactiveIconColor;
  final Color activeIconColor;

  // Padding around the entire segment control
  final double segmentPadding;
  // Space between icon and text
  final double textIconSpacing;

  final double fontSize;
  final double fontWeight;

  @override
  _TripleSegmentedControlWidgetState createState() =>
      _TripleSegmentedControlWidgetState();
}

class _TripleSegmentedControlWidgetState
    extends State<TripleSegmentedControlWidget> {
  late int _selected;

  @override
  void initState() {
    super.initState();
    final saved = FFAppState().TripleSegment;
    _selected = (saved >= 1 && saved <= 3) ? saved : 1;
  }

  FontWeight _mapWeight(double w) {
    switch (w.round()) {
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

  void _update(int idx) {
    if (_selected == idx) return;
    setState(() => _selected = idx);
    FFAppState().update(() {
      FFAppState().TripleSegment = idx;
    });
    if (idx == 1) {
      widget.action1();
    } else if (idx == 2) {
      widget.action2();
    } else {
      widget.action3();
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalHeight = widget.height ?? 48.0;
    return SizedBox(
      width: widget.width,
      height: totalHeight,
      child: Container(
        padding: EdgeInsets.all(widget.segmentPadding),
        decoration: BoxDecoration(
          color: widget.background,
          borderRadius: BorderRadius.circular(widget.containerBorderRadius),
        ),
        child: LayoutBuilder(
          builder: (ctx, constraints) {
            final segmentWidth = constraints.maxWidth / 3;
            final segmentHeight = constraints.maxHeight;
            return GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTapDown: (details) {
                final localDx = (ctx.findRenderObject() as RenderBox)
                        .globalToLocal(details.globalPosition)
                        .dx -
                    widget.segmentPadding;
                final idx = (localDx ~/ segmentWidth).clamp(0, 2) + 1;
                _update(idx);
              },
              onHorizontalDragUpdate: (details) {
                final idx =
                    (details.localPosition.dx ~/ segmentWidth).clamp(0, 2) + 1;
                _update(idx);
              },
              child: Stack(
                children: [
                  // Active background
                  AnimatedPositioned(
                    left: (_selected - 1) * segmentWidth,
                    width: segmentWidth,
                    height: segmentHeight,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    child: Container(
                      decoration: BoxDecoration(
                        color: widget.selectedBackground,
                        borderRadius:
                            BorderRadius.circular(widget.buttonBorderRadius),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Segments row
                  Row(
                    children: [
                      _buildSegment(1, segmentWidth, segmentHeight),
                      _buildSegment(2, segmentWidth, segmentHeight),
                      _buildSegment(3, segmentWidth, segmentHeight),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSegment(int idx, double w, double h) {
    final isActive = _selected == idx;
    final icon = idx == 1
        ? widget.icon1
        : idx == 2
            ? widget.icon2
            : widget.icon3;
    final text = idx == 1
        ? widget.text1
        : idx == 2
            ? widget.text2
            : widget.text3;

    // используем глобальный стиль из темы
    final baseStyle = FlutterFlowTheme.of(context).bodyText1;

    return SizedBox(
      width: w,
      height: h,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconTheme(
              data: IconThemeData(
                color: isActive
                    ? widget.activeIconColor
                    : widget.inactiveIconColor,
                size: widget.fontSize,
              ),
              child: icon,
            ),
            SizedBox(width: widget.textIconSpacing),
            Text(
              text,
              style: baseStyle.copyWith(
                color: isActive
                    ? widget.activeTextColor
                    : widget.inactiveTextColor,
                fontSize: widget.fontSize,
                fontWeight: _mapWeight(widget.fontWeight),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
