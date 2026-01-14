import '/account/premium_banners/premium_banner/premium_banner_widget.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home1/z_navbar1/z_navbar1_widget.dart';
import '/soulmates/z_soulmates_card/z_soulmates_card_widget.dart';
import 'dart:ui';
import 'soulmates1_widget.dart' show Soulmates1Widget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Soulmates1Model extends FlutterFlowModel<Soulmates1Widget> {
  ///  State fields for stateful widgets in this page.

  // Models for zSoulmatesCard dynamic component.
  late FlutterFlowDynamicModels<ZSoulmatesCardModel> zSoulmatesCardModels;
  // Model for zNavbar1 component.
  late ZNavbar1Model zNavbar1Model;

  @override
  void initState(BuildContext context) {
    zSoulmatesCardModels =
        FlutterFlowDynamicModels(() => ZSoulmatesCardModel());
    zNavbar1Model = createModel(context, () => ZNavbar1Model());
  }

  @override
  void dispose() {
    zSoulmatesCardModels.dispose();
    zNavbar1Model.dispose();
  }
}
