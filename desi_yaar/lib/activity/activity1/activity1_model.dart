import '/account/premium_banners/premium_banner/premium_banner_widget.dart';
import '/activity/user_card_likes/user_card_likes_widget.dart';
import '/activity/user_card_main/user_card_main_widget.dart';
import '/activity/z_activity_options/z_activity_options_widget.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home1/z_navbar1/z_navbar1_widget.dart';
import 'dart:math';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'activity1_widget.dart' show Activity1Widget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Activity1Model extends FlutterFlowModel<Activity1Widget> {
  ///  State fields for stateful widgets in this page.

  // Models for UserCardLikes dynamic component.
  late FlutterFlowDynamicModels<UserCardLikesModel> userCardLikesModels;
  // Models for UserCardMain dynamic component.
  late FlutterFlowDynamicModels<UserCardMainModel> userCardMainModels;
  // Model for zNavbar1 component.
  late ZNavbar1Model zNavbar1Model;

  @override
  void initState(BuildContext context) {
    userCardLikesModels = FlutterFlowDynamicModels(() => UserCardLikesModel());
    userCardMainModels = FlutterFlowDynamicModels(() => UserCardMainModel());
    zNavbar1Model = createModel(context, () => ZNavbar1Model());
  }

  @override
  void dispose() {
    userCardLikesModels.dispose();
    userCardMainModels.dispose();
    zNavbar1Model.dispose();
  }
}
