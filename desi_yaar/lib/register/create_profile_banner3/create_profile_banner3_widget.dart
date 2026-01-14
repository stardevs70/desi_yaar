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
import 'create_profile_banner3_model.dart';
export 'create_profile_banner3_model.dart';

class CreateProfileBanner3Widget extends StatefulWidget {
  const CreateProfileBanner3Widget({super.key});

  static String routeName = 'CreateProfileBanner3';
  static String routePath = '/createProfileBanner3';

  @override
  State<CreateProfileBanner3Widget> createState() =>
      _CreateProfileBanner3WidgetState();
}

class _CreateProfileBanner3WidgetState
    extends State<CreateProfileBanner3Widget> {
  late CreateProfileBanner3Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CreateProfileBanner3Model());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'CreateProfileBanner3'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('CREATE_PROFILE_BANNER3_CreateProfileBann');
      logFirebaseEvent('CreateProfileBanner3_wait__delay');
      await Future.delayed(
        Duration(
          milliseconds: 3000,
        ),
      );
      logFirebaseEvent('CreateProfileBanner3_navigate_to');

      context.pushNamed(CreateProfile4Widget.routeName);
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
        backgroundColor: Color(0xFF0C251A),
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
                      'assets/images/64w6j5j56j.gif',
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
