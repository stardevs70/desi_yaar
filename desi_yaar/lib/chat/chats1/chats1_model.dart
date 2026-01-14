import '/activity/z_activity_options/z_activity_options_widget.dart';
import '/backend/schema/structs/index.dart';
import '/chat/chats_card/chats_card_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home1/z_navbar1/z_navbar1_widget.dart';
import 'dart:math';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'chats1_widget.dart' show Chats1Widget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Chats1Model extends FlutterFlowModel<Chats1Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for zNavbar1 component.
  late ZNavbar1Model zNavbar1Model;

  @override
  void initState(BuildContext context) {
    zNavbar1Model = createModel(context, () => ZNavbar1Model());
  }

  @override
  void dispose() {
    zNavbar1Model.dispose();
  }
}
