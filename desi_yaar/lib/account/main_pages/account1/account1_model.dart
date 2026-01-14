import '/account/main_pages/account_card1/account_card1_widget.dart';
import '/account/main_pages/account_card2/account_card2_widget.dart';
import '/account/main_pages/account_card3/account_card3_widget.dart';
import '/account/main_pages/z_complete_profile/z_complete_profile_widget.dart';
import '/account/main_pages/z_limited_offer_card/z_limited_offer_card_widget.dart';
import '/account/main_pages/z_share_your_mood/z_share_your_mood_widget.dart';
import '/account/menu_items/z_account_card2/z_account_card2_widget.dart';
import '/account/menu_items/z_account_card3/z_account_card3_widget.dart';
import '/account/premium_banners/boost_popularity/boost_popularity_widget.dart';
import '/account/premium_banners/premium_banner/premium_banner_widget.dart';
import '/account/premium_banners/v_i_p_banner/v_i_p_banner_widget.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home1/z_navbar1/z_navbar1_widget.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'account1_widget.dart' show Account1Widget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Account1Model extends FlutterFlowModel<Account1Widget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in Container widget.
  UserRecord? img;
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
