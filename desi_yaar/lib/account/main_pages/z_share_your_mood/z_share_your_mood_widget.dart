import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'z_share_your_mood_model.dart';
export 'z_share_your_mood_model.dart';

class ZShareYourMoodWidget extends StatefulWidget {
  const ZShareYourMoodWidget({super.key});

  @override
  State<ZShareYourMoodWidget> createState() => _ZShareYourMoodWidgetState();
}

class _ZShareYourMoodWidgetState extends State<ZShareYourMoodWidget> {
  late ZShareYourMoodModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZShareYourMoodModel());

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

    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 12.0),
        child: Container(
          width: double.infinity,
          height: 600.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Stack(
            alignment: AlignmentDirectional(1.0, -1.0),
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 25.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(0.0, -1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 0.0),
                            child: Container(
                              width: 40.0,
                              height: 6.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).border,
                                borderRadius: BorderRadius.circular(5.0),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    FFLocalizations.of(context).getText(
                      'y5uxs3cb' /* Share your mood */,
                    ),
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          font: GoogleFonts.dmSans(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontStyle,
                        ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 10.0, 15.0, 15.0),
                    child: Text(
                      FFLocalizations.of(context).getText(
                        'odap25yx' /* The mood will be displayed in ... */,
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
                            color: FlutterFlowTheme.of(context).secondaryText,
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
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                20.0, 15.0, 20.0, 0.0),
                            child: Builder(
                              builder: (context) {
                                final moods =
                                    FFAppConstants.ShareYourMood.toList();

                                return ListView.separated(
                                  padding: EdgeInsets.zero,
                                  primary: false,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount: moods.length,
                                  separatorBuilder: (_, __) =>
                                      SizedBox(height: 12.0),
                                  itemBuilder: (context, moodsIndex) {
                                    final moodsItem = moods[moodsIndex];
                                    return Container(
                                      width: double.infinity,
                                      height: 65.0,
                                      child: custom_widgets.RippleContainer(
                                        width: double.infinity,
                                        height: 65.0,
                                        text: moodsItem,
                                        radius: 15.0,
                                        textColor: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        background: FlutterFlowTheme.of(context)
                                            .checkboxBackground,
                                        icon1: Icon(
                                          FFIcons.kcircle,
                                          color: FlutterFlowTheme.of(context)
                                              .accent2,
                                          size: 26.0,
                                        ),
                                        icon2: Icon(
                                          FFIcons.kcheckCirclew1,
                                          color: FlutterFlowTheme.of(context)
                                              .success,
                                          size: 26.0,
                                        ),
                                        condition: moodsItem ==
                                            FFAppState().SelectedShareMyMood,
                                        border: 0.0,
                                        borderColor:
                                            FlutterFlowTheme.of(context)
                                                .transparent,
                                        fontSize: 17.0,
                                        fontWeight: 500.0,
                                        action: () async {
                                          logFirebaseEvent(
                                              'Z_SHARE_YOUR_MOOD_Container_wzugzug5_CAL');
                                          logFirebaseEvent(
                                              'RippleContainer_update_app_state');
                                          FFAppState().SelectedShareMyMood =
                                              moodsItem;
                                          safeSetState(() {});
                                          logFirebaseEvent(
                                              'RippleContainer_action_block');
                                          await action_blocks.wait(context);
                                          logFirebaseEvent(
                                              'RippleContainer_bottom_sheet');
                                          Navigator.pop(context);
                                        },
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                20.0, 20.0, 20.0, 20.0),
                            child: FFButtonWidget(
                              onPressed: () async {
                                logFirebaseEvent(
                                    'Z_SHARE_YOUR_MOOD_REMOVE_MY_STATUS_BTN_O');
                                logFirebaseEvent('Button_update_app_state');
                                FFAppState().SelectedShareMyMood = '';
                                safeSetState(() {});
                                logFirebaseEvent('Button_action_block');
                                await action_blocks.wait(context);
                                logFirebaseEvent('Button_bottom_sheet');
                                Navigator.pop(context);
                              },
                              text: FFLocalizations.of(context).getText(
                                'vl1hui36' /* Remove my status */,
                              ),
                              icon: Icon(
                                FFIcons.ktrash03,
                                size: 18.0,
                              ),
                              options: FFButtonOptions(
                                width: double.infinity,
                                height: 50.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 0.0, 24.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                iconColor:
                                    FlutterFlowTheme.of(context).secondaryText,
                                color: FlutterFlowTheme.of(context)
                                    .checkboxBackground,
                                textStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 0.0,
                                ),
                                borderRadius: BorderRadius.circular(15.0),
                              ),
                              showLoadingIndicator: false,
                            ),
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
                  padding: EdgeInsetsDirectional.fromSTEB(6.0, 12.0, 12.0, 6.0),
                  child: FlutterFlowIconButton(
                    borderColor: FlutterFlowTheme.of(context).transparent,
                    borderRadius: 10.0,
                    borderWidth: 0.0,
                    buttonSize: 36.0,
                    fillColor: FlutterFlowTheme.of(context).accent1,
                    icon: Icon(
                      FFIcons.kxClose,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 20.0,
                    ),
                    onPressed: () async {
                      logFirebaseEvent(
                          'Z_SHARE_YOUR_MOOD_COMP_xClose_ICN_ON_TAP');
                      logFirebaseEvent('IconButton_bottom_sheet');
                      Navigator.pop(context);
                    },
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
