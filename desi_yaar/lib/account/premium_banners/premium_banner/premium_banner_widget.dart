import '/account/main_pages/z_gold_card2/z_gold_card2_widget.dart';
import '/account/premium_banners/z_carousel_gold/z_carousel_gold_widget.dart';
import '/account/premium_banners/z_carousel_premium/z_carousel_premium_widget.dart';
import '/account/premium_banners/z_gold_card1/z_gold_card1_widget.dart';
import '/account/premium_banners/z_gold_card3/z_gold_card3_widget.dart';
import '/account/premium_banners/z_premium_card1/z_premium_card1_widget.dart';
import '/account/premium_banners/z_premium_card2/z_premium_card2_widget.dart';
import '/account/premium_banners/z_premium_card3/z_premium_card3_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'premium_banner_model.dart';
export 'premium_banner_model.dart';

class PremiumBannerWidget extends StatefulWidget {
  const PremiumBannerWidget({
    super.key,
    bool? fromGold,
  }) : this.fromGold = fromGold ?? false;

  final bool fromGold;

  @override
  State<PremiumBannerWidget> createState() => _PremiumBannerWidgetState();
}

class _PremiumBannerWidgetState extends State<PremiumBannerWidget> {
  late PremiumBannerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PremiumBannerModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('PREMIUM_BANNER_PremiumBanner_ON_INIT_STA');
      if (widget!.fromGold) {
        logFirebaseEvent('PremiumBanner_update_app_state');
        FFAppState().SelectedSegment = 2;
        safeSetState(() {});
        logFirebaseEvent('PremiumBanner_page_view');
        await _model.pageViewController?.animateToPage(
          1,
          duration: Duration(milliseconds: 500),
          curve: Curves.ease,
        );
      } else {
        logFirebaseEvent('PremiumBanner_update_app_state');
        FFAppState().SelectedSegment = 1;
        safeSetState(() {});
        logFirebaseEvent('PremiumBanner_page_view');
        await _model.pageViewController?.animateToPage(
          0,
          duration: Duration(milliseconds: 500),
          curve: Curves.ease,
        );
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: valueOrDefault<Color>(
          _model.pageViewCurrentIndex == 0
              ? Color(0xFF430332)
              : Color(0xFF282420),
          Color(0xFF282420),
        ),
      ),
      child: Stack(
        alignment: AlignmentDirectional(0.0, 0.0),
        children: [
          Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 55.0, 0.0, 0.0),
                child: Container(
                  width: 250.0,
                  height: 50.0,
                  child: custom_widgets.SegmentedControlWidget(
                    width: 250.0,
                    height: 50.0,
                    text1: 'Premium',
                    text2: 'Gold',
                    icon1: Icon(
                      FFIcons.kw4jhrhyh,
                      size: 18.0,
                    ),
                    icon2: Icon(
                      FFIcons.kw4jhrhyh,
                      size: 18.0,
                    ),
                    background: Color(0x29FFFFFF),
                    selectedBackground: _model.pageViewCurrentIndex == 0
                        ? Color(0xFFCE1FA3)
                        : Color(0xFFFFAE33),
                    borderRadius: 12.0,
                    borderradiusButton: 9.0,
                    inactiveTextColor: Color(0xA5FFFFFF),
                    activeTextColor: _model.pageViewCurrentIndex == 0
                        ? Colors.white
                        : Color(0xA6000000),
                    inactiveIconColor: Color(0xA3FFFFFF),
                    activeIconColor: _model.pageViewCurrentIndex == 0
                        ? Colors.white
                        : Color(0xA6000000),
                    segmentPadding: 3.0,
                    textIconDistance: 10.0,
                    fontSize: 15.0,
                    fontWeight: 600.0,
                    action1: () async {
                      logFirebaseEvent(
                          'PREMIUM_BANNER_Container_wwqm3ygt_CALLBA');
                      logFirebaseEvent('SegmentedControlWidget_page_view');
                      await _model.pageViewController?.animateToPage(
                        0,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    },
                    action2: () async {
                      logFirebaseEvent(
                          'PREMIUM_BANNER_Container_wwqm3ygt_CALLBA');
                      logFirebaseEvent('SegmentedControlWidget_page_view');
                      await _model.pageViewController?.animateToPage(
                        1,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    },
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  height: 500.0,
                  child: PageView(
                    controller: _model.pageViewController ??=
                        PageController(initialPage: 0),
                    onPageChanged: (_) async {
                      logFirebaseEvent(
                          'PREMIUM_BANNER_PageView_16psooge_ON_WIDG');
                      logFirebaseEvent('PageView_update_app_state');

                      safeSetState(() {});
                      if (_model.pageViewCurrentIndex == 0) {
                        logFirebaseEvent('PageView_update_app_state');
                        FFAppState().SelectedSegment = 1;
                        _model.updatePage(() {});
                      } else {
                        logFirebaseEvent('PageView_update_app_state');
                        FFAppState().SelectedSegment = 2;
                        _model.updatePage(() {});
                      }

                      logFirebaseEvent('PageView_update_app_state');

                      safeSetState(() {});
                    },
                    scrollDirection: Axis.horizontal,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          wrapWithModel(
                            model: _model.zCarouselPremiumModel,
                            updateCallback: () => safeSetState(() {}),
                            child: ZCarouselPremiumWidget(),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      15.0, 35.0, 15.0, 0.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          width: 100.0,
                                          height: 150.0,
                                          child: custom_widgets
                                              .RippleBuilderWidget(
                                            width: 100.0,
                                            height: 150.0,
                                            backgroundColor: Color(0x3C000000),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .rippleHover,
                                            rippleColor:
                                                FlutterFlowTheme.of(context)
                                                    .rippleColor,
                                            radiusTopLeft: 15.0,
                                            radiusTopRight: 15.0,
                                            radiusBottomLeft: 15.0,
                                            radiusBottomRight: 15.0,
                                            action: () async {
                                              logFirebaseEvent(
                                                  'PREMIUM_BANNER_Container_40pryrpk_CALLBA');
                                              logFirebaseEvent(
                                                  'RippleBuilderWidget_update_app_state');
                                              FFAppState().SelectedPremium = 0;
                                              safeSetState(() {});
                                            },
                                            builder: () =>
                                                ZPremiumCard1Widget(),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          width: 100.0,
                                          height: 150.0,
                                          child: custom_widgets
                                              .RippleBuilderWidget(
                                            width: 100.0,
                                            height: 150.0,
                                            backgroundColor: Color(0x3C000000),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .rippleHover,
                                            rippleColor:
                                                FlutterFlowTheme.of(context)
                                                    .rippleColor,
                                            radiusTopLeft: 15.0,
                                            radiusTopRight: 15.0,
                                            radiusBottomLeft: 15.0,
                                            radiusBottomRight: 15.0,
                                            action: () async {
                                              logFirebaseEvent(
                                                  'PREMIUM_BANNER_Container_e241wvnq_CALLBA');
                                              logFirebaseEvent(
                                                  'RippleBuilderWidget_update_app_state');
                                              FFAppState().SelectedPremium = 1;
                                              safeSetState(() {});
                                            },
                                            builder: () =>
                                                ZPremiumCard2Widget(),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          width: 100.0,
                                          height: 150.0,
                                          child: custom_widgets
                                              .RippleBuilderWidget(
                                            width: 100.0,
                                            height: 150.0,
                                            backgroundColor: Color(0x3C000000),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .rippleHover,
                                            rippleColor:
                                                FlutterFlowTheme.of(context)
                                                    .rippleColor,
                                            radiusTopLeft: 15.0,
                                            radiusTopRight: 15.0,
                                            radiusBottomLeft: 15.0,
                                            radiusBottomRight: 15.0,
                                            action: () async {
                                              logFirebaseEvent(
                                                  'PREMIUM_BANNER_Container_bc84g1o1_CALLBA');
                                              logFirebaseEvent(
                                                  'RippleBuilderWidget_update_app_state');
                                              FFAppState().SelectedPremium = 2;
                                              safeSetState(() {});
                                            },
                                            builder: () =>
                                                ZPremiumCard3Widget(),
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10.0)),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      15.0, 20.0, 15.0, 20.0),
                                  child: FFButtonWidget(
                                    onPressed: () {
                                      print('Button pressed ...');
                                    },
                                    text: FFLocalizations.of(context).getText(
                                      'eq3i0bj9' /* Activate */,
                                    ),
                                    options: FFButtonOptions(
                                      width: double.infinity,
                                      height: 50.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 0.0, 24.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: Color(0xFFCE1FA3),
                                      textStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .override(
                                            font: GoogleFonts.dmSans(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .info,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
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
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 15.0),
                                  child: Text(
                                    FFLocalizations.of(context).getText(
                                      'i0en7um7' /* No commitments, cancel anytime */,
                                    ),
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
                                          color: Colors.white,
                                          fontSize: 14.0,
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
                              ],
                            ),
                          ),
                        ],
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: wrapWithModel(
                                    model: _model.zCarouselGoldModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: ZCarouselGoldWidget(),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            15.0, 35.0, 15.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Container(
                                                width: 100.0,
                                                height: 150.0,
                                                child: custom_widgets
                                                    .RippleBuilderWidget(
                                                  width: 100.0,
                                                  height: 150.0,
                                                  backgroundColor:
                                                      Color(0x3C000000),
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
                                                  radiusBottomLeft: 15.0,
                                                  radiusBottomRight: 15.0,
                                                  action: () async {
                                                    logFirebaseEvent(
                                                        'PREMIUM_BANNER_Container_4ufkjygm_CALLBA');
                                                    logFirebaseEvent(
                                                        'RippleBuilderWidget_update_app_state');
                                                    FFAppState()
                                                        .SelectedPremium = 0;
                                                    safeSetState(() {});
                                                  },
                                                  builder: () =>
                                                      ZGoldCard1Widget(),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                width: 100.0,
                                                height: 150.0,
                                                child: custom_widgets
                                                    .RippleBuilderWidget(
                                                  width: 100.0,
                                                  height: 150.0,
                                                  backgroundColor:
                                                      Color(0x3C000000),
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
                                                  radiusBottomLeft: 15.0,
                                                  radiusBottomRight: 15.0,
                                                  action: () async {
                                                    logFirebaseEvent(
                                                        'PREMIUM_BANNER_Container_h52dlekl_CALLBA');
                                                    logFirebaseEvent(
                                                        'RippleBuilderWidget_update_app_state');
                                                    FFAppState()
                                                        .SelectedPremium = 1;
                                                    safeSetState(() {});
                                                  },
                                                  builder: () =>
                                                      ZGoldCard2Widget(),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                width: 100.0,
                                                height: 150.0,
                                                child: custom_widgets
                                                    .RippleBuilderWidget(
                                                  width: 100.0,
                                                  height: 150.0,
                                                  backgroundColor:
                                                      Color(0x3C000000),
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
                                                  radiusBottomLeft: 15.0,
                                                  radiusBottomRight: 15.0,
                                                  action: () async {
                                                    logFirebaseEvent(
                                                        'PREMIUM_BANNER_Container_nh57u1h4_CALLBA');
                                                    logFirebaseEvent(
                                                        'RippleBuilderWidget_update_app_state');
                                                    FFAppState()
                                                        .SelectedPremium = 2;
                                                    safeSetState(() {});
                                                  },
                                                  builder: () =>
                                                      ZGoldCard3Widget(),
                                                ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 10.0)),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            15.0, 20.0, 15.0, 20.0),
                                        child: FFButtonWidget(
                                          onPressed: () {
                                            print('Button pressed ...');
                                          },
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'wnhg005d' /* Activate */,
                                          ),
                                          options: FFButtonOptions(
                                            width: double.infinity,
                                            height: 50.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    24.0, 0.0, 24.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: Color(0xFFFFAE33),
                                            textStyle: FlutterFlowTheme.of(
                                                    context)
                                                .labelLarge
                                                .override(
                                                  font: GoogleFonts.dmSans(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFF282420),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                            elevation: 0.0,
                                            borderSide: BorderSide(
                                              color: Colors.transparent,
                                              width: 0.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(30.0),
                                          ),
                                          showLoadingIndicator: false,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 15.0),
                                        child: Text(
                                          FFLocalizations.of(context).getText(
                                            't1isbdxg' /* No commitments, cancel anytime */,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .labelLarge
                                              .override(
                                                font: GoogleFonts.dmSans(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                                color: Colors.white,
                                                fontSize: 14.0,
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
                                    ],
                                  ),
                                ),
                              ],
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
          Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(6.0, 55.0, 10.0, 6.0),
              child: FlutterFlowIconButton(
                borderColor: FlutterFlowTheme.of(context).transparent,
                borderRadius: 12.0,
                borderWidth: 0.0,
                buttonSize: 40.0,
                fillColor: Color(0x24FFFFFF),
                icon: Icon(
                  FFIcons.kxClose,
                  color: Colors.white,
                  size: 24.0,
                ),
                onPressed: () async {
                  logFirebaseEvent('PREMIUM_BANNER_COMP_xClose_ICN_ON_TAP');
                  logFirebaseEvent('IconButton_bottom_sheet');
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
