import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'z_settings_menu_visibility3_model.dart';
export 'z_settings_menu_visibility3_model.dart';

class ZSettingsMenuVisibility3Widget extends StatefulWidget {
  const ZSettingsMenuVisibility3Widget({super.key});

  @override
  State<ZSettingsMenuVisibility3Widget> createState() =>
      _ZSettingsMenuVisibility3WidgetState();
}

class _ZSettingsMenuVisibility3WidgetState
    extends State<ZSettingsMenuVisibility3Widget> {
  late ZSettingsMenuVisibility3Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSettingsMenuVisibility3Model());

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
      child: InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () async {
          logFirebaseEvent('Z_SETTINGS_MENU_VISIBILITY3_Row_6two6k9e');
          if (_model.isTrue) {
            logFirebaseEvent('Row_update_component_state');
            _model.isTrue = false;
            safeSetState(() {});
          } else {
            logFirebaseEvent('Row_update_component_state');
            _model.isTrue = true;
            safeSetState(() {});
          }
        },
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  FFLocalizations.of(context).getText(
                    'naphrxx5' /* Hide my online status */,
                  ),
                  style: FlutterFlowTheme.of(context).labelLarge.override(
                        font: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelLarge.fontStyle,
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
                  logFirebaseEvent('Z_SETTINGS_MENU_VISIBILITY3_Container_zb');
                  logFirebaseEvent('CustomToggleSwitchWidget_update_componen');
                  _model.isTrue = true;
                  safeSetState(() {});
                },
                onFalse: () async {
                  logFirebaseEvent('Z_SETTINGS_MENU_VISIBILITY3_Container_zb');
                  logFirebaseEvent('CustomToggleSwitchWidget_update_componen');
                  _model.isTrue = false;
                  safeSetState(() {});
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
