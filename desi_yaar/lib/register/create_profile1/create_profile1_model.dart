import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/register/components/confirm_age/confirm_age_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'create_profile1_widget.dart' show CreateProfile1Widget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class CreateProfile1Model extends FlutterFlowModel<CreateProfile1Widget> {
  ///  Local state fields for this page.

  int gender = 0;

  int goal = 0;

  List<int> discover = [];
  void addToDiscover(int item) => discover.add(item);
  void removeFromDiscover(int item) => discover.remove(item);
  void removeAtIndexFromDiscover(int index) => discover.removeAt(index);
  void insertAtIndexInDiscover(int index, int item) =>
      discover.insert(index, item);
  void updateDiscoverAtIndex(int index, Function(int) updateFn) =>
      discover[index] = updateFn(discover[index]);

  String? img1;

  String? img2;

  String? img3;

  String? img4;

  String? img5;

  String? img6;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
