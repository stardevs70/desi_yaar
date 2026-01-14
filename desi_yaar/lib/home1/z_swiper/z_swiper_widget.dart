import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'z_swiper_model.dart';
export 'z_swiper_model.dart';

class ZSwiperWidget extends StatefulWidget {
  const ZSwiperWidget({
    super.key,
    this.data,
  });

  final MatchesStruct? data;

  @override
  State<ZSwiperWidget> createState() => _ZSwiperWidgetState();
}

class _ZSwiperWidgetState extends State<ZSwiperWidget> {
  late ZSwiperModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSwiperModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional(0.0, -1.0),
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          child: PageView(
            controller: _model.pageViewController ??=
                PageController(initialPage: 0),
            onPageChanged: (_) async {
              logFirebaseEvent('Z_SWIPER_PageView_cjsvi2ux_ON_WIDGET_SWI');
              logFirebaseEvent('PageView_update_app_state');

              safeSetState(() {});
            },
            scrollDirection: Axis.horizontal,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(25.0),
                child: Image.network(
                  valueOrDefault<String>(
                    widget!.data?.img,
                    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/fcpmqvhafg1v/46j5j5k57k57jnnnn.png',
                  ),
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      height: 100.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: Image.asset(
                            'assets/images/4633j5j5k57k57jnnnn.png',
                          ).image,
                        ),
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            FFIcons.klock03w1,
                            color: Colors.white,
                            size: 70.0,
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 20.0, 0.0, 0.0),
                            child: Text(
                              FFLocalizations.of(context).getText(
                                'dif22gh8' /* Upload 2 more photos */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .headlineSmall
                                  .override(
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
                            padding: EdgeInsetsDirectional.fromSTEB(
                                25.0, 15.0, 25.0, 0.0),
                            child: Text(
                              FFLocalizations.of(context).getText(
                                'n7ftu92q' /* Add more photos of yourself to... */,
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
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  width: 100.0,
                  height: 6.0,
                  decoration: BoxDecoration(
                    color: _model.pageViewCurrentIndex == 0
                        ? Colors.white
                        : Color(0x84FFFFFF),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: 100.0,
                  height: 6.0,
                  decoration: BoxDecoration(
                    color: _model.pageViewCurrentIndex == 1
                        ? Colors.white
                        : Color(0x84FFFFFF),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: 100.0,
                  height: 6.0,
                  decoration: BoxDecoration(
                    color: Color(0x84FFFFFF),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: 100.0,
                  height: 6.0,
                  decoration: BoxDecoration(
                    color: Color(0x84FFFFFF),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                ),
              ),
            ].divide(SizedBox(width: 7.0)),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('Z_SWIPER_COMP_Column_m5hdk3ow_ON_TAP');
                  logFirebaseEvent('Column_update_app_state');
                  FFAppState().isHide = false;
                  FFAppState().update(() {});
                  logFirebaseEvent('Column_page_view');
                  await _model.pageViewController?.previousPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.ease,
                  );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [],
                ),
              ),
            ),
            Expanded(
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('Z_SWIPER_COMP_Column_ih8rtdne_ON_TAP');
                  logFirebaseEvent('Column_update_app_state');
                  FFAppState().isHide = true;
                  FFAppState().update(() {});
                  logFirebaseEvent('Column_page_view');
                  await _model.pageViewController?.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.ease,
                  );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
