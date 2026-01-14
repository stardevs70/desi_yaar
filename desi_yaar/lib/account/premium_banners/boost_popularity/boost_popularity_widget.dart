import '/account/premium_banners/z_boost1/z_boost1_widget.dart';
import '/account/premium_banners/z_boost2/z_boost2_widget.dart';
import '/account/premium_banners/z_boost3/z_boost3_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'boost_popularity_model.dart';
export 'boost_popularity_model.dart';

class BoostPopularityWidget extends StatefulWidget {
  const BoostPopularityWidget({super.key});

  @override
  State<BoostPopularityWidget> createState() => _BoostPopularityWidgetState();
}

class _BoostPopularityWidgetState extends State<BoostPopularityWidget> {
  late BoostPopularityModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BoostPopularityModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xFF0F3C12),
      ),
      child: Stack(
        alignment: AlignmentDirectional(0.0, 0.0),
        children: [
          Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 90.0, 0.0, 0.0),
                      child: Container(
                        width: 150.0,
                        height: 150.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).success,
                          shape: BoxShape.circle,
                        ),
                        child: Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Icon(
                            FFIcons.krocket02w1,
                            color: Colors.white,
                            size: 60.0,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 35.0, 15.0, 0.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          'h03a5jg8' /* Skyrocket your popularity */,
                        ),
                        style:
                            FlutterFlowTheme.of(context).headlineSmall.override(
                                  font: GoogleFonts.dmSans(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 0.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          'uijci5ii' /* Be the top profile in your are... */,
                        ),
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.dmSans(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              color: Colors.white,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Container(
                                    width: 100.0,
                                    height: 150.0,
                                    child: custom_widgets.RippleBuilderWidget(
                                      width: 100.0,
                                      height: 150.0,
                                      backgroundColor: Color(0x3C000000),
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
                                            'BOOST_POPULARITY_Container_leob3fln_CALL');
                                        logFirebaseEvent(
                                            'RippleBuilderWidget_update_app_state');
                                        FFAppState().SelectedBoost = 0;
                                        safeSetState(() {});
                                      },
                                      builder: () => ZBoost1Widget(),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    width: 100.0,
                                    height: 150.0,
                                    child: custom_widgets.RippleBuilderWidget(
                                      width: 100.0,
                                      height: 150.0,
                                      backgroundColor: Color(0x3C000000),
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
                                            'BOOST_POPULARITY_Container_o7tcqdbd_CALL');
                                        logFirebaseEvent(
                                            'RippleBuilderWidget_update_app_state');
                                        FFAppState().SelectedBoost = 1;
                                        safeSetState(() {});
                                      },
                                      builder: () => ZBoost2Widget(),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    width: 100.0,
                                    height: 150.0,
                                    child: custom_widgets.RippleBuilderWidget(
                                      width: 100.0,
                                      height: 150.0,
                                      backgroundColor: Color(0x3C000000),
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
                                            'BOOST_POPULARITY_Container_4e796v3w_CALL');
                                        logFirebaseEvent(
                                            'RippleBuilderWidget_update_app_state');
                                        FFAppState().SelectedBoost = 2;
                                        safeSetState(() {});
                                      },
                                      builder: () => ZBoost3Widget(),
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
                                '9pdm3an7' /* Get boosts */,
                              ),
                              options: FFButtonOptions(
                                width: double.infinity,
                                height: 50.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 0.0, 24.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context).success,
                                textStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context).info,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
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
                          Opacity(
                            opacity: 0.6,
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  20.0, 0.0, 20.0, 15.0),
                              child: Text(
                                FFLocalizations.of(context).getText(
                                  'o7uv8vz8' /* By continuing, you agree to ou... */,
                                ),
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.dmSans(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      fontSize: 14.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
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
                  logFirebaseEvent('BOOST_POPULARITY_COMP_xClose_ICN_ON_TAP');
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
