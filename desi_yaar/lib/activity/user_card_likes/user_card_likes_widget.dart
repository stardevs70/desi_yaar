import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'user_card_likes_model.dart';
export 'user_card_likes_model.dart';

class UserCardLikesWidget extends StatefulWidget {
  const UserCardLikesWidget({
    super.key,
    this.data,
  });

  final MatchesStruct? data;

  @override
  State<UserCardLikesWidget> createState() => _UserCardLikesWidgetState();
}

class _UserCardLikesWidgetState extends State<UserCardLikesWidget> {
  late UserCardLikesModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UserCardLikesModel());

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
      width: MediaQuery.sizeOf(context).width * 0.44,
      height: 230.0,
      child: Stack(
        children: [
          Container(
            width: MediaQuery.sizeOf(context).width * 0.44,
            height: 240.0,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: Image.network(
                  valueOrDefault<String>(
                    widget!.data?.img,
                    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/24kwkjgynlfl/35h467777j56j66uuuu.png',
                  ),
                ).image,
              ),
              borderRadius: BorderRadius.circular(18.0),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Color(0x3C000000),
                borderRadius: BorderRadius.circular(18.0),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 15.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.data?.name,
                            'Vic****',
                          ),
                          style:
                              FlutterFlowTheme.of(context).labelLarge.override(
                                    font: GoogleFonts.dmSans(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .fontStyle,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Icon(
              FFIcons.klock03w1,
              color: Color(0x80FFFFFF),
              size: 40.0,
            ),
          ),
        ],
      ),
    );
  }
}
