import 'dart:async';
import 'dart:convert';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../index.dart';
import '../../main.dart';

final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.transparent,
          child: Image.asset(
            'assets/images/DesiYaar_(2)_(1).gif',
            fit: BoxFit.cover,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'Accounts': ParameterData.none(),
  'Walkthrough': ParameterData.none(),
  'Signup': ParameterData.none(),
  'CreateProfile1': (data) async => ParameterData(
        allParams: {
          'userName': getParameter<String>(data, 'userName'),
        },
      ),
  'ProfileEdit': ParameterData.none(),
  'Settings': ParameterData.none(),
  'NotificationSettings': ParameterData.none(),
  'FAQ': ParameterData.none(),
  'ContactUs': ParameterData.none(),
  'PrivacyPolicy': ParameterData.none(),
  'SingleChat': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'CreateProfile2': ParameterData.none(),
  'CreateProfileBanner1': ParameterData.none(),
  'CreateProfile3': ParameterData.none(),
  'CreateProfileBanner2': ParameterData.none(),
  'CreateProfile4': ParameterData.none(),
  'CreateProfileBanner3': ParameterData.none(),
  'CreateProfileFinish': ParameterData.none(),
  'CreateProfileFinish2': ParameterData.none(),
  'Home1': (data) async => ParameterData(
        allParams: {
          'fromRegister': getParameter<bool>(data, 'fromRegister'),
        },
      ),
  'Chats1': ParameterData.none(),
  'Soulmates1': ParameterData.none(),
  'Activity1': ParameterData.none(),
  'Account1': ParameterData.none(),
  'Notifications': ParameterData.none(),
  'GenderSelect': ParameterData.none(),
  'AgeSelect': ParameterData.none(),
  'ImHereFor': ParameterData.none(),
  'Drinking': ParameterData.none(),
  'Smoking': ParameterData.none(),
  'Language': ParameterData.none(),
  'SafetyCenter': ParameterData.none(),
  'SafetySingle': ParameterData.none(),
  'BlockedProfiles': ParameterData.none(),
  'TermsOfService': ParameterData.none(),
  'ProfileEdit1': ParameterData.none(),
  'ProfileEdit2': ParameterData.none(),
  'ProfileEdit3': ParameterData.none(),
  'ProfileEdit4': ParameterData.none(),
  'ProfileEdit5': ParameterData.none(),
  'ProfileEdit6': ParameterData.none(),
  'ProfileEdit7': ParameterData.none(),
  'ProfileEdit8': ParameterData.none(),
  'ProfileEdit9': ParameterData.none(),
  'ProfileEditGeneral1': ParameterData.none(),
  'ProfileEditGeneral2': ParameterData.none(),
  'ProfileEditGeneral3': ParameterData.none(),
  'ProfileEditGeneral4': ParameterData.none(),
  'ProfilePreview': ParameterData.none(),
  'RequestChat': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'SingleMatch': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'Registerwitphone': ParameterData.none(),
  'OTPverifications': ParameterData.none(),
  'emailsignIn': ParameterData.none(),
  'PhoneSignIn': ParameterData.none(),
  'OTPverificationsCopy': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
