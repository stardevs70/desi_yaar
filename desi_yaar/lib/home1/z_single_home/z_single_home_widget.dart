import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home1/z_single_swiper/z_single_swiper_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'z_single_home_model.dart';
export 'z_single_home_model.dart';

class ZSingleHomeWidget extends StatefulWidget {
  const ZSingleHomeWidget({
    super.key,
    Color? color,
    this.title,
  }) : this.color = color ?? const Color(0xFFFF47F0);

  final Color color;
  final String? title;

  @override
  State<ZSingleHomeWidget> createState() => _ZSingleHomeWidgetState();
}

class _ZSingleHomeWidgetState extends State<ZSingleHomeWidget> {
  late ZSingleHomeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSingleHomeModel());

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
        color: valueOrDefault<Color>(
          widget!.color,
          Color(0xFFFF47F0),
        ),
      ),
      child: Stack(
        alignment: AlignmentDirectional(0.0, 0.0),
        children: [
          Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 110.0, 0.0, 0.0),
                  child: wrapWithModel(
                    model: _model.zSingleSwiperModel,
                    updateCallback: () => safeSetState(() {}),
                    child: ZSingleSwiperWidget(),
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional(0.0, -1.0),
            child: Container(
              decoration: BoxDecoration(
                color: widget!.color,
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 55.0, 15.0, 15.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    FlutterFlowIconButton(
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
                        logFirebaseEvent(
                            'Z_SINGLE_HOME_COMP_xClose_ICN_ON_TAP');
                        logFirebaseEvent('IconButton_bottom_sheet');
                        Navigator.pop(context);
                      },
                    ),
                    Expanded(
                      child: Text(
                        valueOrDefault<String>(
                          widget!.title,
                          'Near you',
                        ),
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).titleLarge.override(
                              font: GoogleFonts.dmSans(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .fontStyle,
                              ),
                              color: Colors.white,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .fontStyle,
                            ),
                      ),
                    ),
                    FlutterFlowIconButton(
                      borderColor: FlutterFlowTheme.of(context).transparent,
                      borderRadius: 12.0,
                      borderWidth: 0.0,
                      buttonSize: 40.0,
                      fillColor: Color(0x24FFFFFF),
                      icon: Icon(
                        FFIcons.kundo,
                        color: Colors.white,
                        size: 24.0,
                      ),
                      onPressed: () {
                        print('IconButton pressed ...');
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
