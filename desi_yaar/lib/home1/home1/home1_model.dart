import '/account/premium_banners/premium_banner/premium_banner_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home1/home_category/home_category_widget.dart';
import '/home1/z_filters/z_filters_widget.dart';
import '/home1/z_navbar1/z_navbar1_widget.dart';
import '/home1/z_single_home/z_single_home_widget.dart';
import '/home1/z_single_swiper/z_single_swiper_widget.dart';
import '/walkthrough/z_home_tour/z_home_tour_widget.dart';
import '/walkthrough/z_home_tour1/z_home_tour1_widget.dart';
import '/walkthroughs/home.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'home1_widget.dart' show Home1Widget;
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart'
    show TutorialCoachMark;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Home1Model extends FlutterFlowModel<Home1Widget> {
  ///  State fields for stateful widgets in this page.

  TutorialCoachMark? homeController;
  // Model for zSingleSwiper component.
  late ZSingleSwiperModel zSingleSwiperModel;
  // Model for zNavbar1 component.
  late ZNavbar1Model zNavbar1Model;

  @override
  void initState(BuildContext context) {
    zSingleSwiperModel = createModel(context, () => ZSingleSwiperModel());
    zNavbar1Model = createModel(context, () => ZNavbar1Model());
  }

  @override
  void dispose() {
    homeController?.finish();
    zSingleSwiperModel.dispose();
    zNavbar1Model.dispose();
  }
}
