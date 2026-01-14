import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'z_settings_menu_app2_model.dart';
export 'z_settings_menu_app2_model.dart';

class ZSettingsMenuApp2Widget extends StatefulWidget {
  const ZSettingsMenuApp2Widget({super.key});

  @override
  State<ZSettingsMenuApp2Widget> createState() =>
      _ZSettingsMenuApp2WidgetState();
}

class _ZSettingsMenuApp2WidgetState extends State<ZSettingsMenuApp2Widget> {
  late ZSettingsMenuApp2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSettingsMenuApp2Model());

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
                FFIcons.kmoon0w11t5,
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
                        'tsda4f28' /* Dark Mode */,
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
                        Theme.of(context).brightness == Brightness.dark
                            ? 'Enabled'
                            : 'Disabled',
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
              value: Theme.of(context).brightness == Brightness.dark,
              activeColor: FlutterFlowTheme.of(context).primary,
              inactiveColor: Color(0x27000000),
              onTrue: () async {
                logFirebaseEvent('Z_SETTINGS_MENU_APP2_Container_4bbvchvs_');
                logFirebaseEvent('CustomToggleSwitchWidget_wait__delay');
                await Future.delayed(
                  Duration(
                    milliseconds: 100,
                  ),
                );
                logFirebaseEvent('CustomToggleSwitchWidget_set_dark_mode_s');
                setDarkModeSetting(context, ThemeMode.system);
              },
              onFalse: () async {
                logFirebaseEvent('Z_SETTINGS_MENU_APP2_Container_4bbvchvs_');
                logFirebaseEvent('CustomToggleSwitchWidget_wait__delay');
                await Future.delayed(
                  Duration(
                    milliseconds: 100,
                  ),
                );
                logFirebaseEvent('CustomToggleSwitchWidget_set_dark_mode_s');
                setDarkModeSetting(context, ThemeMode.light);
              },
            ),
          ),
        ],
      ),
    );
  }
}
