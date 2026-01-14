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
import 'create_profile_banner1_model.dart';
export 'create_profile_banner1_model.dart';

class CreateProfileBanner1Widget extends StatefulWidget {
  const CreateProfileBanner1Widget({super.key});

  static String routeName = 'CreateProfileBanner1';
  static String routePath = '/createProfileBanner1';

  @override
  State<CreateProfileBanner1Widget> createState() =>
      _CreateProfileBanner1WidgetState();
}

class _CreateProfileBanner1WidgetState
    extends State<CreateProfileBanner1Widget> {
  late CreateProfileBanner1Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CreateProfileBanner1Model());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'CreateProfileBanner1'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('CREATE_PROFILE_BANNER1_CreateProfileBann');
      logFirebaseEvent('CreateProfileBanner1_wait__delay');
      await Future.delayed(
        Duration(
          milliseconds: 3000,
        ),
      );
      logFirebaseEvent('CreateProfileBanner1_navigate_to');

      context.pushNamed(CreateProfile2Widget.routeName);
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
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xFFFE4830),
        body: SafeArea(
          top: true,
          child: Column(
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
                        'assets/images/35wh3qgehg3gh.gif',
                      ).image,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
