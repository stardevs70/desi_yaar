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
import 'profile_edit_general3_model.dart';
export 'profile_edit_general3_model.dart';

class ProfileEditGeneral3Widget extends StatefulWidget {
  const ProfileEditGeneral3Widget({super.key});

  static String routeName = 'ProfileEditGeneral3';
  static String routePath = '/profileEditGeneral3';

  @override
  State<ProfileEditGeneral3Widget> createState() =>
      _ProfileEditGeneral3WidgetState();
}

class _ProfileEditGeneral3WidgetState extends State<ProfileEditGeneral3Widget> {
  late ProfileEditGeneral3Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileEditGeneral3Model());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'ProfileEditGeneral3'});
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
                logFirebaseEvent('PROFILE_EDIT_GENERAL3_arrowLeft_ICN_ON_T');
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
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          'eifhungb' /* 🌐 */,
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
                              fontSize: 50.0,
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
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 25.0, 0.0, 0.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          'rpim2620' /* What languages can you speak? */,
                        ),
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .override(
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
                          final languages1 = FFAppConstants.LangList.toList();

                          return ListView.separated(
                            padding: EdgeInsets.zero,
                            primary: false,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: languages1.length,
                            separatorBuilder: (_, __) => SizedBox(height: 12.0),
                            itemBuilder: (context, languages1Index) {
                              final languages1Item =
                                  languages1[languages1Index];
                              return Container(
                                width: double.infinity,
                                height: 65.0,
                                child: custom_widgets.RippleContainer(
                                  width: double.infinity,
                                  height: 65.0,
                                  text: languages1Item,
                                  radius: 15.0,
                                  textColor:
                                      FlutterFlowTheme.of(context).primaryText,
                                  background: FlutterFlowTheme.of(context)
                                      .checkboxBackground,
                                  icon1: Icon(
                                    FFIcons.kcircle,
                                    color: FlutterFlowTheme.of(context)
                                        .transparent,
                                    size: 0.0,
                                  ),
                                  icon2: Icon(
                                    FFIcons.kcheck,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    size: 30.0,
                                  ),
                                  condition: FFAppState()
                                      .SelectedLanguages
                                      .contains(languages1Item),
                                  border: 0.0,
                                  borderColor:
                                      FlutterFlowTheme.of(context).transparent,
                                  fontSize: 17.0,
                                  fontWeight: 500.0,
                                  action: () async {
                                    logFirebaseEvent(
                                        'PROFILE_EDIT_GENERAL3_Container_el8s8k3d');
                                    if (FFAppState()
                                        .SelectedLanguages
                                        .contains(languages1Item)) {
                                      logFirebaseEvent(
                                          'RippleContainer_update_app_state');
                                      FFAppState().removeFromSelectedLanguages(
                                          languages1Item);
                                      safeSetState(() {});
                                    } else {
                                      logFirebaseEvent(
                                          'RippleContainer_update_app_state');
                                      FFAppState().addToSelectedLanguages(
                                          languages1Item);
                                      safeSetState(() {});
                                    }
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
            ].addToEnd(SizedBox(height: 15.0)),
          ),
        ),
      ),
    );
  }
}
