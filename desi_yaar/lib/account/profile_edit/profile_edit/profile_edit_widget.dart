import '/account/profile_edit/general/z_general_menu1/z_general_menu1_widget.dart';
import '/account/profile_edit/general/z_general_menu2/z_general_menu2_widget.dart';
import '/account/profile_edit/general/z_general_menu3/z_general_menu3_widget.dart';
import '/account/profile_edit/general/z_general_menu4/z_general_menu4_widget.dart';
import '/account/profile_edit/interests/activities/activities_widget.dart';
import '/account/profile_edit/interests/films_books/films_books_widget.dart';
import '/account/profile_edit/interests/food_drinks/food_drinks_widget.dart';
import '/account/profile_edit/interests/games/games_widget.dart';
import '/account/profile_edit/interests/music/music_widget.dart';
import '/account/profile_edit/interests/sport/sport_widget.dart';
import '/account/profile_edit/interests/z_interests1/z_interests1_widget.dart';
import '/account/profile_edit/interests/z_interests2/z_interests2_widget.dart';
import '/account/profile_edit/interests/z_interests3/z_interests3_widget.dart';
import '/account/profile_edit/interests/z_interests4/z_interests4_widget.dart';
import '/account/profile_edit/interests/z_interests5/z_interests5_widget.dart';
import '/account/profile_edit/interests/z_interests6/z_interests6_widget.dart';
import '/account/profile_edit/menu_items/z_edit_menu1/z_edit_menu1_widget.dart';
import '/account/profile_edit/menu_items/z_edit_menu2/z_edit_menu2_widget.dart';
import '/account/profile_edit/menu_items/z_edit_menu3/z_edit_menu3_widget.dart';
import '/account/profile_edit/menu_items/z_edit_menu4/z_edit_menu4_widget.dart';
import '/account/profile_edit/menu_items/z_edit_menu6/z_edit_menu6_widget.dart';
import '/account/profile_edit/menu_items/z_edit_menu7/z_edit_menu7_widget.dart';
import '/account/profile_edit/menu_items/z_edit_menu8/z_edit_menu8_widget.dart';
import '/account/profile_edit/menu_items/z_edit_menu9/z_edit_menu9_widget.dart';
import '/account/profile_edit/z_edit_menu5/z_edit_menu5_widget.dart';
import '/account/profile_edit/z_profile_verify/z_profile_verify_widget.dart';
import '/account/z_verify_profile_card/z_verify_profile_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'profile_edit_model.dart';
export 'profile_edit_model.dart';

class ProfileEditWidget extends StatefulWidget {
  const ProfileEditWidget({super.key});

  static String routeName = 'ProfileEdit';
  static String routePath = '/profileEdit';

  @override
  State<ProfileEditWidget> createState() => _ProfileEditWidgetState();
}

