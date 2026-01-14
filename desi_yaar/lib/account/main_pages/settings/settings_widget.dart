import '/account/menu_items/z_settings_menu1/z_settings_menu1_widget.dart';
import '/account/menu_items/z_settings_menu2/z_settings_menu2_widget.dart';
import '/account/menu_items/z_settings_menu3/z_settings_menu3_widget.dart';
import '/account/menu_items/z_settings_menu4/z_settings_menu4_widget.dart';
import '/account/menu_items/z_settings_menu5/z_settings_menu5_widget.dart';
import '/account/menu_items/z_settings_menu6/z_settings_menu6_widget.dart';
import '/account/menu_items/z_settings_menu7/z_settings_menu7_widget.dart';
import '/account/menu_items/z_settings_menu8/z_settings_menu8_widget.dart';
import '/account/menu_items/z_settings_menu_app/z_settings_menu_app_widget.dart';
import '/account/menu_items/z_settings_menu_app1/z_settings_menu_app1_widget.dart';
import '/account/menu_items/z_settings_menu_app2/z_settings_menu_app2_widget.dart';
import '/account/menu_items/z_settings_menu_info/z_settings_menu_info_widget.dart';
import '/account/menu_items/z_settings_menu_info1/z_settings_menu_info1_widget.dart';
import '/account/menu_items/z_settings_menu_info2/z_settings_menu_info2_widget.dart';
import '/account/menu_items/z_settings_menu_info3/z_settings_menu_info3_widget.dart';
import '/account/menu_items/z_settings_menu_safety/z_settings_menu_safety_widget.dart';
import '/account/menu_items/z_settings_menu_safety2/z_settings_menu_safety2_widget.dart';
import '/account/menu_items/z_settings_menu_visibility/z_settings_menu_visibility_widget.dart';
import '/account/menu_items/z_settings_menu_visibility1/z_settings_menu_visibility1_widget.dart';
import '/account/menu_items/z_settings_menu_visibility2/z_settings_menu_visibility2_widget.dart';
import '/account/menu_items/z_settings_menu_visibility3/z_settings_menu_visibility3_widget.dart';
import '/account/premium_banners/premium_banner/premium_banner_widget.dart';
import '/account/premium_banners/v_i_p_banner/v_i_p_banner_widget.dart';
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
import 'settings_model.dart';
export 'settings_model.dart';

class SettingsWidget extends StatefulWidget {
  const SettingsWidget({super.key});

  static String routeName = 'Settings';
  static String routePath = '/settings';

  @override
  State<SettingsWidget> createState() => _SettingsWidgetState();
}

