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
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chats1_model.dart';
export 'chats1_model.dart';

class Chats1Widget extends StatefulWidget {
  const Chats1Widget({super.key});

  static String routeName = 'Chats1';
  static String routePath = '/chats1';

  @override
  State<Chats1Widget> createState() => _Chats1WidgetState();
}

class _Chats1WidgetState extends State<Chats1Widget>
    with TickerProviderStateMixin {
  late Chats1Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Chats1Model());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Chats1'});
    animationsMap.addAll({
      'columnOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 200.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'columnOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 200.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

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
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                FFLocalizations.of(context).getText(
                  'rv3qwugk' /* Chats */,
                ),
                style: FlutterFlowTheme.of(context).titleLarge.override(
                      font: GoogleFonts.dmSans(
                        fontWeight:
                            FlutterFlowTheme.of(context).titleLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).titleLarge.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleLarge.fontStyle,
                    ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(6.0, 6.0, 6.0, 6.0),
              child: FlutterFlowIconButton(
                borderColor: FlutterFlowTheme.of(context).transparent,
                borderRadius: 30.0,
                borderWidth: 0.0,
                buttonSize: 40.0,
                fillColor: FlutterFlowTheme.of(context).transparent,
                icon: Icon(
                  FFIcons.kdotsVertical,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 24.0,
                ),
                onPressed: () async {
                  logFirebaseEvent('CHATS1_PAGE_dotsVertical_ICN_ON_TAP');
                  logFirebaseEvent('IconButton_bottom_sheet');
                  await showModalBottomSheet(
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    barrierColor: FlutterFlowTheme.of(context).barierColor,
                    context: context,
                    builder: (context) {
                      return GestureDetector(
                        onTap: () {
                          FocusScope.of(context).unfocus();
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        child: Padding(
                          padding: MediaQuery.viewInsetsOf(context),
                          child: ZActivityOptionsWidget(),
                        ),
                      );
                    },
                  ).then((value) => safeSetState(() {}));
                },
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
          centerTitle: false,
          elevation: 0.0,
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 10.0, 15.0, 10.0),
                    child: Container(
                      width: double.infinity,
                      height: 42.0,
                      child: custom_widgets.SegmentedControlWidget(
                        width: double.infinity,
                        height: 42.0,
                        text1: 'Messages',
                        text2: 'Requests',
                        icon1: Icon(
                          Icons.ten_k,
                          size: 0.0,
                        ),
                        icon2: Icon(
                          Icons.onetwothree,
                          size: 0.0,
                        ),
                        background: FlutterFlowTheme.of(context)
                            .segmentControlBackground,
                        selectedBackground:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: 12.0,
                        borderradiusButton: 9.0,
                        inactiveTextColor:
                            FlutterFlowTheme.of(context).secondaryText,
                        activeTextColor:
                            FlutterFlowTheme.of(context).primaryText,
                        inactiveIconColor:
                            FlutterFlowTheme.of(context).transparent,
                        activeIconColor:
                            FlutterFlowTheme.of(context).transparent,
                        segmentPadding: 3.0,
                        textIconDistance: 0.0,
                        fontSize: 15.0,
                        fontWeight: 600.0,
                        action1: () async {
                          logFirebaseEvent(
                              'CHATS1_PAGE_Container_kotmapmh_CALLBACK');
                          logFirebaseEvent(
                              'SegmentedControlWidget_update_app_state');
                          FFAppState().ChatsTAB = false;
                          safeSetState(() {});
                        },
                        action2: () async {
                          logFirebaseEvent(
                              'CHATS1_PAGE_Container_kotmapmh_CALLBACK');
                          logFirebaseEvent(
                              'SegmentedControlWidget_update_app_state');
                          FFAppState().ChatsTAB = true;
                          safeSetState(() {});
                        },
                      ),
                    ),
                  ),
                  if (FFAppState().ChatsTAB == false)
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Builder(
                              builder: (context) {
                                final chats = FFAppState()
                                    .MatchesList
                                    .toList()
                                    .take(9)
                                    .toList();

                                return ListView.builder(
                                  padding: EdgeInsets.zero,
                                  primary: false,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount: chats.length,
                                  itemBuilder: (context, chatsIndex) {
                                    final chatsItem = chats[chatsIndex];
                                    return Container(
                                      width: double.infinity,
                                      height: 84.0,
                                      child: custom_widgets.RippleBuilderWidget(
                                        width: double.infinity,
                                        height: 84.0,
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .rippleHover,
                                        rippleColor:
                                            FlutterFlowTheme.of(context)
                                                .rippleColor,
                                        radiusTopLeft: 0.0,
                                        radiusTopRight: 0.0,
                                        radiusBottomLeft: 0.0,
                                        radiusBottomRight: 0.0,
                                        action: () async {
                                          logFirebaseEvent(
                                              'CHATS1_PAGE_Container_q25wqd73_CALLBACK');
                                          logFirebaseEvent(
                                              'RippleBuilderWidget_action_block');
                                          await action_blocks.wait(context);
                                          logFirebaseEvent(
                                              'RippleBuilderWidget_navigate_to');

                                          context.pushNamed(
                                            SingleChatWidget.routeName,
                                            queryParameters: {
                                              'data': serializeParam(
                                                chatsItem,
                                                ParamType.DataStruct,
                                              ),
                                            }.withoutNulls,
                                          );
                                        },
                                        builder: () => ChatsCardWidget(
                                          data: chatsItem,
                                          index: chatsIndex,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ]
                              .addToStart(SizedBox(height: 10.0))
                              .addToEnd(SizedBox(height: 15.0)),
                        ),
                      ).animateOnPageLoad(
                          animationsMap['columnOnPageLoadAnimation1']!),
                    ),
                  if (FFAppState().ChatsTAB == true)
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(0.0),
                                  child: Image.asset(
                                    'assets/images/Copilot_20251127_133435_(1).png',
                                    width: 170.0,
                                    height: 170.0,
                                    fit: BoxFit.contain,
                                    alignment: Alignment(0.0, 0.0),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 25.0, 0.0, 0.0),
                                  child: Text(
                                    FFLocalizations.of(context).getText(
                                      '9y5sj8f8' /* No Sent Likes Yet! */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .override(
                                          font: GoogleFonts.dmSans(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleLarge
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleLarge
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 15.0, 20.0, 0.0),
                                  child: Text(
                                    FFLocalizations.of(context).getText(
                                      'sahyl5po' /* Be active in discovering and l... */,
                                    ),
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .override(
                                          font: GoogleFonts.dmSans(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      25.0, 30.0, 25.0, 0.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      logFirebaseEvent(
                                          'CHATS1_DISCOVER_NEW_PEOPLE_BTN_ON_TAP');
                                      logFirebaseEvent('Button_navigate_to');

                                      context.goNamed(
                                        Home1Widget.routeName,
                                        extra: <String, dynamic>{
                                          kTransitionInfoKey: TransitionInfo(
                                            hasTransition: true,
                                            transitionType:
                                                PageTransitionType.fade,
                                            duration: Duration(milliseconds: 0),
                                          ),
                                        },
                                      );
                                    },
                                    text: FFLocalizations.of(context).getText(
                                      'wwkp1308' /* Discover new people */,
                                    ),
                                    icon: Icon(
                                      FFIcons.kheartRoundedw1,
                                      size: 18.0,
                                    ),
                                    options: FFButtonOptions(
                                      width: double.infinity,
                                      height: 50.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 0.0, 24.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 5.0, 0.0),
                                      iconColor: Colors.white,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .override(
                                            font: GoogleFonts.dmSans(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .info,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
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
                              ]
                                  .addToStart(SizedBox(height: 50.0))
                                  .addToEnd(SizedBox(height: 50.0)),
                            ).animateOnPageLoad(
                                animationsMap['columnOnPageLoadAnimation2']!),
                          ]
                              .addToStart(SizedBox(height: 10.0))
                              .addToEnd(SizedBox(height: 15.0)),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            wrapWithModel(
              model: _model.zNavbar1Model,
              updateCallback: () => safeSetState(() {}),
              child: ZNavbar1Widget(
                page: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
