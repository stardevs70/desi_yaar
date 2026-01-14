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
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart'
    show TutorialCoachMark;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'home1_model.dart';
export 'home1_model.dart';

class Home1Widget extends StatefulWidget {
  const Home1Widget({
    super.key,
    bool? fromRegister,
  }) : this.fromRegister = fromRegister ?? false;

  final bool fromRegister;

  static String routeName = 'Home1';
  static String routePath = '/home1';

  @override
  State<Home1Widget> createState() => _Home1WidgetState();
}

class _Home1WidgetState extends State<Home1Widget> {
  late Home1Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Home1Model());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Home1'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('HOME1_PAGE_Home1_ON_INIT_STATE');
      if (widget!.fromRegister) {
        logFirebaseEvent('Home1_alert_dialog');
        await showDialog(
          barrierColor: Color(0xDB000000),
          context: context,
          builder: (dialogContext) {
            return Dialog(
              elevation: 0,
              insetPadding: EdgeInsets.zero,
              backgroundColor: Colors.transparent,
              alignment: AlignmentDirectional(0.0, 0.0)
                  .resolve(Directionality.of(context)),
              child: GestureDetector(
                onTap: () {
                  FocusScope.of(dialogContext).unfocus();
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: ZHomeTourWidget(),
              ),
            );
          },
        );

        logFirebaseEvent('Home1_wait__delay');
        await Future.delayed(
          Duration(
            milliseconds: 300,
          ),
        );
        if (FFAppState().SwipeRightDone) {
          logFirebaseEvent('Home1_alert_dialog');
          await showDialog(
            barrierColor: Color(0xDB000000),
            context: context,
            builder: (dialogContext) {
              return Dialog(
                elevation: 0,
                insetPadding: EdgeInsets.zero,
                backgroundColor: Colors.transparent,
                alignment: AlignmentDirectional(0.0, 0.0)
                    .resolve(Directionality.of(context)),
                child: GestureDetector(
                  onTap: () {
                    FocusScope.of(dialogContext).unfocus();
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  child: ZHomeTour1Widget(),
                ),
              );
            },
          );

          logFirebaseEvent('Home1_wait__delay');
          await Future.delayed(
            Duration(
              milliseconds: 300,
            ),
          );
          if (FFAppState().SwipeLeftDone) {
            logFirebaseEvent('Home1_start_walkthrough');
            safeSetState(
                () => _model.homeController = createPageWalkthrough(context));
            _model.homeController?.show(context: context);
          }
        }
      }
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

    return Builder(
      builder: (context) => GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          appBar: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            automaticallyImplyLeading: false,
            leading: Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 6.0, 0.0, 0.0),
                child: Container(
                  height: 40.0,
                  child: Stack(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    children: [
                      FlutterFlowIconButton(
                        borderColor: FlutterFlowTheme.of(context).transparent,
                        borderRadius: 12.0,
                        borderWidth: 0.0,
                        buttonSize: 40.0,
                        fillColor:
                            FlutterFlowTheme.of(context).checkboxBackground,
                        icon: Icon(
                          FFIcons.krocket02w1,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 20.0,
                        ),
                        onPressed: () async {
                          logFirebaseEvent('HOME1_PAGE_rocket02w1_ICN_ON_TAP');
                          logFirebaseEvent('IconButton_update_app_state');
                          FFAppState().SelectedSegment = 1;
                          safeSetState(() {});
                          logFirebaseEvent('IconButton_action_block');
                          await action_blocks.wait(context);
                          logFirebaseEvent('IconButton_bottom_sheet');
                          await showModalBottomSheet(
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            barrierColor:
                                FlutterFlowTheme.of(context).barierColor,
                            enableDrag: false,
                            context: context,
                            builder: (context) {
                              return GestureDetector(
                                onTap: () {
                                  FocusScope.of(context).unfocus();
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                child: Padding(
                                  padding: MediaQuery.viewInsetsOf(context),
                                  child: PremiumBannerWidget(
                                    fromGold: false,
                                  ),
                                ),
                              );
                            },
                          ).then((value) => safeSetState(() {}));
                        },
                      ),
                      Align(
                        alignment: AlignmentDirectional(1.0, -1.0),
                        child: Container(
                          width: 10.0,
                          height: 10.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).primary,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 0.0,
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                offset: Offset(
                                  0.0,
                                  0.0,
                                ),
                                spreadRadius: 2.0,
                              )
                            ],
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            title: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 6.0, 0.0, 0.0),
              child: Text(
                FFLocalizations.of(context).getText(
                  'nz76ba43' /* DesiYaar */,
                ),
                style: FlutterFlowTheme.of(context).titleLarge.override(
                      font: GoogleFonts.dmSans(
                        fontWeight:
                            FlutterFlowTheme.of(context).titleLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).primary,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).titleLarge.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleLarge.fontStyle,
                    ),
              ),
            ),
            actions: [
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 6.0, 15.0, 0.0),
                  child: FlutterFlowIconButton(
                    borderColor: FlutterFlowTheme.of(context).transparent,
                    borderRadius: 12.0,
                    borderWidth: 0.0,
                    buttonSize: 40.0,
                    fillColor: FlutterFlowTheme.of(context).checkboxBackground,
                    icon: Icon(
                      FFIcons.ksort,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 22.0,
                    ),
                    onPressed: () async {
                      logFirebaseEvent('HOME1_PAGE_sort_ICN_ON_TAP');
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
                              child: ZFiltersWidget(),
                            ),
                          );
                        },
                      ).then((value) => safeSetState(() {}));
                    },
                  ).addWalkthrough(
                    iconButton0nhh7vni,
                    _model.homeController,
                  ),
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
                          EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Container(
                              width: 50.0,
                              height: 90.0,
                              child: custom_widgets.RippleBuilderWidget(
                                width: 50.0,
                                height: 90.0,
                                backgroundColor:
                                    FlutterFlowTheme.of(context).transparent,
                                hoverColor: FlutterFlowTheme.of(context)
                                    .checkboxBackground,
                                rippleColor:
                                    FlutterFlowTheme.of(context).rippleColor,
                                radiusTopLeft: 12.0,
                                radiusTopRight: 12.0,
                                radiusBottomLeft: 12.0,
                                radiusBottomRight: 12.0,
                                action: () async {
                                  logFirebaseEvent(
                                      'HOME1_PAGE_Container_mfgvjkl6_CALLBACK');
                                  logFirebaseEvent(
                                      'RippleBuilderWidget_action_block');
                                  await action_blocks.wait(context);
                                  logFirebaseEvent(
                                      'RippleBuilderWidget_bottom_sheet');
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    barrierColor: FlutterFlowTheme.of(context)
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
                                          padding:
                                              MediaQuery.viewInsetsOf(context),
                                          child: ZSingleHomeWidget(
                                            color: Color(0xFFFF47F0),
                                            title: 'Near you',
                                          ),
                                        ),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));
                                },
                                builder: () => HomeCategoryWidget(
                                  color1: Color(0x2BFF47F0),
                                  color2: Color(0xFFFF47F0),
                                  icon: Icon(
                                    FFIcons.kmarkerPin03w1,
                                    color: Color(0xFFFF47F0),
                                    size: 25.0,
                                  ),
                                  title: 'Near you',
                                ),
                              ),
                            ).addWalkthrough(
                              containerMfgvjkl6,
                              _model.homeController,
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: 50.0,
                              height: 90.0,
                              child: custom_widgets.RippleBuilderWidget(
                                width: 50.0,
                                height: 90.0,
                                backgroundColor:
                                    FlutterFlowTheme.of(context).transparent,
                                hoverColor: FlutterFlowTheme.of(context)
                                    .checkboxBackground,
                                rippleColor:
                                    FlutterFlowTheme.of(context).rippleColor,
                                radiusTopLeft: 12.0,
                                radiusTopRight: 12.0,
                                radiusBottomLeft: 12.0,
                                radiusBottomRight: 12.0,
                                action: () async {
                                  logFirebaseEvent(
                                      'HOME1_PAGE_Container_oihvke1h_CALLBACK');
                                  logFirebaseEvent(
                                      'RippleBuilderWidget_action_block');
                                  await action_blocks.wait(context);
                                  logFirebaseEvent(
                                      'RippleBuilderWidget_bottom_sheet');
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    barrierColor: FlutterFlowTheme.of(context)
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
                                          padding:
                                              MediaQuery.viewInsetsOf(context),
                                          child: ZSingleHomeWidget(
                                            color: Color(0xFF4ACE56),
                                            title: 'Online',
                                          ),
                                        ),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));
                                },
                                builder: () => HomeCategoryWidget(
                                  color1: Color(0x2B4ACE56),
                                  color2: Color(0xFFFF47F0),
                                  icon: Icon(
                                    FFIcons.kwifi,
                                    color: Color(0xFF4ACE56),
                                    size: 25.0,
                                  ),
                                  title: 'Online',
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: 50.0,
                              height: 90.0,
                              child: custom_widgets.RippleBuilderWidget(
                                width: 50.0,
                                height: 90.0,
                                backgroundColor:
                                    FlutterFlowTheme.of(context).transparent,
                                hoverColor: FlutterFlowTheme.of(context)
                                    .checkboxBackground,
                                rippleColor:
                                    FlutterFlowTheme.of(context).rippleColor,
                                radiusTopLeft: 12.0,
                                radiusTopRight: 12.0,
                                radiusBottomLeft: 12.0,
                                radiusBottomRight: 12.0,
                                action: () async {
                                  logFirebaseEvent(
                                      'HOME1_PAGE_Container_6wvu8ufs_CALLBACK');
                                  logFirebaseEvent(
                                      'RippleBuilderWidget_action_block');
                                  await action_blocks.wait(context);
                                  logFirebaseEvent(
                                      'RippleBuilderWidget_bottom_sheet');
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    barrierColor: FlutterFlowTheme.of(context)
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
                                          padding:
                                              MediaQuery.viewInsetsOf(context),
                                          child: ZSingleHomeWidget(
                                            color: FlutterFlowTheme.of(context)
                                                .accent4,
                                            title: 'Verified',
                                          ),
                                        ),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));
                                },
                                builder: () => HomeCategoryWidget(
                                  color1: Color(0x2B1F92ED),
                                  color2: FlutterFlowTheme.of(context).accent4,
                                  icon: Icon(
                                    FFIcons.kcheckVerified0w12,
                                    color: FlutterFlowTheme.of(context).accent4,
                                    size: 25.0,
                                  ),
                                  title: 'Verified',
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: 50.0,
                              height: 90.0,
                              child: custom_widgets.RippleBuilderWidget(
                                width: 50.0,
                                height: 90.0,
                                backgroundColor:
                                    FlutterFlowTheme.of(context).transparent,
                                hoverColor: FlutterFlowTheme.of(context)
                                    .checkboxBackground,
                                rippleColor:
                                    FlutterFlowTheme.of(context).rippleColor,
                                radiusTopLeft: 12.0,
                                radiusTopRight: 12.0,
                                radiusBottomLeft: 12.0,
                                radiusBottomRight: 12.0,
                                action: () async {
                                  logFirebaseEvent(
                                      'HOME1_PAGE_Container_9wcle0w3_CALLBACK');
                                  logFirebaseEvent(
                                      'RippleBuilderWidget_action_block');
                                  await action_blocks.wait(context);
                                  logFirebaseEvent(
                                      'RippleBuilderWidget_bottom_sheet');
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    barrierColor: FlutterFlowTheme.of(context)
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
                                          padding:
                                              MediaQuery.viewInsetsOf(context),
                                          child: ZSingleHomeWidget(
                                            color: FlutterFlowTheme.of(context)
                                                .warning,
                                            title: 'Same goal',
                                          ),
                                        ),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));
                                },
                                builder: () => HomeCategoryWidget(
                                  color1: Color(0x2BFC991F),
                                  color2: FlutterFlowTheme.of(context).warning,
                                  icon: Icon(
                                    FFIcons.ktarget04,
                                    color: FlutterFlowTheme.of(context).warning,
                                    size: 25.0,
                                  ),
                                  title: 'Same goal',
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 5.0)),
                      ),
                    ),
                    Expanded(
                      child: wrapWithModel(
                        model: _model.zSingleSwiperModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ZSingleSwiperWidget(),
                      ),
                    ),
                  ],
                ),
              ),
              wrapWithModel(
                model: _model.zNavbar1Model,
                updateCallback: () => safeSetState(() {}),
                child: ZNavbar1Widget(
                  page: 0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  TutorialCoachMark createPageWalkthrough(BuildContext context) =>
      TutorialCoachMark(
        targets: createWalkthroughTargets(context),
        onFinish: () async {
          safeSetState(() => _model.homeController = null);
        },
        onSkip: () {
          return true;
        },
      );
}