class _SettingsWidgetState extends State<SettingsWidget> {
  late SettingsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Settings'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                size: 25.0,
              ),
              onPressed: () async {
                logFirebaseEvent('SETTINGS_PAGE_arrowLeft_ICN_ON_TAP');
                logFirebaseEvent('IconButton_action_block');
                await action_blocks.wait(context);
                logFirebaseEvent('IconButton_navigate_back');
                context.safePop();
              },
            ),
          ),
          title: Text(
            FFLocalizations.of(context).getText(
              'c4ps3czk' /* Settings */,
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
          actions: [],
          flexibleSpace: FlexibleSpaceBar(
            background: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    height: 100.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                  ),
                ),
              ],
            ),
          ),
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        'xgltyopv' /* Subscriptions */,
                      ),
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(15.0),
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 15.0,
                                    radiusTopRight: 15.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_a0571mvn_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_update_app_state');
                                      FFAppState().SelectedSegment = 1;
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_bottom_sheet');
                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        barrierColor:
                                            FlutterFlowTheme.of(context)
                                                .barierColor,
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
                                              child: PremiumBannerWidget(
                                                fromGold: false,
                                              ),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    builder: () => ZSettingsMenu1Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_mim7wnq6_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_update_app_state');
                                      FFAppState().SelectedSegment = 2;
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_bottom_sheet');
                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        barrierColor:
                                            FlutterFlowTheme.of(context)
                                                .barierColor,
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
                                              child: PremiumBannerWidget(
                                                fromGold: true,
                                              ),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    builder: () => ZSettingsMenu2Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 15.0,
                                    radiusBottomRight: 15.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_t91q66h6_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_bottom_sheet');
                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        barrierColor:
                                            FlutterFlowTheme.of(context)
                                                .barierColor,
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
                                              child: VIPBannerWidget(),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    builder: () => ZSettingsMenu3Widget(),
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
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 5.0, 15.0, 15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        '2eupuiu0' /* Dating preferences */,
                      ),
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(15.0),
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 15.0,
                                    radiusTopRight: 15.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_a7p8uzf7_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context.pushNamed(
                                          GenderSelectWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenu4Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 15.0,
                                    radiusBottomRight: 15.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_aaf0bif3_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context
                                          .pushNamed(AgeSelectWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenu5Widget(),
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
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 5.0, 15.0, 15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        'woa8wmm3' /* Advanced filters */,
                      ),
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(15.0),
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 15.0,
                                    radiusTopRight: 15.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_vqd3qo77_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context
                                          .pushNamed(ImHereForWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenu6Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_efzer5ew_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context
                                          .pushNamed(DrinkingWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenu7Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 15.0,
                                    radiusBottomRight: 15.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_1k79bbg9_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context
                                          .pushNamed(SmokingWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenu8Widget(),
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
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 5.0, 15.0, 15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        'f1x3k350' /* App settings */,
                      ),
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(15.0),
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 15.0,
                                    radiusTopRight: 15.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_ac6usncb_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context
                                          .pushNamed(LanguageWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenuAppWidget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_hudzy5na_CALLBACK');
                                      if (Theme.of(context).brightness ==
                                          Brightness.dark) {
                                        logFirebaseEvent(
                                            'RippleBuilderWidget_set_dark_mode_settin');
                                        setDarkModeSetting(
                                            context, ThemeMode.light);
                                      } else {
                                        logFirebaseEvent(
                                            'RippleBuilderWidget_set_dark_mode_settin');
                                        setDarkModeSetting(
                                            context, ThemeMode.dark);
                                      }
                                    },
                                    builder: () => ZSettingsMenuApp2Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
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
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 70.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 15.0,
                                    radiusBottomRight: 15.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_egslf782_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context.pushNamed(
                                          NotificationSettingsWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenuApp1Widget(),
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
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 5.0, 15.0, 15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        'zpazfuhr' /* Safety */,
                      ),
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 15.0,
                                    radiusTopRight: 15.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_qrioqk2k_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context.pushNamed(
                                          SafetyCenterWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenuSafetyWidget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 15.0,
                                    radiusBottomRight: 15.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_898aq6rj_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context.pushNamed(
                                          BlockedProfilesWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenuSafety2Widget(),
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
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 5.0, 15.0, 15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        'eh583i4u' /* Visibility */,
                      ),
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 15.0,
                                    radiusTopRight: 15.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {},
                                    builder: () =>
                                        ZSettingsMenuVisibilityWidget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {},
                                    builder: () =>
                                        ZSettingsMenuVisibility1Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {},
                                    builder: () =>
                                        ZSettingsMenuVisibility2Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 15.0,
                                    radiusBottomRight: 15.0,
                                    action: () async {},
                                    builder: () =>
                                        ZSettingsMenuVisibility3Widget(),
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
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 5.0, 15.0, 15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        'bmbwded3' /* Information and Support */,
                      ),
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 15.0,
                                    radiusTopRight: 15.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_apokmkhm_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context.pushNamed(FaqWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenuInfoWidget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_8yerdbgg_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context
                                          .pushNamed(ContactUsWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenuInfo1Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 0.0,
                                    radiusBottomRight: 0.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_8jkltpp1_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context.pushNamed(
                                          TermsOfServiceWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenuInfo2Widget(),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).border,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 55.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 55.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor: FlutterFlowTheme.of(context)
                                        .rippleColor,
                                    radiusTopLeft: 0.0,
                                    radiusTopRight: 0.0,
                                    radiusBottomLeft: 15.0,
                                    radiusBottomRight: 15.0,
                                    action: () async {
                                      logFirebaseEvent(
                                          'SETTINGS_Container_6c8803w9_CALLBACK');
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_action_block');
                                      await action_blocks.wait(context);
                                      logFirebaseEvent(
                                          'RippleBuilderWidget_navigate_to');

                                      context.pushNamed(
                                          PrivacyPolicyWidget.routeName);
                                    },
                                    builder: () => ZSettingsMenuInfo3Widget(),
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
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 10.0, 15.0, 20.0),
                child: FFButtonWidget(
                  onPressed: () async {
                    logFirebaseEvent('SETTINGS_PAGE_LOG_OUT_BTN_ON_TAP');
                    logFirebaseEvent('Button_navigate_to');

                    context.goNamed(
                      AccountsWidget.routeName,
                      extra: <String, dynamic>{
                        kTransitionInfoKey: TransitionInfo(
                          hasTransition: true,
                          transitionType: PageTransitionType.fade,
                          duration: Duration(milliseconds: 0),
                        ),
                      },
                    );
                  },
                  text: FFLocalizations.of(context).getText(
                    'heupa3pg' /* Log out */,
                  ),
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 50.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0x10000000),
                    textStyle: FlutterFlowTheme.of(context).labelLarge.override(
                          font: GoogleFonts.dmSans(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 0.0,
                    ),
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  showLoadingIndicator: false,
                ),
              ),
              Text(
                FFLocalizations.of(context).getText(
                  'szu8pmyl' /* Amora App v.1.4.8 */,
                ),
                style: FlutterFlowTheme.of(context).labelLarge.override(
                      font: GoogleFonts.dmSans(
                        fontWeight:
                            FlutterFlowTheme.of(context).labelLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelLarge.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).secondaryText,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).labelLarge.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelLarge.fontStyle,
                    ),
              ),
            ].addToEnd(SizedBox(height: 20.0)),
          ),
        ),
      ),
    );
  }
}
