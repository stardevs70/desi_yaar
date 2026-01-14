import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'hi'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? hiText = '',
  }) =>
      [enText, hiText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Accounts
  {
    'w0xcajwh': {
      'en': 'Desi boys, Desi girls\n-Desi friends-\nDesi swag',
      'hi': '',
    },
    'yydq1k9e': {
      'en': 'Continue with Phone',
      'hi': '',
    },
    'zqr5ltem': {
      'en': 'Continue with Email',
      'hi': 'ईमेल जारी रखें',
    },
    'tagfz30q': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Walkthrough
  {
    't5rh3ykf': {
      'en': 'Find Your Perfect Match or New Friends',
      'hi': 'अपना देसीयार खोजे',
    },
    'hdrnw6pe': {
      'en':
          'Quickly discover people who share your interests, whether you’re looking for romance or just someone to hang out with.',
      'hi':
          'जल्दी से उन लोगों को खोजें जिनकी रुचियां आपसे मिलती हैं, चाहे आप रोमांस की तलाश में हों या सिर्फ घूमने के लिए किसी की तलाश में हों।',
    },
    '6462ts1w': {
      'en': 'Secure & Private Chat',
      'hi': '',
    },
    '4c9w9lru': {
      'en':
          'All your conversations are protected with end-to-end encryption, so you can message freely and safely.',
      'hi': '',
    },
    'rpma3r29': {
      'en': 'Upgrade to Premium',
      'hi': '',
    },
    'x74ypkgz': {
      'en':
          'Unlock exclusive perks like unlimited swipes, advanced filters, and ad-free browsing to level up your experience.',
      'hi': '',
    },
    'htjyiezp': {
      'en': 'Boost Your Likes',
      'hi': '',
    },
    'snfk6fhl': {
      'en':
          'Stand out in the crowd, use our Boost feature to get more profile views and rack up more likes in no time.',
      'hi': '',
    },
    '3ohfkj8l': {
      'en': 'Skip',
      'hi': '',
    },
    '1m3q2oyh': {
      'en': 'Continue',
      'hi': '',
    },
    '7xmzqnqx': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Signup
  {
    '8xpgmpco': {
      'en': 'Create Account',
      'hi': '',
    },
    'qk8wtcj3': {
      'en': 'Email',
      'hi': '',
    },
    'pu8z5de9': {
      'en': '',
      'hi': '',
    },
    'no5gcem3': {
      'en': 'Email',
      'hi': '',
    },
    'iycelvej': {
      'en': 'info@gmail.com',
      'hi': '',
    },
    '30cxq1bg': {
      'en': 'Password',
      'hi': '',
    },
    '0lve30tk': {
      'en': '',
      'hi': '',
    },
    'mof9tp5a': {
      'en': 'Email',
      'hi': '',
    },
    'qs88rz8i': {
      'en': '11111111',
      'hi': '',
    },
    'h5ujdkxk': {
      'en': 'Confirm Password',
      'hi': '',
    },
    'jzxm08nf': {
      'en': '',
      'hi': '',
    },
    'op20v5jk': {
      'en': 'Email',
      'hi': '',
    },
    'ctevivsc': {
      'en': '11111111',
      'hi': '',
    },
    'kkecfn1r': {
      'en': 'Remember me',
      'hi': '',
    },
    'u1wlufx9': {
      'en': 'Create Account',
      'hi': 'खाता बनाएं',
    },
    '1cjcruhe': {
      'en': 'Home',
      'hi': '',
    },
  },
  // CreateProfile1
  {
    '6ziq2d36': {
      'en': '',
      'hi': '',
    },
    'xfxvu8l9': {
      'en': '',
      'hi': '',
    },
    'u9yxrss2': {
      'en': '',
      'hi': '',
    },
    'jyq95hsx': {
      'en': '',
      'hi': '',
    },
    'io2k58mu': {
      'en': 'Who are you?\nAnd who do you want to be friends with?',
      'hi': 'आप कौन हैं?\nऔर किससे दोस्ती करना चाहते हैं?',
    },
    '31w4tibi': {
      'en': 'You are..',
      'hi': '',
    },
    '10lnkmfg': {
      'en': 'Who do you want to meet?',
      'hi': 'आप किससे मिलना चाहते हैं?',
    },
    'gxs635z1': {
      'en': 'You can always change who you want to meet',
      'hi': '',
    },
    '270akfxp': {
      'en': 'Does your partner\'s Zodiac sign matter?',
      'hi': '',
    },
    '40wc2hor': {
      'en':
          'About a third of online dating users consider Zodiac signs important.',
      'hi': '',
    },
    '3zbq5w9d': {
      'en': '❌',
      'hi': '',
    },
    '5mynnf6d': {
      'en': 'No',
      'hi': '',
    },
    'ah2zyg64': {
      'en': '✅',
      'hi': '',
    },
    'eqme7tca': {
      'en': 'Yes',
      'hi': '',
    },
    'vibnhpgf': {
      'en': 'Do food preferences matter to you?',
      'hi': '',
    },
    'eac4h99x': {
      'en': 'For instance, consider if your partner is vegan or a meat-lover.',
      'hi': '',
    },
    'f600aqq4': {
      'en': '❌',
      'hi': '',
    },
    'gluwe18t': {
      'en': 'No',
      'hi': '',
    },
    'x5w2w2f5': {
      'en': '✅',
      'hi': '',
    },
    'pm1a8e6g': {
      'en': 'Yes',
      'hi': '',
    },
    'nl6x6d7i': {
      'en': 'Your first name',
      'hi': '',
    },
    't07hq2e6': {
      'en':
          'It will be displayed on your profile and you will not be able to change it later',
      'hi': '',
    },
    '1me3m2ok': {
      'en': '',
      'hi': '',
    },
    'upyuv63i': {
      'en': 'Fist name',
      'hi': '',
    },
    '1y848try': {
      'en': '',
      'hi': '',
    },
    '3p6aju3s': {
      'en': 'How old are you',
      'hi': '',
    },
    'scgjsbxx': {
      'en':
          'It will be displayed on your profile and you will not be able to change it later',
      'hi': '',
    },
    'x6t3pw8o': {
      'en': 'Continue',
      'hi': '',
    },
    't59on1u5': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit
  {
    'r4nki303': {
      'en': 'Profile edit',
      'hi': '',
    },
    '7jp2zfbk': {
      'en': 'Preview',
      'hi': '',
    },
    'mxqrmbm9': {
      'en': 'Basic information',
      'hi': '',
    },
    'sza3q2fq': {
      'en': 'Primary information',
      'hi': '',
    },
    'bhr8xy68': {
      'en': 'Interests',
      'hi': '',
    },
    'mu0jpdxm': {
      'en': 'General information',
      'hi': '',
    },
    'cqksyait': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Settings
  {
    'c4ps3czk': {
      'en': 'Settings',
      'hi': '',
    },
    'xgltyopv': {
      'en': 'Subscriptions',
      'hi': '',
    },
    '2eupuiu0': {
      'en': 'Dating preferences',
      'hi': '',
    },
    'woa8wmm3': {
      'en': 'Advanced filters',
      'hi': '',
    },
    'f1x3k350': {
      'en': 'App settings',
      'hi': '',
    },
    'zpazfuhr': {
      'en': 'Safety',
      'hi': '',
    },
    'eh583i4u': {
      'en': 'Visibility',
      'hi': '',
    },
    'bmbwded3': {
      'en': 'Information and Support',
      'hi': '',
    },
    'heupa3pg': {
      'en': 'Log out',
      'hi': '',
    },
    'szu8pmyl': {
      'en': 'Amora App v.1.4.8',
      'hi': '',
    },
    '2i085jme': {
      'en': 'Home',
      'hi': '',
    },
  },
  // NotificationSettings
  {
    'xxs133fi': {
      'en': 'Notification on',
      'hi': '',
    },
    '8daxbmnk': {
      'en': 'Marketing Notifications',
      'hi': '',
    },
    'csbfcgkh': {
      'en': 'Online Status Notifications',
      'hi': '',
    },
    'b83e5kkw': {
      'en':
          'Notify followers when you\'re online and get notified when those you follow come online.',
      'hi': '',
    },
    'v3566uf9': {
      'en': 'New Followers Notifications',
      'hi': '',
    },
    '1dfq5g5y': {
      'en': 'Notifications',
      'hi': '',
    },
    'skayej6z': {
      'en': 'Home',
      'hi': '',
    },
  },
  // FAQ
  {
    'c5z6q4hr': {
      'en': 'How can we help?',
      'hi': '',
    },
    'vw3ns15n': {
      'en': '',
      'hi': '',
    },
    'mo9oe28r': {
      'en': 'Search',
      'hi': '',
    },
    'ukr9bjfw': {
      'en':
          'Desiyaar is a dating app designed to help you meet new people, make meaningful connections, and find potential matches based on your interests and preferrences.',
      'hi': '',
    },
    'vdfyj5ug': {
      'en': 'FAQ',
      'hi': '',
    },
    '4wilficd': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ContactUs
  {
    'bdq6mero': {
      'en': 'Website',
      'hi': '',
    },
    '41t1d1wp': {
      'en': 'Customer Support',
      'hi': '',
    },
    'bulaowwh': {
      'en': 'Telegram',
      'hi': '',
    },
    '01qjp3k2': {
      'en': 'Facebook',
      'hi': '',
    },
    'greruxj0': {
      'en': 'Contact us',
      'hi': '',
    },
    'gc9hjkpb': {
      'en': 'Home',
      'hi': '',
    },
  },
  // PrivacyPolicy
  {
    'j22lb520': {
      'en':
          'Welcome to DesiYaar. \n\nYour privacy is important to us. This Privacy Policy explains how we collect, use, share, and protect your personal information when you use our mobile application (“App”).\n\n2. Information We Collect\n\nAccount Information: When you sign up, we may collect your name, email address, and other basic profile details.\n\nUsage Data: We automatically collect data about how you interact with the App (e.g., screens viewed, buttons tapped, time spent in the App).\n\nDevice Information: We gather technical details such as device model, operating system version, unique device identifiers, and network information.\n\nOptional Content: If you choose to upload photos, messages, or other content, we store that content to provide the App’s features.\n\n3. How We Use Your Information\n\nTo Provide and Improve the App: We use your data to deliver features, personalize your experience, and fix bugs.\n\nCommunications: We may send you transactional messages (e.g., password resets) and, with your permission, promotional updates.\n\nAnalytics: We analyze usage patterns to understand user behavior and improve our service.\n\nSecurity & Fraud Prevention: We monitor for suspicious activity to keep your account and data safe.\n\n4. Information Sharing and Disclosure\n\nWith Your Consent: We may share information when you explicitly direct us to (e.g., connecting to third-party services).\n\nService Providers: We engage trusted partners (hosting, analytics, customer support) who have access only to the data they need to perform their functions.\n\nLegal Compliance: We may disclose information if required by law or to protect the rights, safety, or property of Amora, our users, or others.\n\n5. Your Choices\n\nAccount Settings: You can update or delete your profile information at any time.\n\nOpt-Out: You may opt out of promotional emails by following the unsubscribe link in those messages.\n\nPermissions: You control device permissions (e.g., camera, location) through your device’s settings.',
      'hi': '',
    },
    'r8xw2sy0': {
      'en': 'Privacy Policy',
      'hi': '',
    },
    'h5s6nawe': {
      'en': 'Home',
      'hi': '',
    },
  },
  // SingleChat
  {
    '6aqp762u': {
      'en': 'Online 3 minutes ago',
      'hi': '',
    },
    '62uz9zuj': {
      'en': '09:41',
      'hi': '',
    },
    'qicjtkiy': {
      'en': 'Hey Andrew, morning! I’m doing great, thanks for asking.',
      'hi': '',
    },
    '94j9rp00': {
      'en': '09:49',
      'hi': '',
    },
    'ephabqoy': {
      'en':
          'I want to invite you to dinner tomorrow night at 7 at Starbelly Restaurant 🍽',
      'hi': '',
    },
    'm6vhnm20': {
      'en': '09:54',
      'hi': '',
    },
    '6uyq3f9r': {
      'en': '09:55',
      'hi': '',
    },
    'r5nhtgvj': {
      'en': '',
      'hi': '',
    },
    'eiauyaew': {
      'en': 'Type a message',
      'hi': '',
    },
    'sf8kbe29': {
      'en': 'Home',
      'hi': '',
    },
  },
  // CreateProfile2
  {
    'gaclotb3': {
      'en': '🥰',
      'hi': '',
    },
    'a9yzvokj': {
      'en': 'what do you want?',
      'hi': 'आप क्या चाहते हैं?',
    },
    'iipzvsv9': {
      'en': '❤️',
      'hi': '',
    },
    'nu55py8b': {
      'en': 'What\'s your relationship status?',
      'hi': '',
    },
    'ror3ufv3': {
      'en': '🎯',
      'hi': '',
    },
    '8hm6nxl2': {
      'en': 'What\'s your dating goal?',
      'hi': '',
    },
    'lai65a1i': {
      'en': 'What\'s your preffered age for the matches?',
      'hi': '',
    },
    '8i14o8un': {
      'en': 'Slide to choose',
      'hi': '',
    },
    'mpbeiyli': {
      'en': 'How tall are you?',
      'hi': '',
    },
    'c6trrccu': {
      'en': 'You can change or delete your answer at any time.',
      'hi': '',
    },
    'kieg9prd': {
      'en': 'Continue',
      'hi': '',
    },
    'ts2bifix': {
      'en': '',
      'hi': '',
    },
    'l8pnvqdb': {
      'en': '',
      'hi': '',
    },
    'xco1qtb2': {
      'en': '',
      'hi': '',
    },
    'udmcpx8z': {
      'en': '',
      'hi': '',
    },
    '674jq9ea': {
      'en': 'Home',
      'hi': '',
    },
  },
  // CreateProfileBanner1
  {
    'e8kvi48b': {
      'en': 'Home',
      'hi': '',
    },
  },
  // CreateProfile3
  {
    'bodjdcvm': {
      'en': 'Add your 2 favorite photos',
      'hi': 'अपनी 2 पसंदीदा फ़ोटो जोड़ें',
    },
    'lknieyku': {
      'en':
          'Select photos that express your personality and show you doing things you love.',
      'hi':
          'Select photos that express your personality and show you doing things you love',
    },
    'tzml8mo5': {
      'en': 'Our advice for selecting photos',
      'hi': '',
    },
    'sw3bzj3t': {
      'en': '🌐',
      'hi': '',
    },
    '2n2fy6bm': {
      'en': 'What languages can you speak?',
      'hi': '',
    },
    'q0a5ntb8': {
      'en': '👨‍🦰',
      'hi': '',
    },
    'yaob80ge': {
      'en': 'What\'s your ethnicity?',
      'hi': '',
    },
    'p5fmf3hw': {
      'en': 'Continue',
      'hi': '',
    },
    '8rqculqz': {
      'en': '',
      'hi': '',
    },
    'be11akds': {
      'en': '',
      'hi': '',
    },
    'p7zyejz4': {
      'en': '',
      'hi': '',
    },
    's00x39my': {
      'en': '',
      'hi': '',
    },
    'qt93j5xn': {
      'en': 'Home',
      'hi': '',
    },
  },
  // CreateProfileBanner2
  {
    'njz952ee': {
      'en': 'Home',
      'hi': '',
    },
  },
  // CreateProfile4
  {
    '74phrdzu': {
      'en': '🍷',
      'hi': '',
    },
    'cgxfi9bt': {
      'en': 'Do you drink?',
      'hi': 'क्या आप ड्रिंक करते हैं?',
    },
    'yp77knq0': {
      'en': '🚬',
      'hi': '',
    },
    'y62o59zv': {
      'en': 'Do you smoke?',
      'hi': '',
    },
    '4t9kqtv4': {
      'en': '🧑‍🎓',
      'hi': '',
    },
    '8rft360m': {
      'en': 'What\'s your highest level of education?',
      'hi': '',
    },
    '07rnfi9s': {
      'en': '👨‍💻',
      'hi': '',
    },
    'alueffdr': {
      'en': 'What\'s your career field?',
      'hi': '',
    },
    '3hplsmfe': {
      'en': 'Fing the people you cross paths with',
      'hi': '',
    },
    'ttoa7fcq': {
      'en':
          'Select \"While using the app\" so we can introduce you to your future Crushes.',
      'hi': '',
    },
    '8z835ajc': {
      'en': '',
      'hi': '',
    },
    'xh6dczt2': {
      'en': '',
      'hi': '',
    },
    '9ge0jww6': {
      'en': '',
      'hi': '',
    },
    'znwhvu42': {
      'en': '',
      'hi': '',
    },
    'veeu4yn2': {
      'en': 'Home',
      'hi': '',
    },
  },
  // CreateProfileBanner3
  {
    '48yytary': {
      'en': 'Home',
      'hi': '',
    },
  },
  // CreateProfileFinish
  {
    'u8eoo600': {
      'en': 'You\'re almost there',
      'hi': '',
    },
    'gnvjbnjm': {
      'en': 'Creating your profile',
      'hi': '',
    },
    '77ygwb6g': {
      'en': 'Analyzing your personal info',
      'hi': '',
    },
    'f4c35uf8': {
      'en': 'Searching for suitable women',
      'hi': '',
    },
    '0lic2lrz': {
      'en': 'Home',
      'hi': '',
    },
  },
  // CreateProfileFinish2
  {
    'zvtqs7bv': {
      'en': 'Desi Yaar is eager to meet you!\nLet\'s start a friendship!',
      'hi': 'देसी यार आपसे मिलने को बेताब हैं!\nआइए, दोस्ती शुरू करें!',
    },
    'pndgreda': {
      'en': 'Start chatting',
      'hi': '',
    },
    'zvtj07d7': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Home1
  {
    'nz76ba43': {
      'en': 'DesiYaar',
      'hi': '',
    },
    'ekj2hj4x': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Chats1
  {
    '9y5sj8f8': {
      'en': 'No Sent Likes Yet!',
      'hi': '',
    },
    'sahyl5po': {
      'en':
          'Be active in discovering and liking new people to attract interset to your profile.',
      'hi': '',
    },
    'wwkp1308': {
      'en': 'Discover new people',
      'hi': '',
    },
    'rv3qwugk': {
      'en': 'Chats',
      'hi': '',
    },
    'r6y1diuk': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Soulmates1
  {
    '58urc0jh': {
      'en':
          'Discover the most compatible people, available only in this daily updated list.',
      'hi': '',
    },
    'bn8vsmie': {
      'en': 'See more Soulmates',
      'hi': '',
    },
    'coahs0e8': {
      'en': 'Soulmates',
      'hi': '',
    },
    '15frtadb': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Activity1
  {
    'z8k6wrs7': {
      'en': 'No visitors yet',
      'hi': '',
    },
    'ldukyi5c': {
      'en':
          'Be active in discovering and liking new people to attract interset to your profile.',
      'hi': '',
    },
    'c0kzix5n': {
      'en': 'Discover new people',
      'hi': '',
    },
    'k8tmg9fd': {
      'en': 'Activity',
      'hi': '',
    },
    '2zy1r2zn': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Account1
  {
    'tqwr5atp': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Notifications
  {
    '4ytorfas': {
      'en': 'Notifications',
      'hi': '',
    },
    '6kkqlnqc': {
      'en': 'New match alert!🎉',
      'hi': '',
    },
    'mfnm16yi': {
      'en':
          'You\'ve got a new match waiting to connect with you. Start a conversation!',
      'hi': '',
    },
    'b5ia03cx': {
      'en': '09:35 AM',
      'hi': '',
    },
    'u99jv9kb': {
      'en': 'Home',
      'hi': '',
    },
  },
  // GenderSelect
  {
    '9nbfqkgp': {
      'en': 'Specify your gender and who you want to meet here',
      'hi': '',
    },
    '7ywcsje0': {
      'en': 'Confirm',
      'hi': '',
    },
    'yo2fcrf6': {
      'en': 'Home',
      'hi': '',
    },
  },
  // AgeSelect
  {
    '04f7bhc8': {
      'en': 'What\'s your preffered age for the matches?',
      'hi': '',
    },
    'dgu1x5mq': {
      'en': 'Slide to choose',
      'hi': '',
    },
    '8b1p9ozu': {
      'en': 'Confirm',
      'hi': '',
    },
    '1u9rqf6f': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ImHereFor
  {
    '01jaouyg': {
      'en': 'What\'s your dating goal?',
      'hi': '',
    },
    'hpuiccnb': {
      'en': 'Confirm',
      'hi': '',
    },
    '8zo1ovgs': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Drinking
  {
    'sofwhokd': {
      'en': 'Select the necessary filter for your partner',
      'hi': '',
    },
    'pi1ygvuy': {
      'en': 'Confirm',
      'hi': '',
    },
    'y3xntfaf': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Smoking
  {
    'eoze8exl': {
      'en': 'Select the necessary filter for your partner',
      'hi': '',
    },
    'rw7wyi9h': {
      'en': 'Confirm',
      'hi': '',
    },
    '8r1didh4': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Language
  {
    '7pfcwg5u': {
      'en': 'App Language',
      'hi': '',
    },
    'srld96t0': {
      'en': 'Home',
      'hi': '',
    },
  },
  // SafetyCenter
  {
    'm5kkib8n': {
      'en': 'Safety Center',
      'hi': '',
    },
    '1q6j7r9z': {
      'en': 'Welcome, Alex',
      'hi': '',
    },
    'ej2kpbxa': {
      'en': 'General tips',
      'hi': '',
    },
    'lvqhcu7y': {
      'en': 'Home',
      'hi': '',
    },
  },
  // SafetySingle
  {
    'hrlaw8jz': {
      'en': 'Community Guidelines',
      'hi': '',
    },
    'bvyfwq4n': {
      'en':
          'Our community thrives when everyone feels welcome, safe, and respected. Please keep the following in mind:\n\nBe respectful. Treat others with kindness. Avoid harassment, hate speech, and personal attacks.\n\nStay on topic. Share content that contributes to the discussion. Off-topic spam, self-promotion, and irrelevant links distract from meaningful conversation.\n\nProtect privacy. Do not share personal or sensitive information about yourself or others.\n\nUse appropriate language. Keep conversations family-friendly—no profanity, explicit content, or discriminatory remarks.\n\nFollow the law. Do not post illegal content or encourage unlawful behavior.\n\nReport problems. If you see abusive or harmful content, flag it so moderators can review.\n\nBy following these simple rules, we build a positive, inclusive space where everyone can learn, share, and connect. Thank you for helping our community grow!',
      'hi': '',
    },
    '18x1u4p7': {
      'en': 'Home',
      'hi': '',
    },
  },
  // BlockedProfiles
  {
    'y8rpfavx': {
      'en': 'Blocked profiles',
      'hi': '',
    },
    'p5xc3319': {
      'en': 'There is no one here',
      'hi': '',
    },
    'o86eol3e': {
      'en': 'We hope you wouldn\'t need to add anyone to this list',
      'hi': '',
    },
    '7e4wrkt0': {
      'en': 'Home',
      'hi': '',
    },
  },
  // TermsOfService
  {
    'jrr9409f': {
      'en':
          'Welcome to DesiYaar! \n\nThese Terms of Service (“Terms”) govern your use of our mobile application and related services (collectively, the “Service”). By accessing or using DesiYaar, you agree to be bound by these Terms. If you do not agree, please do not use our Service.\n\n1. Use of the Service\nEligibility. You must be at least 18 years old to use DesiYaar. By registering, you represent that you meet this requirement.\n\nAccount Security. You are responsible for keeping your account credentials confidential and for any activity that occurs under your account.\n\n2. User-Generated Content\nResponsibility. You retain ownership of any content you post but grant DesiYaar a worldwide, royalty-free license to display and distribute it.\n\nProhibited Content. You must not post illegal, abusive, hateful, or infringing content. We reserve the right to remove any content that violates these Terms.\n\n3. Privacy\nYour use of the Service is also governed by our Privacy Policy. Please review it carefully to understand how we collect, use, and share your information.\n\n4. Payment and Purchases\nIf the Service offers paid features, you agree to pay all applicable fees. All purchases are final and non refundable.',
      'hi': '',
    },
    'u7owejzd': {
      'en': 'Terms of Service',
      'hi': '',
    },
    'ta0r0oee': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit1
  {
    'aomgpf77': {
      'en': 'Basic information',
      'hi': '',
    },
    '7ru3g0yg': {
      'en': 'Name',
      'hi': '',
    },
    'noabmd7n': {
      'en': '',
      'hi': '',
    },
    '5vapoqrj': {
      'en': 'Fist name',
      'hi': '',
    },
    '6r1ab4jj': {
      'en': 'Alex',
      'hi': '',
    },
    'oumvs2li': {
      'en': 'Date of birth',
      'hi': '',
    },
    '2ecbawxv': {
      'en': '',
      'hi': '',
    },
    '8sg2o6rj': {
      'en': 'Fist name',
      'hi': '',
    },
    'c3kqdpft': {
      'en': '01/02/1998',
      'hi': '',
    },
    '7awcmbyz': {
      'en': 'Your gender',
      'hi': '',
    },
    'fnupii4t': {
      'en': '',
      'hi': '',
    },
    'qs3nrfft': {
      'en': 'Fist name',
      'hi': '',
    },
    '2k1dh7vx': {
      'en': 'Male',
      'hi': '',
    },
    '5l95x9z0': {
      'en': 'Name',
      'hi': '',
    },
    'n583qr6x': {
      'en': '',
      'hi': '',
    },
    'o66v7zv5': {
      'en': 'Fist name',
      'hi': '',
    },
    'zq2gzfn7': {
      'en': 'Los Angeles, USA',
      'hi': '',
    },
    '939n41tt': {
      'en':
          'Your current location is defined automatically. We\'ll show you suitable people nearby.',
      'hi': '',
    },
    'n1lnsl16': {
      'en': 'Save',
      'hi': '',
    },
    '8vw9nfxm': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit2
  {
    'h13ri9zt': {
      'en': '🎯',
      'hi': '',
    },
    '73112me8': {
      'en': 'What\'s your dating goal?',
      'hi': '',
    },
    '2xzrejez': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit3
  {
    '0eqyn3ft': {
      'en': 'About me',
      'hi': '',
    },
    '5r29kqla': {
      'en': 'Share some personal facts',
      'hi': '',
    },
    '01soeg8d': {
      'en': 'People want to know more about you.',
      'hi': '',
    },
    'k5lz5hwc': {
      'en': '',
      'hi': '',
    },
    'hs4u830p': {
      'en': 'Description',
      'hi': '',
    },
    'c3jk7ywt': {
      'en':
          'Hi there! I’m Samir—a 26-year-old living in Indore MP. I’m passionate about photography, coffee shop hopping, and exploring the city’s vibrant music scene.',
      'hi': '',
    },
    'k9vgmvjn': {
      'en': 'Save',
      'hi': '',
    },
    'rjisjkaj': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit4
  {
    'nbt708ia': {
      'en': '❤️',
      'hi': '',
    },
    'i6fjqj5p': {
      'en': 'What\'s your relationship status?',
      'hi': '',
    },
    'q9vbdvl1': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit5
  {
    'pxy7isr4': {
      'en': '👶',
      'hi': '',
    },
    '6v2c0w92': {
      'en': 'Children',
      'hi': '',
    },
    'mf1c4kdz': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit6
  {
    'zlxd6h0p': {
      'en': '🍷',
      'hi': '',
    },
    '6k03gz9l': {
      'en': 'Do you drink alkohol?',
      'hi': '',
    },
    'k4dkbqtt': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit7
  {
    'l3mkkxb6': {
      'en': '👨‍💻',
      'hi': '',
    },
    'wboliy84': {
      'en': 'What\'s your career field?',
      'hi': '',
    },
    'spsfj0bo': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit8
  {
    'xv1bzo5d': {
      'en': '🚬',
      'hi': '',
    },
    'f3wam95l': {
      'en': 'Do you smoke?',
      'hi': '',
    },
    'mgu38pax': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEdit9
  {
    'cnw42eiz': {
      'en': '🧑‍🎓',
      'hi': '',
    },
    'sdcw0xm7': {
      'en': 'What\'s your highest level of education?',
      'hi': '',
    },
    'pnwlujbc': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEditGeneral1
  {
    'v74i4sl3': {
      'en': 'How tall are you?',
      'hi': '',
    },
    'jdnz1nqe': {
      'en': 'You can change or delete your answer at any time.',
      'hi': '',
    },
    'z6dj1ny7': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEditGeneral2
  {
    'k7ogb8po': {
      'en': '🙏',
      'hi': '',
    },
    'j9010ldw': {
      'en': 'Religion',
      'hi': '',
    },
    'lkkvh57o': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEditGeneral3
  {
    'eifhungb': {
      'en': '🌐',
      'hi': '',
    },
    'rpim2620': {
      'en': 'What languages can you speak?',
      'hi': '',
    },
    'xom10ooh': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfileEditGeneral4
  {
    'qb2gmkvy': {
      'en': '👨‍🦰',
      'hi': '',
    },
    'ypt4omxx': {
      'en': 'What\'s your ethnicity?',
      'hi': '',
    },
    'bvsomrti': {
      'en': 'Home',
      'hi': '',
    },
  },
  // ProfilePreview
  {
    '7wzsxvv8': {
      'en': 'Alex, 26',
      'hi': '',
    },
    'aujwyghj': {
      'en': 'About me',
      'hi': '',
    },
    'hjq0u5pd': {
      'en': 'A passionate language teacher',
      'hi': '',
    },
    '2tsqmuld': {
      'en': 'Bio',
      'hi': '',
    },
    'd2rugb1f': {
      'en':
          'Hi there! I’m Samir—a 26-year-old living inIndore MP. I’m passionate about photography, coffee shop hopping, and exploring the city’s vibrant music scene.',
      'hi': '',
    },
    'ts9zz7t8': {
      'en': 'Interests',
      'hi': '',
    },
    'am443pys': {
      'en': 'Home',
      'hi': '',
    },
  },
  // RequestChat
  {
    'gaa028fh': {
      'en': 'Online 3 minutes ago',
      'hi': '',
    },
    'r506ca71': {
      'en': 'Send a direct request',
      'hi': '',
    },
    'cnzrrc25': {
      'en':
          'Don\'t wait for a match to chat. This message will be free if you upgrade to Premium👑',
      'hi': '',
    },
    '1qig8jdd': {
      'en': 'Upgrade to Premium',
      'hi': '',
    },
    'imvsoxyr': {
      'en': '',
      'hi': '',
    },
    'dld7mhtj': {
      'en': 'Type a message',
      'hi': '',
    },
    'uyv8tjsj': {
      'en': 'Home',
      'hi': '',
    },
  },
  // SingleMatch
  {
    'zyqk2i31': {
      'en': 'Upload 2 more photos',
      'hi': '',
    },
    '3ahzt029': {
      'en': 'Add more photos of yourself to see \nall pictures in any profile',
      'hi': '',
    },
    'ausjfwtt': {
      'en': 'About me',
      'hi': '',
    },
    '4297n6wk': {
      'en': 'A passionate language teacher',
      'hi': '',
    },
    '0freqpj4': {
      'en': 'Bio',
      'hi': '',
    },
    'distektj': {
      'en':
          'Hi there! I’m Victoria, a 26-year-old living in sunny Los Angeles. I’m passionate about photography, coffee shop hopping, and exploring the city’s vibrant music scene.',
      'hi': '',
    },
    '6r7i18e1': {
      'en': 'Interests',
      'hi': '',
    },
    '9vw20fwa': {
      'en': 'Home',
      'hi': '',
    },
  },
  // Registerwitphone
  {
    '2m1vrie8': {
      'en': 'Verify Your Phone',
      'hi': '',
    },
    'n8mmg1nw': {
      'en': 'Enter your 10 digit number',
      'hi': '',
    },
    'i1voyepw': {
      'en': 'We\'ll send you a verification code to confirm your phone number',
      'hi': '',
    },
    'r8cofy54': {
      'en': 'India',
      'hi': '',
    },
    'kil0h2k6': {
      'en': 'TextField',
      'hi': '',
    },
    '35qxe1v8': {
      'en': '+91',
      'hi': '',
    },
    'p0w58r20': {
      'en': 'Phone Number',
      'hi': '',
    },
    'u48fkae6': {
      'en': 'TextField',
      'hi': '',
    },
    'zz1783fw': {
      'en': '0000000000',
      'hi': '',
    },
    'jumscmrj': {
      'en':
          'By continuing, you agree to receive SMS messages for verification. Message and data rates may apply.',
      'hi': '',
    },
    'txttltay': {
      'en': 'Send Verification Code',
      'hi': '',
    },
    '2ybxhrwp': {
      'en': 'Already have an account? ',
      'hi': '',
    },
    'nr5llvr4': {
      'en': 'Sign In',
      'hi': '',
    },
  },
  // OTPverifications
  {
    'n8kdibn0': {
      'en': 'Verify Your Phone',
      'hi': '',
    },
    'dggfikj0': {
      'en': 'We\'ve sent a 6-digit code to ',
      'hi': '',
    },
    'zhx7hqge': {
      'en': 'Your Phone Number',
      'hi': '',
    },
    '378zsx4m': {
      'en': 'Enter the code below to verify your phone number',
      'hi': '',
    },
    'pvzbaxeq': {
      'en': 'Verify Code',
      'hi': '',
    },
    'gyiuu8q1': {
      'en': 'Didn\'t receive the code?',
      'hi': '',
    },
    'cv7o9mtw': {
      'en': 'Resend',
      'hi': '',
    },
    '7zuuaanf': {
      'en': 'Phone Verification',
      'hi': '',
    },
  },
  // emailsignIn
  {
    'za814zr3': {
      'en': 'Desi Yaar',
      'hi': '',
    },
    'gdkfod1q': {
      'en': 'Welcome Back',
      'hi': '',
    },
    'mt2avan7': {
      'en': 'Let\'s get started by filling out the form below.',
      'hi': '',
    },
    'wyv2abji': {
      'en': 'Email',
      'hi': '',
    },
    '76h57gal': {
      'en': 'Password',
      'hi': '',
    },
    'n7c8mtz3': {
      'en': 'Sign In',
      'hi': '',
    },
    'fdb7w8ma': {
      'en': 'Don\'t have an account? ',
      'hi': '',
    },
    '29349nef': {
      'en': ' Sign Up here',
      'hi': '',
    },
    '6al5fsqx': {
      'en': 'Home',
      'hi': '',
    },
  },
  // PhoneSignIn
  {
    'hd3j5ed2': {
      'en': 'Desi Yaar',
      'hi': '',
    },
    'crcmhhxi': {
      'en': 'Welcome Back',
      'hi': '',
    },
    '3lmtgedd': {
      'en': 'Let\'s get started by filling out the form below.',
      'hi': '',
    },
    'a4smhqof': {
      'en': 'Enter registered Phone',
      'hi': '',
    },
    'f7cgy3ac': {
      'en': 'Sign In',
      'hi': '',
    },
    'co5v537y': {
      'en': 'Don\'t have an account? ',
      'hi': '',
    },
    'p9v6nym1': {
      'en': ' Sign Up here',
      'hi': '',
    },
    '6sr4udgy': {
      'en': 'Home',
      'hi': '',
    },
  },
  // OTPverificationsCopy
  {
    'jmz98hfj': {
      'en': 'Verify Your Phone',
      'hi': '',
    },
    '0ms5oegt': {
      'en': 'We\'ve sent a 6-digit code to ',
      'hi': '',
    },
    'iqrzpxwl': {
      'en': 'Your Phone Number',
      'hi': '',
    },
    '71q05951': {
      'en': 'Enter the code below to verify your phone number',
      'hi': '',
    },
    'dmevykdf': {
      'en': 'Verify Code',
      'hi': '',
    },
    'ez0iw2wn': {
      'en': 'Didn\'t receive the code?',
      'hi': '',
    },
    'vhhdoxh9': {
      'en': 'Resend',
      'hi': '',
    },
    'rxo9nog0': {
      'en': 'Phone Verification',
      'hi': '',
    },
  },
  // zSwiper
  {
    'dif22gh8': {
      'en': 'Upload 2 more photos',
      'hi': '',
    },
    'n7ftu92q': {
      'en': 'Add more photos of yourself to see \nall pictures in any profile',
      'hi': '',
    },
  },
  // BlockOption
  {
    'quc82kp7': {
      'en': 'Block This User?',
      'hi': 'इस उपयोगकर्ता को ब्लॉक करें?',
    },
    'c6978gsf': {
      'en':
          'They won’t be able to view your profile or message you, won’t be notified, and you can unblock them anytime in Settings.',
      'hi':
          'वे आपकी प्रोफ़ाइल नहीं देख पाएंगे या आपको संदेश नहीं भेज पाएंगे, उन्हें सूचित नहीं किया जाएगा, और आप उन्हें सेटिंग्स में किसी भी समय अनब्लॉक कर सकते हैं।',
    },
    '25vmxzq4': {
      'en': 'Cancel',
      'hi': '',
    },
    'coer5tt9': {
      'en': 'Confirm',
      'hi': '',
    },
  },
  // ReportUser
  {
    'nn6j0qvz': {
      'en': 'Report User',
      'hi': '\nउपयोगकर्ता को रिपोर्ट करें',
    },
    'jb4vvq8s': {
      'en': 'Please select a reason for your report:',
      'hi': 'कृपया अपनी रिपोर्ट के लिए कोई कारण चुनें:',
    },
    'hdy6a4b8': {
      'en': 'Cancel',
      'hi': '',
    },
    'lkbhqn83': {
      'en': 'Send',
      'hi': '',
    },
  },
  // ConfirmAge
  {
    'w35fozto': {
      'en': 'Confirm your age, as this information can\'t be edited later.',
      'hi':
          'अपनी आयु की पुष्टि करें, क्योंकि इस जानकारी को बाद में संपादित नहीं किया जा सकता.',
    },
    'dirxi4v3': {
      'en': 'Confirm',
      'hi': '',
    },
    '00zdy5mf': {
      'en': 'Cancel',
      'hi': '',
    },
  },
  // UploadImage
  {
    'nit4494z': {
      'en': 'Choose from Library',
      'hi': '',
    },
    'f062s7wx': {
      'en': 'Take a Photo',
      'hi': '',
    },
  },
  // AdviceForPhoto
  {
    'rz3uvyy8': {
      'en': 'Your first photo is the most important',
      'hi': 'आपकी पहली तस्वीर सबसे महत्वपूर्ण है',
    },
    'immb2ilu': {
      'en':
          'Choose a photo where your face is clearly visible and you are by yourself. Avoid poor quality or dark images.',
      'hi':
          'ऐसी तस्वीर चुनें जिसमें आपका चेहरा साफ़ दिखाई दे और आप अकेले हों। खराब क्वालिटी या डार्क इमेज से बचें।',
    },
    'o12edru4': {
      'en': 'Avoid altered photos',
      'hi': '',
    },
    'z5dz7ez0': {
      'en':
          'Opt for photos that reflect your current appearance and avoid filters or retouching.',
      'hi': '',
    },
    '0xfuk5ba': {
      'en': 'Share your travels and your daily life',
      'hi': '',
    },
    'gxy9ky1t': {
      'en':
          'Add pics of yourself at some of your favorite places to show off your personality.',
      'hi': '',
    },
  },
  // AllowLocation
  {
    'r0b4nxvl': {
      'en': 'Allow Desiyaar to access this device\'s location?',
      'hi':
          'क्या आप Desiyaar को इस डिवाइस के स्थान तक पहुंचने की अनुमति देना चाहते हैं?',
    },
    'ebtmuyov': {
      'en': 'Allow',
      'hi': '',
    },
    '4x8lqv6t': {
      'en': 'Not now',
      'hi': '',
    },
  },
  // zNavbar1
  {
    'wpsfqehu': {
      'en': 'Home',
      'hi': '',
    },
    'rpafo4j2': {
      'en': '2',
      'hi': '',
    },
    'jdux62kr': {
      'en': 'Chats',
      'hi': '',
    },
    '3jkzp50l': {
      'en': 'Soulmates',
      'hi': '',
    },
    'l9rw632l': {
      'en': '3',
      'hi': '',
    },
    'dl385839': {
      'en': 'Activity',
      'hi': '',
    },
    'em2zz0zx': {
      'en': 'Account',
      'hi': '',
    },
  },
  // zAccountCard2
  {
    'calezy6n': {
      'en': 'Premium GOLD',
      'hi': '',
    },
    'b9xv60r7': {
      'en': 'Inactive',
      'hi': '',
    },
  },
  // zAccountCard3
  {
    'vkgs59eo': {
      'en': 'VIP status',
      'hi': '',
    },
    'ljl4cg99': {
      'en': 'Inactive',
      'hi': '',
    },
  },
  // zAccountCard5
  {
    'k4zdyr7q': {
      'en': 'Highlights',
      'hi': '',
    },
    'yh5wsb1e': {
      'en': 'Balance: 7',
      'hi': '',
    },
  },
  // zLimitedOfferCard
  {
    'yzaklmug': {
      'en': 'Limited time offer!',
      'hi': '',
    },
    'a1zjrerf': {
      'en': 'Get access to Premium benefits for HOT PRICE.',
      'hi': '',
    },
    'a3g8tucy': {
      'en': 'Get offer now',
      'hi': '',
    },
  },
  // zSettingsMenu1
  {
    'vadq5344': {
      'en': 'Premium',
      'hi': '',
    },
    'gc6u3z2s': {
      'en': 'Not Activated',
      'hi': '',
    },
  },
  // zSettingsMenu2
  {
    's9rfc3fj': {
      'en': 'Premium GOLD',
      'hi': '',
    },
    '68v81pjj': {
      'en': 'Not Activated',
      'hi': '',
    },
  },
  // zSettingsMenu3
  {
    '3r7pio6m': {
      'en': 'VIP status',
      'hi': '',
    },
    'i0l5wr7s': {
      'en': 'Not Activated',
      'hi': '',
    },
  },
  // zSettingsMenu4
  {
    'xosov5ac': {
      'en': 'Gender',
      'hi': '',
    },
  },
  // zSettingsMenu5
  {
    'bnel1fe3': {
      'en': 'Age range',
      'hi': '',
    },
  },
  // zSettingsMenu6
  {
    'z77ocbkl': {
      'en': 'I\'m here for',
      'hi': '',
    },
    'f7yq72kd': {
      'en': 'Open to anything',
      'hi': '',
    },
  },
  // zSettingsMenu7
  {
    'jr0dpixl': {
      'en': 'Drinking',
      'hi': '',
    },
    'aos6smew': {
      'en': 'Open to anything',
      'hi': '',
    },
  },
  // zSettingsMenu8
  {
    'x7lx2xzh': {
      'en': 'Smoking',
      'hi': '',
    },
    'g5f2artw': {
      'en': 'Open to anything',
      'hi': '',
    },
  },
  // zSettingsMenuApp
  {
    'fc1ji767': {
      'en': 'Language',
      'hi': '',
    },
    'lsk2ufxs': {
      'en': 'English',
      'hi': '',
    },
  },
  // zSettingsMenuApp2
  {
    'tsda4f28': {
      'en': 'Dark Mode',
      'hi': '',
    },
  },
  // zSettingsMenuApp1
  {
    '7knkn15l': {
      'en': 'Push Notifications',
      'hi': '',
    },
  },
  // zSettingsMenuSafety
  {
    'wwtwfwca': {
      'en': 'Safety center',
      'hi': '',
    },
  },
  // zSettingsMenuSafety2
  {
    'itf7s1wd': {
      'en': 'Blocked profiles',
      'hi': '',
    },
  },
  // zSettingsMenuVisibility
  {
    'lmi1zbfd': {
      'en': 'Incognito mode',
      'hi': '',
    },
  },
  // zSettingsMenuVisibility1
  {
    'wv2w9wif': {
      'en': 'Hide my age',
      'hi': '',
    },
  },
  // zSettingsMenuVisibility2
  {
    'e3b4dgcx': {
      'en': 'Hide my country',
      'hi': '',
    },
  },
  // zSettingsMenuVisibility3
  {
    'naphrxx5': {
      'en': 'Hide my online status',
      'hi': '',
    },
  },
  // zSettingsMenuInfo
  {
    'ekspfa4c': {
      'en': 'FAQ',
      'hi': '',
    },
  },
  // zSettingsMenuInfo1
  {
    'usbkd57y': {
      'en': 'Contact us',
      'hi': '',
    },
  },
  // zSettingsMenuInfo2
  {
    'bob9ewo6': {
      'en': 'Terms of Service',
      'hi': '',
    },
  },
  // zSettingsMenuInfo3
  {
    '5obwe4qx': {
      'en': 'Privacy policy',
      'hi': '',
    },
  },
  // PremiumBanner
  {
    'eq3i0bj9': {
      'en': 'Activate',
      'hi': '',
    },
    'i0en7um7': {
      'en': 'No commitments, cancel anytime',
      'hi': '',
    },
    'wnhg005d': {
      'en': 'Activate',
      'hi': '',
    },
    't1isbdxg': {
      'en': 'No commitments, cancel anytime',
      'hi': '',
    },
  },
  // zPremiumCard1
  {
    '0otawhph': {
      'en': '1',
      'hi': '',
    },
    'syo2bzgd': {
      'en': 'month',
      'hi': '',
    },
    '0keq3cnn': {
      'en': '40% off',
      'hi': '',
    },
    '50d8mrad': {
      'en': '₹250',
      'hi': '',
    },
  },
  // zPremiumCard2
  {
    'bz5o5jp0': {
      'en': '1',
      'hi': '',
    },
    'zm0ed75c': {
      'en': 'week',
      'hi': '',
    },
    'qanftzx1': {
      'en': '50% off',
      'hi': '',
    },
    '0s95le8g': {
      'en': '₹70',
      'hi': '',
    },
  },
  // zPremiumCard3
  {
    'qkpi8wh9': {
      'en': '1',
      'hi': '',
    },
    'pzc55a4s': {
      'en': 'year',
      'hi': '',
    },
    'jqj8lgh6': {
      'en': '80% off',
      'hi': '',
    },
    'wsa7ok8q': {
      'en': '₹2800',
      'hi': '',
    },
  },
  // zCarouselPremium
  {
    'pc1x2qqx': {
      'en': 'Location visibility',
      'hi': '',
    },
    'oi47dtqa': {
      'en': 'Discover the location of any person',
      'hi': '',
    },
    'mze7idke': {
      'en': 'Unlimited chats',
      'hi': '',
    },
    'mdsrv8v2': {
      'en': 'Start a conversation with any person',
      'hi': '',
    },
    'r39ltxh1': {
      'en': 'People online',
      'hi': '',
    },
    '86w6uf0c': {
      'en': 'Chat with currently active users',
      'hi': '',
    },
    'v3a03fiu': {
      'en': 'Unlimited likes',
      'hi': '',
    },
    'ljwbhm7a': {
      'en': 'Send likes to as many people as you wish',
      'hi': '',
    },
  },
  // zCarouselGold
  {
    'qfjpdfb1': {
      'en': 'People nearby',
      'hi': '',
    },
    'eudq4j81': {
      'en': 'Connect with people who live near you',
      'hi': '',
    },
    'dajkh7c7': {
      'en': 'Unlimited chats',
      'hi': '',
    },
    '4l6tmsbf': {
      'en': 'Start a conversation with any person',
      'hi': '',
    },
    'w21xveuw': {
      'en': 'People online',
      'hi': '',
    },
    '5v5sthno': {
      'en': 'Chat with currently active users',
      'hi': '',
    },
    'k5d1edqd': {
      'en': 'Unlimited likes',
      'hi': '',
    },
    'shq8g561': {
      'en': 'Send likes to as many people as you wish',
      'hi': '',
    },
    '2bit1imi': {
      'en': 'Location visibility',
      'hi': '',
    },
    '7d4dfw54': {
      'en': 'Discover the location of any person',
      'hi': '',
    },
  },
  // zGoldCard1
  {
    'iy06ko8v': {
      'en': '1',
      'hi': '',
    },
    '6pg73dyf': {
      'en': 'month',
      'hi': '',
    },
    'koa2qllz': {
      'en': '40% off',
      'hi': '',
    },
    'se8r65xc': {
      'en': '₹195',
      'hi': '',
    },
  },
  // zGoldCard2
  {
    'tpmppor6': {
      'en': '1',
      'hi': '',
    },
    '5djiatdg': {
      'en': 'week',
      'hi': '',
    },
    '88uicp4z': {
      'en': '50% off',
      'hi': '',
    },
    'lb5ibkiw': {
      'en': '₹50',
      'hi': '',
    },
  },
  // zGoldCard3
  {
    'z4xj7axd': {
      'en': '1',
      'hi': '',
    },
    '6odumvrw': {
      'en': 'year',
      'hi': '',
    },
    'fmbmpjmb': {
      'en': '80% off',
      'hi': '',
    },
    'vj9ev1a3': {
      'en': '₹2300',
      'hi': '',
    },
  },
  // VIPBanner
  {
    'da9fvlqa': {
      'en': 'Set yourself apart with VIP status',
      'hi': '',
    },
    'wpdvflsh': {
      'en':
          'Your profile will be displayed to potential matches more frequently',
      'hi': '',
    },
    'kpye8rms': {
      'en': 'Your messages will be placed in a separate tab',
      'hi': '',
    },
    'ztb73bmt': {
      'en': 'You\'ll know when your messages are viewed.',
      'hi': '',
    },
    '1s6r0hx3': {
      'en': 'Continue',
      'hi': '',
    },
    'pofdzt2d': {
      'en': '₹30/week',
      'hi': '',
    },
    'cq8haeqi': {
      'en': 'No commitments, cancel anytime',
      'hi': '',
    },
  },
  // zSafetyMenu
  {
    'blvcirr4': {
      'en': 'Community Guidelines',
      'hi': '',
    },
    'r614bu39': {
      'en': 'Your key to a safe and respectful experience',
      'hi': '',
    },
  },
  // zSafetyMenu1
  {
    'mh9prk13': {
      'en': 'Spotting Scammers',
      'hi': '',
    },
    'mezo5ud0': {
      'en': 'Signs of fraud to watch out for',
      'hi': '',
    },
  },
  // zSafetyMenu2
  {
    'tlyh6xu4': {
      'en': 'Meeting Safely',
      'hi': '',
    },
    'jo7424u1': {
      'en': 'How to stay secure on your first date',
      'hi': '',
    },
  },
  // zSafetyMenu3
  {
    'a4mnz40v': {
      'en': 'Verification',
      'hi': '',
    },
    'ri9rcx8a': {
      'en': 'Your digital passport to real connections',
      'hi': '',
    },
  },
  // BoostPopularity
  {
    'h03a5jg8': {
      'en': 'Skyrocket your popularity',
      'hi': '',
    },
    'uijci5ii': {
      'en':
          'Be the top profile in your area for 30 minutes to get more likes and matches.',
      'hi': '',
    },
    '9pdm3an7': {
      'en': 'Get boosts',
      'hi': '',
    },
    'o7uv8vz8': {
      'en':
          'By continuing, you agree to our Privacy Policy, Terms and Conditions of Use',
      'hi': '',
    },
  },
  // zBoost1
  {
    '9wm872ml': {
      'en': '3',
      'hi': '',
    },
    '75x2pg0g': {
      'en': 'boosts',
      'hi': '',
    },
    'vz5e60ta': {
      'en': '20% off',
      'hi': '',
    },
    'lbiz5eug': {
      'en': '₹39',
      'hi': '',
    },
  },
  // zBoost2
  {
    'klfevmew': {
      'en': '5',
      'hi': '',
    },
    'y1ak1m1s': {
      'en': 'boosts',
      'hi': '',
    },
    '7e02oi6l': {
      'en': '30% off',
      'hi': '',
    },
    '2lqctk9v': {
      'en': '₹49',
      'hi': '',
    },
  },
  // zBoost3
  {
    'ho7brw8n': {
      'en': '10',
      'hi': '',
    },
    '7jzu0105': {
      'en': 'boosts',
      'hi': '',
    },
    'mx2zy6fi': {
      'en': '50% off',
      'hi': '',
    },
    '2k520pum': {
      'en': '₹59',
      'hi': '',
    },
  },
  // zShareYourMood
  {
    'y5uxs3cb': {
      'en': 'Share your mood',
      'hi': '',
    },
    'odap25yx': {
      'en': 'The mood will be displayed in your profile.',
      'hi': '',
    },
    'vl1hui36': {
      'en': 'Remove my status',
      'hi': '',
    },
  },
  // zVerifyProfileCard
  {
    'q1adk7fo': {
      'en': 'You haven\'t verified your profile',
      'hi': '',
    },
    'bvatbgi6': {
      'en': 'Verified users get more attention.',
      'hi': '',
    },
    'klkvmbii': {
      'en': 'Get verified',
      'hi': '',
    },
  },
  // AccountCard1
  {
    '06d1rwfp': {
      'en': 'Likes',
      'hi': '',
    },
  },
  // AccountCard2
  {
    'tpxkz373': {
      'en': 'Completion',
      'hi': '',
    },
  },
  // AccountCard3
  {
    'hi8nehj7': {
      'en': 'Popularity',
      'hi': '',
    },
  },
  // zProfileVerify
  {
    'dmg7864a': {
      'en': 'Verify your profile',
      'hi': '',
    },
    'gg8xezjk': {
      'en':
          'Video verification only takes a few seconds and heps others feel safe when interacting with you.',
      'hi': '',
    },
    'vw4m4fxx': {
      'en': 'Get verified',
      'hi': '',
    },
  },
  // zEditMenu1
  {
    'cxonwjd0': {
      'en': 'Samir, 26',
      'hi': '',
    },
    '6kog6vpz': {
      'en': 'Indore, MP',
      'hi': '',
    },
  },
  // zEditMenu2
  {
    'zmv8b9en': {
      'en': 'Goal',
      'hi': '',
    },
    '5lo55m9l': {
      'en': 'Long-term relationship',
      'hi': '',
    },
  },
  // zEditMenu3
  {
    'qq5csffr': {
      'en': 'About me',
      'hi': '',
    },
    'j0o18sww': {
      'en': 'I’m Samir—a 26-year-old living...',
      'hi': '',
    },
  },
  // zEditMenu4
  {
    '0qlezczh': {
      'en': 'Relationship Status',
      'hi': '',
    },
    'lqfoavqt': {
      'en': 'Single',
      'hi': '',
    },
  },
  // zEditMenu5
  {
    '7is2yh69': {
      'en': 'Children',
      'hi': '',
    },
    '9fsenl5i': {
      'en': 'Don\'t have children',
      'hi': '',
    },
  },
  // zEditMenu6
  {
    'w6b9j29c': {
      'en': 'Alcohol',
      'hi': '',
    },
    '0ffpy7q2': {
      'en': 'I don\'t drink',
      'hi': '',
    },
  },
  // zEditMenu9
  {
    '8ak2fwoe': {
      'en': 'Career',
      'hi': '',
    },
    'tu5hdatd': {
      'en': 'Healthcare',
      'hi': '',
    },
  },
  // zEditMenu7
  {
    '08gzrcn5': {
      'en': 'Smoking',
      'hi': '',
    },
    '400yefif': {
      'en': 'I don\'t smoke',
      'hi': '',
    },
  },
  // zEditMenu8
  {
    'k2n6vklf': {
      'en': 'Education',
      'hi': '',
    },
    'kfc1npea': {
      'en': 'High school degree',
      'hi': '',
    },
  },
  // Activities
  {
    'ltvd40hi': {
      'en': 'Activities',
      'hi': '',
    },
    'sq4oqezg': {
      'en': 'Select the appropriate categories.',
      'hi': '',
    },
  },
  // zCompleteProfile
  {
    'nib8q6gi': {
      'en': 'Profile completion',
      'hi': '',
    },
    'cu3j2beg': {
      'en': 'Men with fully filled profiles receive twice as many matches.',
      'hi': '',
    },
    'bqgy5fq3': {
      'en': 'Add 2/3 photos',
      'hi': '',
    },
    'fhj1jp9c': {
      'en': 'Let your personality shine through',
      'hi': '',
    },
    'r848dxhq': {
      'en': 'Write your \"About me\'',
      'hi': '',
    },
    'zst780b0': {
      'en': 'We\'ll find better matches for you',
      'hi': '',
    },
    'l99bxhee': {
      'en': 'Write more about you',
      'hi': '',
    },
    'xkowctb4': {
      'en': 'Tell about your hobbies and passions',
      'hi': '',
    },
    's43zbx5i': {
      'en': 'Fill up your profile info',
      'hi': '',
    },
    '1vq8urtf': {
      'en': 'We\'ll find better matches for you',
      'hi': '',
    },
    'ykf72irv': {
      'en': 'Get verified',
      'hi': '',
    },
    '55twhjc8': {
      'en': 'Verified members get 30% more likes',
      'hi': '',
    },
    '2e4igh2a': {
      'en': 'Join 3 communities',
      'hi': '',
    },
    'j43im7gz': {
      'en': 'Show others what interests you',
      'hi': '',
    },
    'dwhg0sss': {
      'en': 'Upgrade to Premium',
      'hi': '',
    },
    'nh5nvp2p': {
      'en': 'Unlock all benefits',
      'hi': '',
    },
  },
  // zInterests1
  {
    '76fqs7an': {
      'en': '🎨',
      'hi': '',
    },
    'fuhkc7tj': {
      'en': 'Activities',
      'hi': '',
    },
    'zir0x869': {
      'en': 'Cooking, Painting ...',
      'hi': '',
    },
  },
  // zInterests2
  {
    '5t5yk7cr': {
      'en': '🍕',
      'hi': '',
    },
    'n3bc80wq': {
      'en': 'Food & Drinks',
      'hi': '',
    },
    'yualxzv0': {
      'en': 'Pizza, Coffee, Salads ...',
      'hi': '',
    },
  },
  // zInterests3
  {
    'dqr4l1qg': {
      'en': '🏀',
      'hi': '',
    },
    '27fhv88q': {
      'en': 'Sport',
      'hi': '',
    },
    '9dnth0jm': {
      'en': 'Soccer, Running ...',
      'hi': '',
    },
  },
  // zInterests4
  {
    'uwab8jn5': {
      'en': '🎳',
      'hi': '',
    },
    'sciegk5s': {
      'en': 'Games',
      'hi': '',
    },
    'tppvhtiy': {
      'en': 'Pool, Darts, Chess ...',
      'hi': '',
    },
  },
  // zInterests5
  {
    'hi4lmemj': {
      'en': '🎵',
      'hi': '',
    },
    'boib9jxr': {
      'en': 'Music',
      'hi': '',
    },
    'yoarrnwq': {
      'en': 'Pop, Rock, Rap ...',
      'hi': '',
    },
  },
  // zInterests6
  {
    '5rtax9z0': {
      'en': '🧙',
      'hi': '',
    },
    '0vvzd3lt': {
      'en': 'Films & Books',
      'hi': '',
    },
    '1ao4es09': {
      'en': 'Adventure, Horror ...',
      'hi': '',
    },
  },
  // FoodDrinks
  {
    '1ehj7qxh': {
      'en': 'Food & Drinks',
      'hi': '',
    },
    'y2k0mmvt': {
      'en': 'Select the appropriate categories.',
      'hi': '',
    },
  },
  // Sport
  {
    'j4q7q3zi': {
      'en': 'Sport',
      'hi': '',
    },
    'rlu6fst2': {
      'en': 'Select the appropriate categories.',
      'hi': '',
    },
  },
  // Games
  {
    'xkfwezrr': {
      'en': 'Games',
      'hi': '',
    },
    '6k4oybs1': {
      'en': 'Select the appropriate categories.',
      'hi': '',
    },
  },
  // Music
  {
    'u7q8n7wp': {
      'en': 'Music',
      'hi': '',
    },
    't98qm2yj': {
      'en': 'Select the appropriate categories.',
      'hi': '',
    },
  },
  // FilmsBooks
  {
    'hpn5743f': {
      'en': 'Films & Books',
      'hi': '',
    },
    '1i026cyc': {
      'en': 'Select the appropriate categories.',
      'hi': '',
    },
  },
  // zGeneralMenu1
  {
    'tz3tneyn': {
      'en': 'Height',
      'hi': '',
    },
    '7i74ee8u': {
      'en': 'Specify',
      'hi': '',
    },
  },
  // zGeneralMenu2
  {
    'hppme1cz': {
      'en': 'Religion',
      'hi': '',
    },
    'iam6e8nb': {
      'en': 'Specify',
      'hi': '',
    },
  },
  // zGeneralMenu3
  {
    '6vohwv3r': {
      'en': 'Languages',
      'hi': '',
    },
    'uqprh98p': {
      'en': 'Specify',
      'hi': '',
    },
  },
  // zGeneralMenu4
  {
    'xm9ojksi': {
      'en': 'Ethnicity',
      'hi': '',
    },
    '7djejkhd': {
      'en': 'Specify',
      'hi': '',
    },
  },
  // zActivityOptions
  {
    '8mjruqdx': {
      'en': 'What\'s on your mind?',
      'hi': '',
    },
    '81guhnfc': {
      'en': 'Mark all as seen',
      'hi': '',
    },
  },
  // UserCardMain
  {
    '66m49dyb': {
      'en': 'New',
      'hi': '',
    },
  },
  // zSoulmatesCard
  {
    'vv6fwlpn': {
      'en': 'New',
      'hi': '',
    },
  },
  // ChatsCard
  {
    'h1lnbbk8': {
      'en': '1',
      'hi': '',
    },
  },
  // zChatOptions
  {
    'xeoxq7u3': {
      'en': 'What\'s on your mind?',
      'hi': '',
    },
    'k2lbjqkz': {
      'en': 'Block',
      'hi': '',
    },
    'u3vyohtb': {
      'en': 'Report',
      'hi': '',
    },
    'mzcjxeue': {
      'en': 'Clear history',
      'hi': '',
    },
  },
  // zFilters
  {
    'bulmtfxg': {
      'en': 'Filters',
      'hi': '',
    },
    'svhr7c51': {
      'en': 'You\'re interested in...',
      'hi': '',
    },
    '8kq56bso': {
      'en': 'Age Range',
      'hi': '',
    },
    't1fz9d98': {
      'en': '20 - 25',
      'hi': '',
    },
    '82d5t6ol': {
      'en': 'Apply',
      'hi': '',
    },
  },
  // zSingleSwiper
  {
    'bcakfvd8': {
      'en': 'Single',
      'hi': '',
    },
    '9r2cx67a': {
      'en': 'Spanish',
      'hi': '',
    },
  },
  // zSingleMatchesOptions
  {
    'lc8gfpsz': {
      'en': 'Options',
      'hi': '',
    },
    '7mc7trum': {
      'en': 'Block this person',
      'hi': '',
    },
    'y8ybq64w': {
      'en': 'Report this person',
      'hi': '',
    },
  },
  // zSingleMatchesOptions1
  {
    'rwwqtzmv': {
      'en': 'Block This User?',
      'hi': '',
    },
    'j95kb3ge': {
      'en':
          'They won’t be able to view your profile or message you, won’t be notified, and you can unblock them anytime in Settings.',
      'hi': '',
    },
    'qn9x4zds': {
      'en': 'Cancel',
      'hi': '',
    },
    '0d2x5yk0': {
      'en': 'Confirm',
      'hi': '',
    },
  },
  // zSingleMatchesOptions2
  {
    'p0h7ugtb': {
      'en': 'Report User',
      'hi': '',
    },
    '8iet9azf': {
      'en': 'Cancel',
      'hi': '',
    },
    'mpyadloy': {
      'en': 'Confirm',
      'hi': '',
    },
  },
  // zHomeTour2
  {
    'y8gkwbt9': {
      'en':
          'Tap any category to instantly filter your queue and see only profiles matching that criteria.',
      'hi': '',
    },
  },
  // zHomeTour3
  {
    'wm4ldvdc': {
      'en':
          'Here you can refine your search by age, distance, interests, and more to find your perfect match.',
      'hi': '',
    },
  },
  // zHomeTour
  {
    'vdqh7mzd': {
      'en': 'Swipe right to Like',
      'hi': '',
    },
    'dam1cj8z': {
      'en':
          'Swipe right to like profiles you’re interested in and let them know you’d like to connect.',
      'hi': '',
    },
  },
  // zHomeTour1
  {
    'ozo0mdfs': {
      'en': 'Swipe left to skip',
      'hi': '',
    },
    'wg6ew6lw': {
      'en':
          'Swipe left to skip profiles you’re not interested in and move on to the next one.',
      'hi': '',
    },
  },
  // Miscellaneous
  {
    'jw9dcyum': {
      'en': 'Continue',
      'hi': '',
    },
    '3ryycrqf': {
      'en': '',
      'hi': '',
    },
    'epzkf8oe': {
      'en': '',
      'hi': '',
    },
    'hkwx1wua': {
      'en':
          'Please allow permission to accees location to find nearby DesiYaar',
      'hi': '',
    },
    '948bma45': {
      'en': 'For new msgs please allow notifrications',
      'hi': '',
    },
    'ezax15yv': {
      'en': '',
      'hi': '',
    },
    'prt4nkth': {
      'en': '',
      'hi': '',
    },
    'q6djbujn': {
      'en': '',
      'hi': '',
    },
    'zq32zwko': {
      'en': '',
      'hi': '',
    },
    'qzqund0e': {
      'en': '',
      'hi': '',
    },
    'bdbt6j9l': {
      'en': '',
      'hi': '',
    },
    'nvddhn6h': {
      'en': '',
      'hi': '',
    },
    '4vo2h9m3': {
      'en': '',
      'hi': '',
    },
    'cfjd4p3e': {
      'en': '',
      'hi': '',
    },
    'ayve665j': {
      'en': '',
      'hi': '',
    },
    '1skzbzp9': {
      'en': '',
      'hi': '',
    },
    '4k5hgq9t': {
      'en': '',
      'hi': '',
    },
    'p4ttx7t0': {
      'en': '',
      'hi': '',
    },
    '0ht521bg': {
      'en': '',
      'hi': '',
    },
    'bp4qwxqn': {
      'en': '',
      'hi': '',
    },
    'peay8ofh': {
      'en': '',
      'hi': '',
    },
    'lc6unjop': {
      'en': '',
      'hi': '',
    },
    'usk85b5e': {
      'en': '',
      'hi': '',
    },
    'qyh5u3wv': {
      'en': '',
      'hi': '',
    },
    '4rwatiwq': {
      'en': '',
      'hi': '',
    },
    'o2y0b4af': {
      'en': '',
      'hi': '',
    },
    'b5p6sbju': {
      'en': '',
      'hi': '',
    },
    'brxbdpg1': {
      'en': '',
      'hi': '',
    },
    '4ryckzlt': {
      'en': '',
      'hi': '',
    },
    'gko38zk6': {
      'en': '',
      'hi': '',
    },
  },
].reduce((a, b) => a..addAll(b));
