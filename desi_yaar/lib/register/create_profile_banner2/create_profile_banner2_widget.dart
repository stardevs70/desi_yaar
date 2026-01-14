import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'create_profile_banner2_model.dart';
export 'create_profile_banner2_model.dart';

class CreateProfileBanner2Widget extends StatefulWidget {
  const CreateProfileBanner2Widget({super.key});

  static String routeName = 'CreateProfileBanner2';
  static String routePath = '/createProfileBanner2';

  @override
  State<CreateProfileBanner2Widget> createState() =>
      _CreateProfileBanner2WidgetState();
}

class _CreateProfileBanner2WidgetState
    extends State<CreateProfileBanner2Widget> {
  late CreateProfileBanner2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CreateProfileBanner2Model());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'CreateProfileBanner2'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('CREATE_PROFILE_BANNER2_CreateProfileBann');
      logFirebaseEvent('CreateProfileBanner2_wait__delay');
      await Future.delayed(
        Duration(
          milliseconds: 3000,
        ),
      );
      logFirebaseEvent('CreateProfileBanner2_navigate_to');

      context.pushNamed(CreateProfile3Widget.routeName);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFF740B33),
        body: Column(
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
                      'assets/images/rqh35h4hg.gif',
                    ).image,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
