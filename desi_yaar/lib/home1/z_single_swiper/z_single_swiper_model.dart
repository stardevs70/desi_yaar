import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_swipeable_stack.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home1/z_swiper/z_swiper_widget.dart';
import 'dart:math';
import 'dart:ui';
import '/index.dart';
import 'z_single_swiper_widget.dart' show ZSingleSwiperWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ZSingleSwiperModel extends FlutterFlowModel<ZSingleSwiperWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for SwipeableStack widget.
  late CardSwiperController swipeableStackController;
  // Models for zSwiper dynamic component.
  late FlutterFlowDynamicModels<ZSwiperModel> zSwiperModels;

  @override
  void initState(BuildContext context) {
    swipeableStackController = CardSwiperController();
    zSwiperModels = FlutterFlowDynamicModels(() => ZSwiperModel());
  }

  @override
  void dispose() {
    zSwiperModels.dispose();
  }
}
