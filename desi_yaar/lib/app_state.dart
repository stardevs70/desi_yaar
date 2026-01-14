import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _Languages = prefs
              .getStringList('ff_Languages')
              ?.map((x) {
                try {
                  return LanguagesStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _Languages;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _AutoUpdate = false;
  bool get AutoUpdate => _AutoUpdate;
  set AutoUpdate(bool value) {
    _AutoUpdate = value;
  }

  double _start = 0.0;
  double get start => _start;
  set start(double value) {
    _start = value;
  }

  double _end = 60.0;
  double get end => _end;
  set end(double value) {
    _end = value;
  }

  int _MatchesTab = 0;
  int get MatchesTab => _MatchesTab;
  set MatchesTab(int value) {
    _MatchesTab = value;
  }

  int _distance = 0;
  int get distance => _distance;
  set distance(int value) {
    _distance = value;
  }

  bool _Switch12 = false;
  bool get Switch12 => _Switch12;
  set Switch12(bool value) {
    _Switch12 = value;
  }

  List<LanguagesStruct> _Languages = [
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://firebasestorage.googleapis.com/v0/b/datinger-e2bc1.appspot.com/o/image_2024-09-03_21-04-31.png?alt=media&token=7d727615-4daa-4fce-8311-aaf932e7d6e8\",\"title\":\"English (US)\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://firebasestorage.googleapis.com/v0/b/datinger-e2bc1.appspot.com/o/image_2024-09-03_21-04-49.png?alt=media&token=86fc3a2f-af7c-4e79-a425-db3595894a77\",\"title\":\"English (UK)\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://firebasestorage.googleapis.com/v0/b/datinger-e2bc1.appspot.com/o/image_2024-09-03_21-05-05.png?alt=media&token=e8fc1ae4-4060-4c53-9452-17d8825120c5\",\"title\":\"Mandarin\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://firebasestorage.googleapis.com/v0/b/datinger-e2bc1.appspot.com/o/image_2024-09-03_21-05-19.png?alt=media&token=240aff33-6e71-4cd7-97ba-12810162bfb5\",\"title\":\"Spanish\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://firebasestorage.googleapis.com/v0/b/datinger-e2bc1.appspot.com/o/image_2024-09-03_21-05-36.png?alt=media&token=67367c11-1ce1-48cf-8dfb-52bc78a2e11b\",\"title\":\"Hindi\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://firebasestorage.googleapis.com/v0/b/datinger-e2bc1.appspot.com/o/image_2024-09-03_21-05-51.png?alt=media&token=df7d997f-7081-45bf-8f35-f2c4b904c4b8\",\"title\":\"French\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://firebasestorage.googleapis.com/v0/b/datinger-e2bc1.appspot.com/o/image_2024-09-03_21-06-11.png?alt=media&token=413da6b3-a070-4229-9632-a04b70e78eb1\",\"title\":\"Arabic\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://firebasestorage.googleapis.com/v0/b/datinger-e2bc1.appspot.com/o/image_2024-09-03_21-06-29.png?alt=media&token=45713e7e-7258-4c8d-b912-23d35d9902b8\",\"title\":\"Russian\"}')),
    LanguagesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://firebasestorage.googleapis.com/v0/b/datinger-e2bc1.appspot.com/o/image_2024-09-03_21-06-45.png?alt=media&token=7188e698-9ec0-4f9b-b85d-9ed137e1c81c\",\"title\":\"Japanese\"}'))
  ];
  List<LanguagesStruct> get Languages => _Languages;
  set Languages(List<LanguagesStruct> value) {
    _Languages = value;
    prefs.setStringList(
        'ff_Languages', value.map((x) => x.serialize()).toList());
  }

  void addToLanguages(LanguagesStruct value) {
    Languages.add(value);
    prefs.setStringList(
        'ff_Languages', _Languages.map((x) => x.serialize()).toList());
  }

  void removeFromLanguages(LanguagesStruct value) {
    Languages.remove(value);
    prefs.setStringList(
        'ff_Languages', _Languages.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromLanguages(int index) {
    Languages.removeAt(index);
    prefs.setStringList(
        'ff_Languages', _Languages.map((x) => x.serialize()).toList());
  }

  void updateLanguagesAtIndex(
    int index,
    LanguagesStruct Function(LanguagesStruct) updateFn,
  ) {
    Languages[index] = updateFn(_Languages[index]);
    prefs.setStringList(
        'ff_Languages', _Languages.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInLanguages(int index, LanguagesStruct value) {
    Languages.insert(index, value);
    prefs.setStringList(
        'ff_Languages', _Languages.map((x) => x.serialize()).toList());
  }

  List<String> _chatMessages = [];
  List<String> get chatMessages => _chatMessages;
  set chatMessages(List<String> value) {
    _chatMessages = value;
  }

  void addToChatMessages(String value) {
    chatMessages.add(value);
  }

  void removeFromChatMessages(String value) {
    chatMessages.remove(value);
  }

  void removeAtIndexFromChatMessages(int index) {
    chatMessages.removeAt(index);
  }

  void updateChatMessagesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    chatMessages[index] = updateFn(_chatMessages[index]);
  }

  void insertAtIndexInChatMessages(int index, String value) {
    chatMessages.insert(index, value);
  }

  bool _ThemeSystem = false;
  bool get ThemeSystem => _ThemeSystem;
  set ThemeSystem(bool value) {
    _ThemeSystem = value;
  }

  bool _ProfileView = false;
  bool get ProfileView => _ProfileView;
  set ProfileView(bool value) {
    _ProfileView = value;
  }

  int _Boosts = 1;
  int get Boosts => _Boosts;
  set Boosts(int value) {
    _Boosts = value;
  }

  String _LikesFiltersSelected = 'Newest';
  String get LikesFiltersSelected => _LikesFiltersSelected;
  set LikesFiltersSelected(String value) {
    _LikesFiltersSelected = value;
  }

  String _SelectedReport = '🚫 Spam or Scam';
  String get SelectedReport => _SelectedReport;
  set SelectedReport(String value) {
    _SelectedReport = value;
  }

  String _SelectedLanguageFlag = 'English 🇺🇸';
  String get SelectedLanguageFlag => _SelectedLanguageFlag;
  set SelectedLanguageFlag(String value) {
    _SelectedLanguageFlag = value;
  }

  int _userAge = 25;
  int get userAge => _userAge;
  set userAge(int value) {
    _userAge = value;
  }

  bool _ShoosenGender = false;
  bool get ShoosenGender => _ShoosenGender;
  set ShoosenGender(bool value) {
    _ShoosenGender = value;
  }

  int _Thememode = 0;
  int get Thememode => _Thememode;
  set Thememode(int value) {
    _Thememode = value;
  }

  int _sliderValue = 180;
  int get sliderValue => _sliderValue;
  set sliderValue(int value) {
    _sliderValue = value;
  }

  String _ttttttttttttttttttttttttt = 'tttttttttttttttttttttttttttttttttttttt';
  String get ttttttttttttttttttttttttt => _ttttttttttttttttttttttttt;
  set ttttttttttttttttttttttttt(String value) {
    _ttttttttttttttttttttttttt = value;
  }

  String _SelectedGender1 = '';
  String get SelectedGender1 => _SelectedGender1;
  set SelectedGender1(String value) {
    _SelectedGender1 = value;
  }

  String _SelectedGender2 = '';
  String get SelectedGender2 => _SelectedGender2;
  set SelectedGender2(String value) {
    _SelectedGender2 = value;
  }

  bool _SelectedZodiac = false;
  bool get SelectedZodiac => _SelectedZodiac;
  set SelectedZodiac(bool value) {
    _SelectedZodiac = value;
  }

  bool _SelectedFood = false;
  bool get SelectedFood => _SelectedFood;
  set SelectedFood(bool value) {
    _SelectedFood = value;
  }

  List<String> _SelectedLookingFor = [];
  List<String> get SelectedLookingFor => _SelectedLookingFor;
  set SelectedLookingFor(List<String> value) {
    _SelectedLookingFor = value;
  }

  void addToSelectedLookingFor(String value) {
    SelectedLookingFor.add(value);
  }

  void removeFromSelectedLookingFor(String value) {
    SelectedLookingFor.remove(value);
  }

  void removeAtIndexFromSelectedLookingFor(int index) {
    SelectedLookingFor.removeAt(index);
  }

  void updateSelectedLookingForAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    SelectedLookingFor[index] = updateFn(_SelectedLookingFor[index]);
  }

  void insertAtIndexInSelectedLookingFor(int index, String value) {
    SelectedLookingFor.insert(index, value);
  }

  String _SelectedRelationship = '';
  String get SelectedRelationship => _SelectedRelationship;
  set SelectedRelationship(String value) {
    _SelectedRelationship = value;
  }

  String _SelecteGoals = '';
  String get SelecteGoals => _SelecteGoals;
  set SelecteGoals(String value) {
    _SelecteGoals = value;
  }

  int _minAge = 0;
  int get minAge => _minAge;
  set minAge(int value) {
    _minAge = value;
  }

  int _maxAge = 0;
  int get maxAge => _maxAge;
  set maxAge(int value) {
    _maxAge = value;
  }

  List<String> _SelectedLanguages = [];
  List<String> get SelectedLanguages => _SelectedLanguages;
  set SelectedLanguages(List<String> value) {
    _SelectedLanguages = value;
  }

  void addToSelectedLanguages(String value) {
    SelectedLanguages.add(value);
  }

  void removeFromSelectedLanguages(String value) {
    SelectedLanguages.remove(value);
  }

  void removeAtIndexFromSelectedLanguages(int index) {
    SelectedLanguages.removeAt(index);
  }

  void updateSelectedLanguagesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    SelectedLanguages[index] = updateFn(_SelectedLanguages[index]);
  }

  void insertAtIndexInSelectedLanguages(int index, String value) {
    SelectedLanguages.insert(index, value);
  }

  String _SelectedEthnicity = '';
  String get SelectedEthnicity => _SelectedEthnicity;
  set SelectedEthnicity(String value) {
    _SelectedEthnicity = value;
  }

  String _SelectedAlcohol = '';
  String get SelectedAlcohol => _SelectedAlcohol;
  set SelectedAlcohol(String value) {
    _SelectedAlcohol = value;
  }

  String _SelectedSmoke = '';
  String get SelectedSmoke => _SelectedSmoke;
  set SelectedSmoke(String value) {
    _SelectedSmoke = value;
  }

  String _SelectedDegree = '';
  String get SelectedDegree => _SelectedDegree;
  set SelectedDegree(String value) {
    _SelectedDegree = value;
  }

  String _SelectedCareer = '';
  String get SelectedCareer => _SelectedCareer;
  set SelectedCareer(String value) {
    _SelectedCareer = value;
  }

  int _Navbar = 0;
  int get Navbar => _Navbar;
  set Navbar(int value) {
    _Navbar = value;
  }

  int _SelectedSegment = 1;
  int get SelectedSegment => _SelectedSegment;
  set SelectedSegment(int value) {
    _SelectedSegment = value;
  }

  int _SelectedPremium = 1;
  int get SelectedPremium => _SelectedPremium;
  set SelectedPremium(int value) {
    _SelectedPremium = value;
  }

  String _SelectedLanguage = 'English';
  String get SelectedLanguage => _SelectedLanguage;
  set SelectedLanguage(String value) {
    _SelectedLanguage = value;
  }

  int _SelectedBoost = 1;
  int get SelectedBoost => _SelectedBoost;
  set SelectedBoost(int value) {
    _SelectedBoost = value;
  }

  String _SelectedShareMyMood = '';
  String get SelectedShareMyMood => _SelectedShareMyMood;
  set SelectedShareMyMood(String value) {
    _SelectedShareMyMood = value;
  }

  List<String> _SelectedActivities = [];
  List<String> get SelectedActivities => _SelectedActivities;
  set SelectedActivities(List<String> value) {
    _SelectedActivities = value;
  }

  void addToSelectedActivities(String value) {
    SelectedActivities.add(value);
  }

  void removeFromSelectedActivities(String value) {
    SelectedActivities.remove(value);
  }

  void removeAtIndexFromSelectedActivities(int index) {
    SelectedActivities.removeAt(index);
  }

  void updateSelectedActivitiesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    SelectedActivities[index] = updateFn(_SelectedActivities[index]);
  }

  void insertAtIndexInSelectedActivities(int index, String value) {
    SelectedActivities.insert(index, value);
  }

  List<String> _SelectedFoodDrinks = [];
  List<String> get SelectedFoodDrinks => _SelectedFoodDrinks;
  set SelectedFoodDrinks(List<String> value) {
    _SelectedFoodDrinks = value;
  }

  void addToSelectedFoodDrinks(String value) {
    SelectedFoodDrinks.add(value);
  }

  void removeFromSelectedFoodDrinks(String value) {
    SelectedFoodDrinks.remove(value);
  }

  void removeAtIndexFromSelectedFoodDrinks(int index) {
    SelectedFoodDrinks.removeAt(index);
  }

  void updateSelectedFoodDrinksAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    SelectedFoodDrinks[index] = updateFn(_SelectedFoodDrinks[index]);
  }

  void insertAtIndexInSelectedFoodDrinks(int index, String value) {
    SelectedFoodDrinks.insert(index, value);
  }

  List<String> _SelectedSports = [];
  List<String> get SelectedSports => _SelectedSports;
  set SelectedSports(List<String> value) {
    _SelectedSports = value;
  }

  void addToSelectedSports(String value) {
    SelectedSports.add(value);
  }

  void removeFromSelectedSports(String value) {
    SelectedSports.remove(value);
  }

  void removeAtIndexFromSelectedSports(int index) {
    SelectedSports.removeAt(index);
  }

  void updateSelectedSportsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    SelectedSports[index] = updateFn(_SelectedSports[index]);
  }

  void insertAtIndexInSelectedSports(int index, String value) {
    SelectedSports.insert(index, value);
  }

  List<String> _SelectedGames = [];
  List<String> get SelectedGames => _SelectedGames;
  set SelectedGames(List<String> value) {
    _SelectedGames = value;
  }

  void addToSelectedGames(String value) {
    SelectedGames.add(value);
  }

  void removeFromSelectedGames(String value) {
    SelectedGames.remove(value);
  }

  void removeAtIndexFromSelectedGames(int index) {
    SelectedGames.removeAt(index);
  }

  void updateSelectedGamesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    SelectedGames[index] = updateFn(_SelectedGames[index]);
  }

  void insertAtIndexInSelectedGames(int index, String value) {
    SelectedGames.insert(index, value);
  }

  List<String> _SelectedMusic = [];
  List<String> get SelectedMusic => _SelectedMusic;
  set SelectedMusic(List<String> value) {
    _SelectedMusic = value;
  }

  void addToSelectedMusic(String value) {
    SelectedMusic.add(value);
  }

  void removeFromSelectedMusic(String value) {
    SelectedMusic.remove(value);
  }

  void removeAtIndexFromSelectedMusic(int index) {
    SelectedMusic.removeAt(index);
  }

  void updateSelectedMusicAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    SelectedMusic[index] = updateFn(_SelectedMusic[index]);
  }

  void insertAtIndexInSelectedMusic(int index, String value) {
    SelectedMusic.insert(index, value);
  }

  List<String> _SelectedFilmsBooks = [];
  List<String> get SelectedFilmsBooks => _SelectedFilmsBooks;
  set SelectedFilmsBooks(List<String> value) {
    _SelectedFilmsBooks = value;
  }

  void addToSelectedFilmsBooks(String value) {
    SelectedFilmsBooks.add(value);
  }

  void removeFromSelectedFilmsBooks(String value) {
    SelectedFilmsBooks.remove(value);
  }

  void removeAtIndexFromSelectedFilmsBooks(int index) {
    SelectedFilmsBooks.removeAt(index);
  }

  void updateSelectedFilmsBooksAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    SelectedFilmsBooks[index] = updateFn(_SelectedFilmsBooks[index]);
  }

  void insertAtIndexInSelectedFilmsBooks(int index, String value) {
    SelectedFilmsBooks.insert(index, value);
  }

  String _SelectedChildren = '';
  String get SelectedChildren => _SelectedChildren;
  set SelectedChildren(String value) {
    _SelectedChildren = value;
  }

  String _SelectedReligion = '';
  String get SelectedReligion => _SelectedReligion;
  set SelectedReligion(String value) {
    _SelectedReligion = value;
  }

  int _TripleSegment = 1;
  int get TripleSegment => _TripleSegment;
  set TripleSegment(int value) {
    _TripleSegment = value;
  }

  List<MatchesStruct> _MatchesList = [
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/fcpmqvhafg1v/46j5j5k57k57jnnnn.png\",\"name\":\"Emily\",\"age\":\"27\",\"location\":\"Los Angeles, USA\",\"flag\":\"🇺🇸\",\"isNew\":\"true\",\"isOnline\":\"true\",\"Message\":\"Hey! How’s your day going?\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/l1e5p3nbuhf1/45jhyj5322222.png\",\"name\":\"Sofia\",\"age\":\"24\",\"location\":\"London, UK\",\"flag\":\"🇬🇧\",\"isNew\":\"true\",\"Message\":\"Hope you’re having a good weekend.\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/rgb732itdjj4/5hw345h4h.png\",\"name\":\"Isabella\",\"age\":\"29\",\"location\":\"Toronto, Canada\",\"flag\":\"🇨🇦\",\"isOnline\":\"true\",\"Message\":\"Hi! Coffee or tea?\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/2l5n5pauq32y/46hj5yj5ju75u5.png\",\"name\":\"Hugo\",\"age\":\"29\",\"location\":\"Turin, Italy\",\"flag\":\"🇮🇹\",\"Message\":\"Have you traveled anywhere cool lately?\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/ze84xwqhfju9/5uk65tj5rh3eh.png\",\"name\":\"Olivia\",\"age\":\"23\",\"location\":\"Berlin, Germany\",\"flag\":\"🇩🇪\",\"isNew\":\"true\",\"Message\":\"I do! My specialty is pasta\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/ocazosakge06/th3q35hr335g3.png\",\"name\":\"Emma\",\"age\":\"26\",\"location\":\"Madrid, Spain\",\"flag\":\"🇪🇸\",\"Message\":\"Seen any good shows on Netflix?\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/bizvstnam728/tw246y7j45j65jhr4jn.png\",\"name\":\"Chloe\",\"age\":\"22\",\"location\":\"Amsterdam, Netherlands\",\"flag\":\"🇳🇱\",\"Message\":\"What’s one thing you can’t live without?\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/8s61u4o3g386/w45tgthyj56.png\",\"name\":\"Lily\",\"age\":\"25\",\"location\":\"Stockholm, Sweden\",\"flag\":\"🇸🇪\",\"isNew\":\"true\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/1n3fpxygpq1k/w46htyjnt6k5erj7.png\",\"name\":\"Zoe\",\"age\":\"31\",\"location\":\"Los Angeles, USA\",\"flag\":\"🇺🇸\",\"isOnline\":\"true\",\"Message\":\"Definitely coffee ☕\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/wrtnmxukaini/35hyjt6u76j.png\",\"name\":\"Amelia\",\"age\":\"24\",\"location\":\"Manchester, UK\",\"flag\":\"🇬🇧\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/lpqnb27251v1/3t243y5464yh5rhy.png\",\"name\":\"Oliver\",\"age\":\"27\",\"location\":\"Seville, Spain\",\"flag\":\"🇪🇸\",\"isNew\":\"true\",\"Message\":\"Heading to Italy next month!\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/f0qravet7ayh/3th4j675j65j.png\",\"name\":\"Elena\",\"age\":\"27\",\"location\":\"Bristol, UK\",\"flag\":\"🇬🇧\",\"isNew\":\"true\",\"Message\":\"What music are you into?\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/3qmjqs7d2a12/4j4yr6h46thth.png\",\"name\":\"Natalia\",\"age\":\"24\",\"location\":\"Montreal, Canada\",\"flag\":\"🇨🇦\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/c0d33fxzw8wt/35y46h4jvsdfsfddf.png\",\"name\":\"Mateo\",\"age\":\"28\",\"location\":\"Lyon, France\",\"flag\":\"🇫🇷\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/mzvl30fkrxmu/35hjyj565j.png\",\"name\":\"Valentina\",\"age\":\"27\",\"location\":\"Nice, France\",\"flag\":\"🇫🇷\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/3hkqu8mt7i6x/2w4gethe4h.png\",\"name\":\"Beatrice\",\"age\":\"29\",\"location\":\"New York, USA\",\"flag\":\"🇺🇸\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/wl8iqdfg5hrv/35ht4hyrj56j5r6j5j.png\",\"name\":\"Sarah\",\"age\":\"23\",\"location\":\"Edinburgh, UK\",\"flag\":\"🇬🇧\",\"isNew\":\"true\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/4ifduv772n3c/5364u46yy54t4t3.png\",\"name\":\"Lucas\",\"age\":\"30\",\"location\":\"Munich, Germany\",\"flag\":\"🇩🇪\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/f0098c363siy/35hrhn57j56j.png\",\"name\":\"Bella\",\"age\":\"28\",\"location\":\"Calgary, Canada\",\"flag\":\"🇨🇦\"}'))
  ];
  List<MatchesStruct> get MatchesList => _MatchesList;
  set MatchesList(List<MatchesStruct> value) {
    _MatchesList = value;
  }

  void addToMatchesList(MatchesStruct value) {
    MatchesList.add(value);
  }

  void removeFromMatchesList(MatchesStruct value) {
    MatchesList.remove(value);
  }

  void removeAtIndexFromMatchesList(int index) {
    MatchesList.removeAt(index);
  }

  void updateMatchesListAtIndex(
    int index,
    MatchesStruct Function(MatchesStruct) updateFn,
  ) {
    MatchesList[index] = updateFn(_MatchesList[index]);
  }

  void insertAtIndexInMatchesList(int index, MatchesStruct value) {
    MatchesList.insert(index, value);
  }

  List<MatchesStruct> _MatchesList2 = [
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/1uyn0kzju7hd/4633j5j5k57k57jnnnn.png\",\"name\":\"Sa*****\",\"age\":\"Hello World\",\"location\":\"Hello World\",\"flag\":\"Hello World\",\"isNew\":\"false\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/m52fnxrf4gku/46j5j55555k57k57jnnnn.png\",\"name\":\"Em****\",\"age\":\"Hello World\",\"location\":\"Hello World\",\"flag\":\"Hello World\",\"isNew\":\"true\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/rgb732itdjj4/5hw345h4h.png\",\"name\":\"Vi*****\",\"age\":\"Hello World\",\"location\":\"Hello World\",\"flag\":\"Hello World\",\"isNew\":\"false\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/24kwkjgynlfl/35h467777j56j66uuuu.png\",\"name\":\"Ol****\",\"age\":\"Hello World\",\"location\":\"Hello World\",\"flag\":\"Hello World\",\"isNew\":\"true\"}'))
  ];
  List<MatchesStruct> get MatchesList2 => _MatchesList2;
  set MatchesList2(List<MatchesStruct> value) {
    _MatchesList2 = value;
  }

  void addToMatchesList2(MatchesStruct value) {
    MatchesList2.add(value);
  }

  void removeFromMatchesList2(MatchesStruct value) {
    MatchesList2.remove(value);
  }

  void removeAtIndexFromMatchesList2(int index) {
    MatchesList2.removeAt(index);
  }

  void updateMatchesList2AtIndex(
    int index,
    MatchesStruct Function(MatchesStruct) updateFn,
  ) {
    MatchesList2[index] = updateFn(_MatchesList2[index]);
  }

  void insertAtIndexInMatchesList2(int index, MatchesStruct value) {
    MatchesList2.insert(index, value);
  }

  List<MatchesStruct> _SoulmatesList = [
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/fcpmqvhafg1v/46j5j5k57k57jnnnn.png\",\"name\":\"Emily\",\"age\":\"27\",\"location\":\"Los Angeles, USA\",\"flag\":\"🇺🇸\",\"isNew\":\"true\",\"index\":\"0\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/rgb732itdjj4/5hw345h4h.png\",\"name\":\"Amelia\",\"age\":\"24\",\"location\":\"Manchester, UK\",\"flag\":\"🇬🇧\",\"isNew\":\"true\",\"index\":\"1\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/q9mialmbpi5r/46j5j5k22257k57jnnnn.png\",\"name\":\"\",\"age\":\"\",\"location\":\"\",\"flag\":\"\",\"isNew\":\"false\",\"index\":\"2\"}')),
    MatchesStruct.fromSerializableMap(jsonDecode(
        '{\"img\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/amora-avb437/assets/24kwkjgynlfl/35h467777j56j66uuuu.png\",\"name\":\"\",\"age\":\"\",\"location\":\"\",\"flag\":\"\",\"isNew\":\"false\",\"index\":\"3\"}'))
  ];
  List<MatchesStruct> get SoulmatesList => _SoulmatesList;
  set SoulmatesList(List<MatchesStruct> value) {
    _SoulmatesList = value;
  }

  void addToSoulmatesList(MatchesStruct value) {
    SoulmatesList.add(value);
  }

  void removeFromSoulmatesList(MatchesStruct value) {
    SoulmatesList.remove(value);
  }

  void removeAtIndexFromSoulmatesList(int index) {
    SoulmatesList.removeAt(index);
  }

  void updateSoulmatesListAtIndex(
    int index,
    MatchesStruct Function(MatchesStruct) updateFn,
  ) {
    SoulmatesList[index] = updateFn(_SoulmatesList[index]);
  }

  void insertAtIndexInSoulmatesList(int index, MatchesStruct value) {
    SoulmatesList.insert(index, value);
  }

  bool _isHide = false;
  bool get isHide => _isHide;
  set isHide(bool value) {
    _isHide = value;
  }

  bool _GenderFilter = true;
  bool get GenderFilter => _GenderFilter;
  set GenderFilter(bool value) {
    _GenderFilter = value;
  }

  bool _ChatsTAB = false;
  bool get ChatsTAB => _ChatsTAB;
  set ChatsTAB(bool value) {
    _ChatsTAB = value;
  }

  bool _SwipeRightDone = false;
  bool get SwipeRightDone => _SwipeRightDone;
  set SwipeRightDone(bool value) {
    _SwipeRightDone = value;
  }

  bool _SwipeLeftDone = false;
  bool get SwipeLeftDone => _SwipeLeftDone;
  set SwipeLeftDone(bool value) {
    _SwipeLeftDone = value;
  }

  String _phone = '';
  String get phone => _phone;
  set phone(String value) {
    _phone = value;
  }

  String _userName = '';
  String get userName => _userName;
  set userName(String value) {
    _userName = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
