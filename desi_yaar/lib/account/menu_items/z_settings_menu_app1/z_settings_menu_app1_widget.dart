import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'z_settings_menu_app1_model.dart';
export 'z_settings_menu_app1_model.dart';

class ZSettingsMenuApp1Widget extends StatefulWidget {
  const ZSettingsMenuApp1Widget({super.key});

  @override
  State<ZSettingsMenuApp1Widget> createState() =>
      _ZSettingsMenuApp1WidgetState();
}

class _ZSettingsMenuApp1WidgetState extends State<ZSettingsMenuApp1Widget> {
  late ZSettingsMenuApp1Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSettingsMenuApp1Model());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Icon(
                FFIcons.kbell01w1,
                color: FlutterFlowTheme.of(context).icon,
                size: 25.0,
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 0.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        '7knkn15l' /* Push Notifications */,
                      ),
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 2.0, 0.0, 0.0),
                      child: Text(
                        _model.isTrue ? 'Enabled' : 'Disabled',
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                              font: GoogleFonts.dmSans(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).secondaryText,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(
            width: 50.0,
            height: 30.0,
            child: custom_widgets.CustomToggleSwitchWidget(
              width: 50.0,
              height: 30.0,
              value: _model.isTrue,
              activeColor: FlutterFlowTheme.of(context).primary,
              inactiveColor: Color(0x27000000),
              onTrue: () async {
                logFirebaseEvent('Z_SETTINGS_MENU_APP1_Container_eok1fsby_');
                logFirebaseEvent('CustomToggleSwitchWidget_update_componen');
                _model.isTrue = true;
                safeSetState(() {});
              },
              onFalse: () async {
                logFirebaseEvent('Z_SETTINGS_MENU_APP1_Container_eok1fsby_');
                logFirebaseEvent('CustomToggleSwitchWidget_update_componen');
                _model.isTrue = false;
                safeSetState(() {});
              },
            ),
          ),
        ],
      ),
    );
  }
}
