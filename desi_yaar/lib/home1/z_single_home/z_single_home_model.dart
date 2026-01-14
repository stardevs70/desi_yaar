import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home1/z_single_swiper/z_single_swiper_widget.dart';
import 'dart:ui';
import 'z_single_home_widget.dart' show ZSingleHomeWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ZSingleHomeModel extends FlutterFlowModel<ZSingleHomeWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for zSingleSwiper component.
  late ZSingleSwiperModel zSingleSwiperModel;

  @override
  void initState(BuildContext context) {
    zSingleSwiperModel = createModel(context, () => ZSingleSwiperModel());
  }

  @override
  void dispose() {
    zSingleSwiperModel.dispose();
  }
}