class _ProfileEditWidgetState extends State<ProfileEditWidget> {
  late ProfileEditModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileEditModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'ProfileEdit'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          leading: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(6.0, 6.0, 6.0, 6.0),
            child: FlutterFlowIconButton(
              borderColor: FlutterFlowTheme.of(context).transparent,
              borderRadius: 30.0,
              borderWidth: 0.0,
              buttonSize: 40.0,
              fillColor: FlutterFlowTheme.of(context).transparent,
              icon: Icon(
                FFIcons.karrowLeft,
                color: FlutterFlowTheme.of(context).primaryText,
                size: 24.0,
              ),
              onPressed: () async {
                logFirebaseEvent('PROFILE_EDIT_PAGE_arrowLeft_ICN_ON_TAP');
                logFirebaseEvent('IconButton_action_block');
                await action_blocks.wait(context);
                logFirebaseEvent('IconButton_navigate_back');
                context.safePop();
              },
            ),
          ),
          title: Text(
            FFLocalizations.of(context).getText(
              'r4nki303' /* Profile edit */,
            ),
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  font: GoogleFonts.dmSans(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleMedium.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                ),
          ),
          actions: [
            InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                logFirebaseEvent('PROFILE_EDIT_PAGE_Column_ylj6uxxx_ON_TAP');
                logFirebaseEvent('Column_navigate_to');

                context.pushNamed(ProfilePreviewWidget.routeName);
              },
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                    child: Text(
                      FFLocalizations.of(context).getText(
                        '7jp2zfbk' /* Preview */,
                      ),
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primary,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              width: 100.0,
              height: 100.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
            ),
          ),
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      if (FFAppState().ProfileView == false)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              15.0, 0.0, 15.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 15.0, 0.0, 0.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 11.0, 0.0),
                                        child: Container(
                                          width: 236.0,
                                          height: 272.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: Image.asset(
                                                'assets/images/yh5u57yj5tyhh4.png',
                                              ).image,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(15.0),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width: 115.0,
                                          height: 130.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: Image.asset(
                                                'assets/images/5qw3he5hteh.png',
                                              ).image,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(15.0),
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(1.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 8.0, 0.0),
                                              child: Container(
                                                width: 25.0,
                                                height: 25.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .info,
                                                  shape: BoxShape.circle,
                                                ),
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: Icon(
                                                  FFIcons.kcloseMD,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  size: 20.0,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: 115.0,
                                          height: 130.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: Image.asset(
                                                'assets/images/q32424242tgrej57j5j.png',
                                              ).image,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(15.0),
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(1.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 8.0, 8.0, 0.0),
                                              child: Container(
                                                width: 25.0,
                                                height: 25.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .info,
                                                  shape: BoxShape.circle,
                                                ),
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: Icon(
                                                  FFIcons.kcloseMD,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  size: 20.0,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(height: 11.0)),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 11.0, 0.0, 0.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        width: 115.0,
                                        height: 135.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          image: DecorationImage(
                                            fit: BoxFit.cover,
                                            image: Image.asset(
                                              'assets/images/53haqt3e4yj1r45j.png',
                                            ).image,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(15.0),
                                        ),
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional(1.0, -1.0),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 8.0, 8.0, 0.0),
                                            child: Container(
                                              width: 25.0,
                                              height: 25.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                shape: BoxShape.circle,
                                              ),
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Icon(
                                                FFIcons.kcloseMD,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                size: 20.0,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        width: 115.0,
                                        height: 135.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(15.0),
                                        ),
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Icon(
                                            FFIcons.kplus,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 30.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        width: 115.0,
                                        height: 135.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(15.0),
                                        ),
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Icon(
                                            FFIcons.kplus,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 30.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 11.0)),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 15.0, 0.0, 0.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 120.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 120.0,
                                    backgroundColor: Color(0x261F92ED),
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 15.0,
                                    radiusTopRight: 15.0,
                                    radiusBottomLeft: 15.0,
                                    radiusBottomRight: 15.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'PROFILE_EDIT_Container_yv432xds_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_bottom_sheet');
                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        enableDrag: false,
                                        context: context,
                                        builder: (context) {
                                          return GestureDetector(
                                            onTap: () {
                                              FocusScope.of(context).unfocus();
                                              FocusManager.instance.primaryFocus
                                                  ?.unfocus();
                                            },
                                            child: Padding(
                                              padding: MediaQuery.viewInsetsOf(
                                                  context),
                                              child: ZProfileVerifyWidget(),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    builder: () => ZVerifyProfileCardWidget(),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 25.0, 0.0, 0.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        'mxqrmbm9' /* Basic information */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .override(
                                            font: GoogleFonts.dmSans(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 12.0, 0.0, 0.0),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(15.0),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 15.0,
                                                    radiusTopRight: 15.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_dmsi10ge_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEdit1Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZEditMenu1Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_txdqttqr_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEdit2Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZEditMenu2Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 15.0,
                                                    radiusBottomRight: 15.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_tfk3jnc9_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEdit3Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZEditMenu3Widget(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 25.0, 0.0, 0.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        'sza3q2fq' /* Primary information */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .override(
                                            font: GoogleFonts.dmSans(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 12.0, 0.0, 0.0),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(15.0),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 15.0,
                                                    radiusTopRight: 15.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_ou72lfrg_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEdit4Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZEditMenu4Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_f167frn4_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEdit5Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZEditMenu5Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_up2ewhgd_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEdit6Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZEditMenu6Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_3d0o5u7w_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEdit7Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZEditMenu9Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_hyvuyk3n_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEdit8Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZEditMenu7Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 15.0,
                                                    radiusBottomRight: 15.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_es4yxauv_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEdit9Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZEditMenu8Widget(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 25.0, 0.0, 0.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        'bhr8xy68' /* Interests */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .override(
                                            font: GoogleFonts.dmSans(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 12.0, 0.0, 0.0),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(15.0),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 15.0,
                                                    radiusTopRight: 15.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_qz7s70zn_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_bottom_sheet');
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        enableDrag: false,
                                                        context: context,
                                                        builder: (context) {
                                                          return GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      context)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  ActivitiesWidget(),
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() {}));
                                                    },
                                                    builder: () =>
                                                        ZInterests1Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_nv9qebqc_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_bottom_sheet');
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        enableDrag: false,
                                                        context: context,
                                                        builder: (context) {
                                                          return GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      context)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  FoodDrinksWidget(),
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() {}));
                                                    },
                                                    builder: () =>
                                                        ZInterests2Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_3vq7lvdq_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_bottom_sheet');
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        enableDrag: false,
                                                        context: context,
                                                        builder: (context) {
                                                          return GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      context)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  SportWidget(),
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() {}));
                                                    },
                                                    builder: () =>
                                                        ZInterests3Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_aluqsdvr_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_bottom_sheet');
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        enableDrag: false,
                                                        context: context,
                                                        builder: (context) {
                                                          return GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      context)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  GamesWidget(),
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() {}));
                                                    },
                                                    builder: () =>
                                                        ZInterests4Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_410dnh5x_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_bottom_sheet');
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        enableDrag: false,
                                                        context: context,
                                                        builder: (context) {
                                                          return GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      context)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  MusicWidget(),
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() {}));
                                                    },
                                                    builder: () =>
                                                        ZInterests5Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 15.0,
                                                    radiusBottomRight: 15.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_71gg80u2_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_bottom_sheet');
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        enableDrag: false,
                                                        context: context,
                                                        builder: (context) {
                                                          return GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      context)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  FilmsBooksWidget(),
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() {}));
                                                    },
                                                    builder: () =>
                                                        ZInterests6Widget(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 25.0, 0.0, 0.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        'mu0jpdxm' /* General information */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .override(
                                            font: GoogleFonts.dmSans(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 12.0, 0.0, 0.0),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(15.0),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 15.0,
                                                    radiusTopRight: 15.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_4gxt7drx_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEditGeneral1Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZGeneralMenu1Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_tp4i35nz_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEditGeneral2Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZGeneralMenu2Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 0.0,
                                                    radiusBottomRight: 0.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_nt32v837_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEditGeneral3Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZGeneralMenu3Widget(),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  height: 1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .border,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  height: 70.0,
                                                  child: custom_widgets
                                                      .RippleBuilderWidget(
                                                    width: double.infinity,
                                                    height: 70.0,
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleHover,
                                                    rippleColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .rippleColor,
                                                    radiusTopLeft: 0.0,
                                                    radiusTopRight: 0.0,
                                                    radiusBottomLeft: 15.0,
                                                    radiusBottomRight: 15.0,
                                                    action: () async {
                                                      logFirebaseEvent(
                                                          'PROFILE_EDIT_Container_0lpge404_CALLBACK');
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_action_block');
                                                      await action_blocks
                                                          .wait(context);
                                                      logFirebaseEvent(
                                                          'RippleBuilderWidget_navigate_to');

                                                      context.pushNamed(
                                                          ProfileEditGeneral4Widget
                                                              .routeName);
                                                    },
                                                    builder: () =>
                                                        ZGeneralMenu4Widget(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ].addToEnd(SizedBox(height: 20.0)),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
