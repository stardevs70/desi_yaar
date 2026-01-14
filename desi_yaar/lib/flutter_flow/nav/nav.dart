import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? Home1Widget() : AccountsWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? Home1Widget() : AccountsWidget(),
        ),
        FFRoute(
          name: AccountsWidget.routeName,
          path: AccountsWidget.routePath,
          builder: (context, params) => AccountsWidget(),
        ),
        FFRoute(
          name: WalkthroughWidget.routeName,
          path: WalkthroughWidget.routePath,
          builder: (context, params) => WalkthroughWidget(),
        ),
        FFRoute(
          name: SignupWidget.routeName,
          path: SignupWidget.routePath,
          builder: (context, params) => SignupWidget(),
        ),
        FFRoute(
          name: CreateProfile1Widget.routeName,
          path: CreateProfile1Widget.routePath,
          requireAuth: true,
          builder: (context, params) => CreateProfile1Widget(
            userName: params.getParam(
              'userName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ProfileEditWidget.routeName,
          path: ProfileEditWidget.routePath,
          builder: (context, params) => ProfileEditWidget(),
        ),
        FFRoute(
          name: SettingsWidget.routeName,
          path: SettingsWidget.routePath,
          builder: (context, params) => SettingsWidget(),
        ),
        FFRoute(
          name: NotificationSettingsWidget.routeName,
          path: NotificationSettingsWidget.routePath,
          builder: (context, params) => NotificationSettingsWidget(),
        ),
        FFRoute(
          name: FaqWidget.routeName,
          path: FaqWidget.routePath,
          builder: (context, params) => FaqWidget(),
        ),
        FFRoute(
          name: ContactUsWidget.routeName,
          path: ContactUsWidget.routePath,
          builder: (context, params) => ContactUsWidget(),
        ),
        FFRoute(
          name: PrivacyPolicyWidget.routeName,
          path: PrivacyPolicyWidget.routePath,
          builder: (context, params) => PrivacyPolicyWidget(),
        ),
        FFRoute(
          name: SingleChatWidget.routeName,
          path: SingleChatWidget.routePath,
          builder: (context, params) => SingleChatWidget(
            data: params.getParam(
              'data',
              ParamType.DataStruct,
              isList: false,
              structBuilder: MatchesStruct.fromSerializableMap,
            ),
          ),
        ),
        FFRoute(
          name: CreateProfile2Widget.routeName,
          path: CreateProfile2Widget.routePath,
          builder: (context, params) => CreateProfile2Widget(),
        ),
        FFRoute(
          name: CreateProfileBanner1Widget.routeName,
          path: CreateProfileBanner1Widget.routePath,
          builder: (context, params) => CreateProfileBanner1Widget(),
        ),
        FFRoute(
          name: CreateProfile3Widget.routeName,
          path: CreateProfile3Widget.routePath,
          builder: (context, params) => CreateProfile3Widget(),
        ),
        FFRoute(
          name: CreateProfileBanner2Widget.routeName,
          path: CreateProfileBanner2Widget.routePath,
          builder: (context, params) => CreateProfileBanner2Widget(),
        ),
        FFRoute(
          name: CreateProfile4Widget.routeName,
          path: CreateProfile4Widget.routePath,
          builder: (context, params) => CreateProfile4Widget(),
        ),
        FFRoute(
          name: CreateProfileBanner3Widget.routeName,
          path: CreateProfileBanner3Widget.routePath,
          builder: (context, params) => CreateProfileBanner3Widget(),
        ),
        FFRoute(
          name: CreateProfileFinishWidget.routeName,
          path: CreateProfileFinishWidget.routePath,
          builder: (context, params) => CreateProfileFinishWidget(),
        ),
        FFRoute(
          name: CreateProfileFinish2Widget.routeName,
          path: CreateProfileFinish2Widget.routePath,
          builder: (context, params) => CreateProfileFinish2Widget(),
        ),
        FFRoute(
          name: Home1Widget.routeName,
          path: Home1Widget.routePath,
          builder: (context, params) => Home1Widget(
            fromRegister: params.getParam(
              'fromRegister',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: Chats1Widget.routeName,
          path: Chats1Widget.routePath,
          builder: (context, params) => Chats1Widget(),
        ),
        FFRoute(
          name: Soulmates1Widget.routeName,
          path: Soulmates1Widget.routePath,
          builder: (context, params) => Soulmates1Widget(),
        ),
        FFRoute(
          name: Activity1Widget.routeName,
          path: Activity1Widget.routePath,
          builder: (context, params) => Activity1Widget(),
        ),
        FFRoute(
          name: Account1Widget.routeName,
          path: Account1Widget.routePath,
          builder: (context, params) => Account1Widget(),
        ),
        FFRoute(
          name: NotificationsWidget.routeName,
          path: NotificationsWidget.routePath,
          builder: (context, params) => NotificationsWidget(),
        ),
        FFRoute(
          name: GenderSelectWidget.routeName,
          path: GenderSelectWidget.routePath,
          builder: (context, params) => GenderSelectWidget(),
        ),
        FFRoute(
          name: AgeSelectWidget.routeName,
          path: AgeSelectWidget.routePath,
          builder: (context, params) => AgeSelectWidget(),
        ),
        FFRoute(
          name: ImHereForWidget.routeName,
          path: ImHereForWidget.routePath,
          builder: (context, params) => ImHereForWidget(),
        ),
        FFRoute(
          name: DrinkingWidget.routeName,
          path: DrinkingWidget.routePath,
          builder: (context, params) => DrinkingWidget(),
        ),
        FFRoute(
          name: SmokingWidget.routeName,
          path: SmokingWidget.routePath,
          builder: (context, params) => SmokingWidget(),
        ),
        FFRoute(
          name: LanguageWidget.routeName,
          path: LanguageWidget.routePath,
          builder: (context, params) => LanguageWidget(),
        ),
        FFRoute(
          name: SafetyCenterWidget.routeName,
          path: SafetyCenterWidget.routePath,
          builder: (context, params) => SafetyCenterWidget(),
        ),
        FFRoute(
          name: SafetySingleWidget.routeName,
          path: SafetySingleWidget.routePath,
          builder: (context, params) => SafetySingleWidget(),
        ),
        FFRoute(
          name: BlockedProfilesWidget.routeName,
          path: BlockedProfilesWidget.routePath,
          builder: (context, params) => BlockedProfilesWidget(),
        ),
        FFRoute(
          name: TermsOfServiceWidget.routeName,
          path: TermsOfServiceWidget.routePath,
          builder: (context, params) => TermsOfServiceWidget(),
        ),
        FFRoute(
          name: ProfileEdit1Widget.routeName,
          path: ProfileEdit1Widget.routePath,
          builder: (context, params) => ProfileEdit1Widget(),
        ),
        FFRoute(
          name: ProfileEdit2Widget.routeName,
          path: ProfileEdit2Widget.routePath,
          builder: (context, params) => ProfileEdit2Widget(),
        ),
        FFRoute(
          name: ProfileEdit3Widget.routeName,
          path: ProfileEdit3Widget.routePath,
          builder: (context, params) => ProfileEdit3Widget(),
        ),
        FFRoute(
          name: ProfileEdit4Widget.routeName,
          path: ProfileEdit4Widget.routePath,
          builder: (context, params) => ProfileEdit4Widget(),
        ),
        FFRoute(
          name: ProfileEdit5Widget.routeName,
          path: ProfileEdit5Widget.routePath,
          builder: (context, params) => ProfileEdit5Widget(),
        ),
        FFRoute(
          name: ProfileEdit6Widget.routeName,
          path: ProfileEdit6Widget.routePath,
          builder: (context, params) => ProfileEdit6Widget(),
        ),
        FFRoute(
          name: ProfileEdit7Widget.routeName,
          path: ProfileEdit7Widget.routePath,
          builder: (context, params) => ProfileEdit7Widget(),
        ),
        FFRoute(
          name: ProfileEdit8Widget.routeName,
          path: ProfileEdit8Widget.routePath,
          builder: (context, params) => ProfileEdit8Widget(),
        ),
        FFRoute(
          name: ProfileEdit9Widget.routeName,
          path: ProfileEdit9Widget.routePath,
          builder: (context, params) => ProfileEdit9Widget(),
        ),
        FFRoute(
          name: ProfileEditGeneral1Widget.routeName,
          path: ProfileEditGeneral1Widget.routePath,
          builder: (context, params) => ProfileEditGeneral1Widget(),
        ),
        FFRoute(
          name: ProfileEditGeneral2Widget.routeName,
          path: ProfileEditGeneral2Widget.routePath,
          builder: (context, params) => ProfileEditGeneral2Widget(),
        ),
        FFRoute(
          name: ProfileEditGeneral3Widget.routeName,
          path: ProfileEditGeneral3Widget.routePath,
          builder: (context, params) => ProfileEditGeneral3Widget(),
        ),
        FFRoute(
          name: ProfileEditGeneral4Widget.routeName,
          path: ProfileEditGeneral4Widget.routePath,
          builder: (context, params) => ProfileEditGeneral4Widget(),
        ),
        FFRoute(
          name: ProfilePreviewWidget.routeName,
          path: ProfilePreviewWidget.routePath,
          builder: (context, params) => ProfilePreviewWidget(),
        ),
        FFRoute(
          name: RequestChatWidget.routeName,
          path: RequestChatWidget.routePath,
          builder: (context, params) => RequestChatWidget(
            data: params.getParam(
              'data',
              ParamType.DataStruct,
              isList: false,
              structBuilder: MatchesStruct.fromSerializableMap,
            ),
          ),
        ),
        FFRoute(
          name: SingleMatchWidget.routeName,
          path: SingleMatchWidget.routePath,
          builder: (context, params) => SingleMatchWidget(
            data: params.getParam(
              'data',
              ParamType.DataStruct,
              isList: false,
              structBuilder: MatchesStruct.fromSerializableMap,
            ),
          ),
        ),
        FFRoute(
          name: RegisterwitphoneWidget.routeName,
          path: RegisterwitphoneWidget.routePath,
          builder: (context, params) => RegisterwitphoneWidget(),
        ),
        FFRoute(
          name: OTPverificationsWidget.routeName,
          path: OTPverificationsWidget.routePath,
          builder: (context, params) => OTPverificationsWidget(),
        ),
        FFRoute(
          name: EmailsignInWidget.routeName,
          path: EmailsignInWidget.routePath,
          builder: (context, params) => EmailsignInWidget(),
        ),
        FFRoute(
          name: PhoneSignInWidget.routeName,
          path: PhoneSignInWidget.routePath,
          builder: (context, params) => PhoneSignInWidget(),
        ),
        FFRoute(
          name: OTPverificationsCopyWidget.routeName,
          path: OTPverificationsCopyWidget.routePath,
          builder: (context, params) => OTPverificationsCopyWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/accounts';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/DesiYaar_(2)_(1).gif',
                    fit: BoxFit.cover,
                  ),
                )
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
