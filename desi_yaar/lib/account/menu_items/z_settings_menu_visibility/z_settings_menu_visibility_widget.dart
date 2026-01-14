import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'z_settings_menu_visibility_model.dart';
export 'z_settings_menu_visibility_model.dart';

class ZSettingsMenuVisibilityWidget extends StatefulWidget {
  const ZSettingsMenuVisibilityWidget({super.key});

  @override
  State<ZSettingsMenuVisibilityWidget> createState() =>
      _ZSettingsMenuVisibilityWidgetState();
}

class _ZSettingsMenuVisibilityWidgetState
    extends State<ZSettingsMenuVisibilityWidget> {
  late ZSettingsMenuVisibilityModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSettingsMenuVisibilityModel());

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
          logFirebaseEvent('Z_SETTINGS_MENU_VISIBILITY_Row_rltlmtgz_');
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
                    'lmi1zbfd' /* Incognito mode */,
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
                  logFirebaseEvent('Z_SETTINGS_MENU_VISIBILITY_Container_ja2');
                  logFirebaseEvent('CustomToggleSwitchWidget_update_componen');
                  _model.isTrue = true;
                  safeSetState(() {});
                },
                onFalse: () async {
                  logFirebaseEvent('Z_SETTINGS_MENU_VISIBILITY_Container_ja2');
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
