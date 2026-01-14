import '/account/main_pages/account_card1/account_card1_widget.dart';
import '/account/main_pages/account_card2/account_card2_widget.dart';
import '/account/main_pages/account_card3/account_card3_widget.dart';
import '/account/main_pages/z_complete_profile/z_complete_profile_widget.dart';
import '/account/main_pages/z_limited_offer_card/z_limited_offer_card_widget.dart';
import '/account/main_pages/z_share_your_mood/z_share_your_mood_widget.dart';
import '/account/menu_items/z_account_card2/z_account_card2_widget.dart';
import '/account/menu_items/z_account_card3/z_account_card3_widget.dart';
import '/account/premium_banners/boost_popularity/boost_popularity_widget.dart';
import '/account/premium_banners/premium_banner/premium_banner_widget.dart';
import '/account/premium_banners/v_i_p_banner/v_i_p_banner_widget.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/home1/z_navbar1/z_navbar1_widget.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'account1_model.dart';
export 'account1_model.dart';

class Account1Widget extends StatefulWidget {
  const Account1Widget({super.key});

  static String routeName = 'Account1';
  static String routePath = '/account1';

  @override
  State<Account1Widget> createState() => _Account1WidgetState();
}

class _Account1WidgetState extends State<Account1Widget> {
  late Account1Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Account1Model());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Account1'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).background2,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FlutterFlowIconButton(
                borderRadius: 50.0,
                buttonSize: 45.0,
                icon: Icon(
                  FFIcons.ksettings02w1,
                  color: FlutterFlowTheme.of(context).icon,
                  size: 26.0,
                ),
                onPressed: () async {
                  logFirebaseEvent('ACCOUNT1_PAGE_settings02w1_ICN_ON_TAP');
                  logFirebaseEvent('IconButton_navigate_to');

                  context.pushNamed(SettingsWidget.routeName);
                },
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Stack(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    children: [
                      FlutterFlowIconButton(
                        borderRadius: 50.0,
                        buttonSize: 45.0,
                        icon: Icon(
                          FFIcons.kbell01w1,
                          color: FlutterFlowTheme.of(context).icon,
                          size: 26.0,
                        ),
                        onPressed: () async {
                          logFirebaseEvent('ACCOUNT1_PAGE_bell01w1_ICN_ON_TAP');
                          logFirebaseEvent('IconButton_navigate_to');

                          context.pushNamed(NotificationsWidget.routeName);
                        },
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 0.0, 16.0),
                        child: Container(
                          width: 8.0,
                          height: 8.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).primary,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 0.0,
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                offset: Offset(
                                  0.0,
                                  0.0,
                                ),
                                spreadRadius: 1.5,
                              )
                            ],
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                  FlutterFlowIconButton(
                    borderRadius: 50.0,
                    buttonSize: 45.0,
                    icon: Icon(
                      FFIcons.kshieldTickw1,
                      color: FlutterFlowTheme.of(context).icon,
                      size: 26.0,
                    ),
                    onPressed: () async {
                      logFirebaseEvent('ACCOUNT1_PAGE_shieldTickw1_ICN_ON_TAP');
                      logFirebaseEvent('IconButton_navigate_to');

                      context.pushNamed(SafetyCenterWidget.routeName);
                    },
                  ),
                  FlutterFlowIconButton(
                    borderRadius: 50.0,
                    buttonSize: 45.0,
                    icon: Icon(
                      FFIcons.kedit02w1,
                      color: FlutterFlowTheme.of(context).icon,
                      size: 26.0,
                    ),
                    onPressed: () async {
                      logFirebaseEvent('ACCOUNT1_PAGE_edit02w1_ICN_ON_TAP');
                      logFirebaseEvent('IconButton_navigate_to');

                      context.pushNamed(ProfileEditWidget.routeName);
                    },
                  ),
                ].divide(SizedBox(width: 10.0)),
              ),
            ],
          ),
          actions: [],
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              width: 100.0,
              height: 100.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
            ),
          ),
          centerTitle: false,
          elevation: 0.0,
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).background3,
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  20.0, 20.0, 20.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  AuthUserStreamWidget(
                                    builder: (context) => InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        logFirebaseEvent(
                                            'ACCOUNT1_PAGE_Container_5whxqbru_ON_TAP');
                                        logFirebaseEvent(
                                            'Container_backend_call');
                                        _model.img =
                                            await UserRecord.getDocumentOnce(
                                                currentUserReference!);

                                        safeSetState(() {});
                                      },
                                      child: Container(
                                        width: 80.0,
                                        height: 80.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .background4,
                                          image: DecorationImage(
                                            fit: BoxFit.cover,
                                            image: Image.network(
                                              valueOrDefault(
                                                  currentUserDocument?.img1,
                                                  ''),
                                            ).image,
                                          ),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          20.0, 0.0, 0.0, 0.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 12.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    currentUserDisplayName,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .dmSans(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          5.0, 0.0, 0.0, 0.0),
                                                  child: AuthUserStreamWidget(
                                                    builder: (context) => Text(
                                                      valueOrDefault(
                                                              currentUserDocument
                                                                  ?.age,
                                                              0)
                                                          .toString(),
                                                      textAlign: TextAlign.end,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .dmSans(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          8.0, 0.0, 0.0, 0.0),
                                                  child: Icon(
                                                    FFIcons.kcheckVerified0w12,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .accent4,
                                                    size: 20.0,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          FFButtonWidget(
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'ACCOUNT1_PAGE_Button_p8iqd66v_ON_TAP');
                                              logFirebaseEvent(
                                                  'Button_bottom_sheet');
                                              await showModalBottomSheet(
                                                isScrollControlled: true,
                                                backgroundColor:
                                                    Colors.transparent,
                                                barrierColor:
                                                    FlutterFlowTheme.of(context)
                                                        .barierColor,
                                                context: context,
                                                builder: (context) {
                                                  return GestureDetector(
                                                    onTap: () {
                                                      FocusScope.of(context)
                                                          .unfocus();
                                                      FocusManager
                                                          .instance.primaryFocus
                                                          ?.unfocus();
                                                    },
                                                    child: Padding(
                                                      padding: MediaQuery
                                                          .viewInsetsOf(
                                                              context),
                                                      child:
                                                          ZShareYourMoodWidget(),
                                                    ),
                                                  );
                                                },
                                              ).then((value) =>
                                                  safeSetState(() {}));
                                            },
                                            text: valueOrDefault<String>(
                                              FFAppState().SelectedShareMyMood,
                                              '+ Share your mood',
                                            ),
                                            options: FFButtonOptions(
                                              height: 40.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .background4,
                                              textStyle: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    font: GoogleFonts.dmSans(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelMedium
                                                            .fontStyle,
                                                  ),
                                              elevation: 0.0,
                                              borderRadius:
                                                  BorderRadius.circular(50.0),
                                            ),
                                            showLoadingIndicator: false,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  20.0, 25.0, 20.0, 20.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: 120.0,
                                      height: 80.0,
                                      child: custom_widgets.RippleBuilderWidget(
                                        width: 120.0,
                                        height: 80.0,
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .background4,
                                        hoverColor: Color(0x21FF4931),
                                        rippleColor:
                                            FlutterFlowTheme.of(context)
                                                .secondary,
                                        radiusTopLeft: 15.0,
                                        radiusTopRight: 15.0,
                                        radiusBottomLeft: 15.0,
                                        radiusBottomRight: 15.0,
                                        action: () async {
                                          logFirebaseEvent(
                                              'ACCOUNT1_Container_i41amood_CALLBACK');
                                          logFirebaseEvent(
                                              'RippleBuilderWidget_action_block');
                                          await action_blocks.wait(context);
                                          logFirebaseEvent(
                                              'RippleBuilderWidget_navigate_to');

                                          context.goNamed(
                                            Activity1Widget.routeName,
                                            extra: <String, dynamic>{
                                              kTransitionInfoKey:
                                                  TransitionInfo(
                                                hasTransition: true,
                                                transitionType:
                                                    PageTransitionType.fade,
                                                duration:
                                                    Duration(milliseconds: 0),
                                              ),
                                            },
                                          );
                                        },
                                        builder: () => AccountCard1Widget(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      width: 120.0,
                                      height: 80.0,
                                      child: custom_widgets.RippleBuilderWidget(
                                        width: 120.0,
                                        height: 80.0,
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .background4,
                                        hoverColor: Color(0x26FC991F),
                                        rippleColor: Color(0x26FC991F),
                                        radiusTopLeft: 15.0,
                                        radiusTopRight: 15.0,
                                        radiusBottomLeft: 15.0,
                                        radiusBottomRight: 15.0,
                                        action: () async {
                                          logFirebaseEvent(
                                              'ACCOUNT1_Container_6rai47hz_CALLBACK');
                                          logFirebaseEvent(
                                              'RippleBuilderWidget_action_block');
                                          await action_blocks.wait(context);
                                          logFirebaseEvent(
                                              'RippleBuilderWidget_bottom_sheet');
                                          await showModalBottomSheet(
                                            isScrollControlled: true,
                                            backgroundColor: Colors.transparent,
                                            barrierColor:
                                                FlutterFlowTheme.of(context)
                                                    .barierColor,
                                            enableDrag: false,
                                            context: context,
                                            builder: (context) {
                                              return GestureDetector(
                                                onTap: () {
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                  FocusManager
                                                      .instance.primaryFocus
                                                      ?.unfocus();
                                                },
                                                child: Padding(
                                                  padding:
                                                      MediaQuery.viewInsetsOf(
                                                          context),
                                                  child:
                                                      ZCompleteProfileWidget(),
                                                ),
                                              );
                                            },
                                          ).then(
                                              (value) => safeSetState(() {}));
                                        },
                                        builder: () => AccountCard2Widget(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      width: 120.0,
                                      height: 80.0,
                                      child: custom_widgets.RippleBuilderWidget(
                                        width: 120.0,
                                        height: 80.0,
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .background4,
                                        hoverColor: Color(0x244CAE52),
                                        rippleColor: Color(0x244CAE52),
                                        radiusTopLeft: 15.0,
                                        radiusTopRight: 15.0,
                                        radiusBottomLeft: 15.0,
                                        radiusBottomRight: 15.0,
                                        action: () async {
                                          logFirebaseEvent(
                                              'ACCOUNT1_Container_8t3dy76q_CALLBACK');
                                          logFirebaseEvent(
                                              'RippleBuilderWidget_action_block');
                                          await action_blocks.wait(context);
                                          logFirebaseEvent(
                                              'RippleBuilderWidget_bottom_sheet');
                                          await showModalBottomSheet(
                                            isScrollControlled: true,
                                            backgroundColor: Colors.transparent,
                                            barrierColor:
                                                FlutterFlowTheme.of(context)
                                                    .barierColor,
                                            enableDrag: false,
                                            context: context,
                                            builder: (context) {
                                              return GestureDetector(
                                                onTap: () {
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                  FocusManager
                                                      .instance.primaryFocus
                                                      ?.unfocus();
                                                },
                                                child: Padding(
                                                  padding:
                                                      MediaQuery.viewInsetsOf(
                                                          context),
                                                  child:
                                                      BoostPopularityWidget(),
                                                ),
                                              );
                                            },
                                          ).then(
                                              (value) => safeSetState(() {}));
                                        },
                                        builder: () => AccountCard3Widget(),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 10.0)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        height: 300.0,
                        child: custom_widgets.RippleBuilderWidget(
                          width: double.infinity,
                          height: 300.0,
                          backgroundColor: FlutterFlowTheme.of(context).primary,
                          hoverColor: FlutterFlowTheme.of(context).rippleHover,
                          rippleColor: FlutterFlowTheme.of(context).rippleColor,
                          radiusTopLeft: 20.0,
                          radiusTopRight: 20.0,
                          radiusBottomLeft: 20.0,
                          radiusBottomRight: 20.0,
                          action: () async {
                            logFirebaseEvent(
                                'ACCOUNT1_Container_0dadbux2_CALLBACK');
                            logFirebaseEvent(
                                'RippleBuilderWidget_update_app_state');
                            FFAppState().SelectedSegment = 1;
                            safeSetState(() {});
                            logFirebaseEvent(
                                'RippleBuilderWidget_action_block');
                            await action_blocks.wait(context);
                            logFirebaseEvent(
                                'RippleBuilderWidget_bottom_sheet');
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              barrierColor:
                                  FlutterFlowTheme.of(context).barierColor,
                              enableDrag: false,
                              context: context,
                              builder: (context) {
                                return GestureDetector(
                                  onTap: () {
                                    FocusScope.of(context).unfocus();
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  },
                                  child: Padding(
                                    padding: MediaQuery.viewInsetsOf(context),
                                    child: PremiumBannerWidget(
                                      fromGold: false,
                                    ),
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          },
                          builder: () => ZLimitedOfferCardWidget(),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        height: 70.0,
                        child: custom_widgets.RippleBuilderWidget(
                          width: double.infinity,
                          height: 70.0,
                          backgroundColor:
                              FlutterFlowTheme.of(context).background3,
                          hoverColor: FlutterFlowTheme.of(context).rippleHover,
                          rippleColor: FlutterFlowTheme.of(context).rippleColor,
                          radiusTopLeft: 12.0,
                          radiusTopRight: 12.0,
                          radiusBottomLeft: 12.0,
                          radiusBottomRight: 12.0,
                          action: () async {
                            logFirebaseEvent(
                                'ACCOUNT1_Container_440fypnn_CALLBACK');
                            logFirebaseEvent(
                                'RippleBuilderWidget_update_app_state');
                            FFAppState().SelectedSegment = 2;
                            safeSetState(() {});
                            logFirebaseEvent(
                                'RippleBuilderWidget_action_block');
                            await action_blocks.wait(context);
                            logFirebaseEvent(
                                'RippleBuilderWidget_bottom_sheet');
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              barrierColor:
                                  FlutterFlowTheme.of(context).barierColor,
                              enableDrag: false,
                              context: context,
                              builder: (context) {
                                return GestureDetector(
                                  onTap: () {
                                    FocusScope.of(context).unfocus();
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  },
                                  child: Padding(
                                    padding: MediaQuery.viewInsetsOf(context),
                                    child: PremiumBannerWidget(
                                      fromGold: true,
                                    ),
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          },
                          builder: () => ZAccountCard2Widget(),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        height: 70.0,
                        child: custom_widgets.RippleBuilderWidget(
                          width: double.infinity,
                          height: 70.0,
                          backgroundColor:
                              FlutterFlowTheme.of(context).background3,
                          hoverColor: FlutterFlowTheme.of(context).rippleHover,
                          rippleColor: FlutterFlowTheme.of(context).rippleColor,
                          radiusTopLeft: 12.0,
                          radiusTopRight: 12.0,
                          radiusBottomLeft: 12.0,
                          radiusBottomRight: 12.0,
                          action: () async {
                            logFirebaseEvent(
                                'ACCOUNT1_Container_mnerk7ed_CALLBACK');
                            logFirebaseEvent(
                                'RippleBuilderWidget_action_block');
                            await action_blocks.wait(context);
                            logFirebaseEvent(
                                'RippleBuilderWidget_bottom_sheet');
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              barrierColor:
                                  FlutterFlowTheme.of(context).barierColor,
                              enableDrag: false,
                              context: context,
                              builder: (context) {
                                return GestureDetector(
                                  onTap: () {
                                    FocusScope.of(context).unfocus();
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  },
                                  child: Padding(
                                    padding: MediaQuery.viewInsetsOf(context),
                                    child: VIPBannerWidget(),
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          },
                          builder: () => ZAccountCard3Widget(),
                        ),
                      ),
                    ),
                  ].addToEnd(SizedBox(height: 15.0)),
                ),
              ),
            ),
            wrapWithModel(
              model: _model.zNavbar1Model,
              updateCallback: () => safeSetState(() {}),
              child: ZNavbar1Widget(
                page: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
