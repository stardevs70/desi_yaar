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
import 'im_here_for_model.dart';
export 'im_here_for_model.dart';

class ImHereForWidget extends StatefulWidget {
  const ImHereForWidget({super.key});

  static String routeName = 'ImHereFor';
  static String routePath = '/imHereFor';

  @override
  State<ImHereForWidget> createState() => _ImHereForWidgetState();
}

class _ImHereForWidgetState extends State<ImHereForWidget> {
  late ImHereForModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ImHereForModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'ImHereFor'});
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
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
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
                logFirebaseEvent('IM_HERE_FOR_PAGE_arrowLeft_ICN_ON_TAP');
                logFirebaseEvent('IconButton_action_block');
                await action_blocks.wait(context);
                logFirebaseEvent('IconButton_navigate_back');
                context.safePop();
              },
            ),
          ),
          actions: [],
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 25.0, 0.0, 0.0),
                    child: Text(
                      FFLocalizations.of(context).getText(
                        '01jaouyg' /* What's your dating goal? */,
                      ),
                      textAlign: TextAlign.center,
                      style:
                          FlutterFlowTheme.of(context).headlineMedium.override(
                                font: GoogleFonts.dmSans(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 25.0, 0.0, 0.0),
                    child: Builder(
                      builder: (context) {
                        final list444 = FFAppConstants.DatingGoal.toList();

                        return ListView.separated(
                          padding: EdgeInsets.zero,
                          primary: false,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: list444.length,
                          separatorBuilder: (_, __) => SizedBox(height: 12.0),
                          itemBuilder: (context, list444Index) {
                            final list444Item = list444[list444Index];
                            return Container(
                              width: double.infinity,
                              height: 65.0,
                              child: custom_widgets.RippleContainer(
                                width: double.infinity,
                                height: 65.0,
                                text: list444Item,
                                radius: 15.0,
                                textColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                background: FlutterFlowTheme.of(context)
                                    .checkboxBackground,
                                icon1: Icon(
                                  FFIcons.kcircle,
                                  color: FlutterFlowTheme.of(context).accent2,
                                  size: 26.0,
                                ),
                                icon2: Icon(
                                  FFIcons.kcheckCirclew1,
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  size: 26.0,
                                ),
                                condition:
                                    list444Item == FFAppState().SelecteGoals,
                                border: 0.0,
                                borderColor:
                                    FlutterFlowTheme.of(context).transparent,
                                fontSize: 17.0,
                                fontWeight: 500.0,
                                action: () async {
                                  logFirebaseEvent(
                                      'IM_HERE_FOR_Container_xb9dw4vt_CALLBACK');
                                  logFirebaseEvent(
                                      'RippleContainer_update_app_state');
                                  FFAppState().SelecteGoals = list444Item;
                                  safeSetState(() {});
                                },
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(15.0, 20.0, 15.0, 20.0),
              child: FFButtonWidget(
                onPressed: () async {
                  logFirebaseEvent('IM_HERE_FOR_PAGE_CONFIRM_BTN_ON_TAP');
                  logFirebaseEvent('Button_navigate_back');
                  context.safePop();
                },
                text: FFLocalizations.of(context).getText(
                  'hpuiccnb' /* Confirm */,
                ),
                options: FFButtonOptions(
                  width: double.infinity,
                  height: 50.0,
                  padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: FlutterFlowTheme.of(context).primary,
                  textStyle: FlutterFlowTheme.of(context).labelLarge.override(
                        font: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).info,
                        fontSize: 17.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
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
          ],
        ),
      ),
    );
  }
}
