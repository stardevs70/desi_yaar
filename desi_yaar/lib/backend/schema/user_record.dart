import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserRecord extends FirestoreRecord {
  UserRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "DOB" field.
  DateTime? _dob;
  DateTime? get dob => _dob;
  bool hasDob() => _dob != null;

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  bool hasAge() => _age != null;

  // "Location" field.
  LatLng? _location;
  LatLng? get location => _location;
  bool hasLocation() => _location != null;

  // "Gender1" field.
  String? _gender1;
  String get gender1 => _gender1 ?? '';
  bool hasGender1() => _gender1 != null;

  // "Gender2" field.
  String? _gender2;
  String get gender2 => _gender2 ?? '';
  bool hasGender2() => _gender2 != null;

  // "SelectedZoiac" field.
  bool? _selectedZoiac;
  bool get selectedZoiac => _selectedZoiac ?? false;
  bool hasSelectedZoiac() => _selectedZoiac != null;

  // "foodPreference" field.
  bool? _foodPreference;
  bool get foodPreference => _foodPreference ?? false;
  bool hasFoodPreference() => _foodPreference != null;

  // "selectedlookingfor" field.
  List<String>? _selectedlookingfor;
  List<String> get selectedlookingfor => _selectedlookingfor ?? const [];
  bool hasSelectedlookingfor() => _selectedlookingfor != null;

  // "prefredage" field.
  int? _prefredage;
  int get prefredage => _prefredage ?? 0;
  bool hasPrefredage() => _prefredage != null;

  // "relationshipStatus" field.
  String? _relationshipStatus;
  String get relationshipStatus => _relationshipStatus ?? '';
  bool hasRelationshipStatus() => _relationshipStatus != null;

  // "datingGoals" field.
  String? _datingGoals;
  String get datingGoals => _datingGoals ?? '';
  bool hasDatingGoals() => _datingGoals != null;

  // "minAge" field.
  int? _minAge;
  int get minAge => _minAge ?? 0;
  bool hasMinAge() => _minAge != null;

  // "maxAge" field.
  int? _maxAge;
  int get maxAge => _maxAge ?? 0;
  bool hasMaxAge() => _maxAge != null;

  // "tallHeigth" field.
  int? _tallHeigth;
  int get tallHeigth => _tallHeigth ?? 0;
  bool hasTallHeigth() => _tallHeigth != null;

  // "selectedLanguages" field.
  List<String>? _selectedLanguages;
  List<String> get selectedLanguages => _selectedLanguages ?? const [];
  bool hasSelectedLanguages() => _selectedLanguages != null;

  // "selectedEthencity" field.
  String? _selectedEthencity;
  String get selectedEthencity => _selectedEthencity ?? '';
  bool hasSelectedEthencity() => _selectedEthencity != null;

  // "img1" field.
  String? _img1;
  String get img1 => _img1 ?? '';
  bool hasImg1() => _img1 != null;

  // "img2" field.
  String? _img2;
  String get img2 => _img2 ?? '';
  bool hasImg2() => _img2 != null;

  // "img3" field.
  String? _img3;
  String get img3 => _img3 ?? '';
  bool hasImg3() => _img3 != null;

  // "img4" field.
  String? _img4;
  String get img4 => _img4 ?? '';
  bool hasImg4() => _img4 != null;

  // "img5" field.
  String? _img5;
  String get img5 => _img5 ?? '';
  bool hasImg5() => _img5 != null;

  // "img6" field.
  String? _img6;
  String get img6 => _img6 ?? '';
  bool hasImg6() => _img6 != null;

  // "userDrink" field.
  String? _userDrink;
  String get userDrink => _userDrink ?? '';
  bool hasUserDrink() => _userDrink != null;

  // "userSmoke" field.
  String? _userSmoke;
  String get userSmoke => _userSmoke ?? '';
  bool hasUserSmoke() => _userSmoke != null;

  // "userEdu" field.
  String? _userEdu;
  String get userEdu => _userEdu ?? '';
  bool hasUserEdu() => _userEdu != null;

  // "userWork" field.
  String? _userWork;
  String get userWork => _userWork ?? '';
  bool hasUserWork() => _userWork != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _dob = snapshotData['DOB'] as DateTime?;
    _age = castToType<int>(snapshotData['age']);
    _location = snapshotData['Location'] as LatLng?;
    _gender1 = snapshotData['Gender1'] as String?;
    _gender2 = snapshotData['Gender2'] as String?;
    _selectedZoiac = snapshotData['SelectedZoiac'] as bool?;
    _foodPreference = snapshotData['foodPreference'] as bool?;
    _selectedlookingfor = getDataList(snapshotData['selectedlookingfor']);
    _prefredage = castToType<int>(snapshotData['prefredage']);
    _relationshipStatus = snapshotData['relationshipStatus'] as String?;
    _datingGoals = snapshotData['datingGoals'] as String?;
    _minAge = castToType<int>(snapshotData['minAge']);
    _maxAge = castToType<int>(snapshotData['maxAge']);
    _tallHeigth = castToType<int>(snapshotData['tallHeigth']);
    _selectedLanguages = getDataList(snapshotData['selectedLanguages']);
    _selectedEthencity = snapshotData['selectedEthencity'] as String?;
    _img1 = snapshotData['img1'] as String?;
    _img2 = snapshotData['img2'] as String?;
    _img3 = snapshotData['img3'] as String?;
    _img4 = snapshotData['img4'] as String?;
    _img5 = snapshotData['img5'] as String?;
    _img6 = snapshotData['img6'] as String?;
    _userDrink = snapshotData['userDrink'] as String?;
    _userSmoke = snapshotData['userSmoke'] as String?;
    _userEdu = snapshotData['userEdu'] as String?;
    _userWork = snapshotData['userWork'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('User');

  static Stream<UserRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserRecord.fromSnapshot(s));

  static Future<UserRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserRecord.fromSnapshot(s));

  static UserRecord fromSnapshot(DocumentSnapshot snapshot) => UserRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  DateTime? dob,
  int? age,
  LatLng? location,
  String? gender1,
  String? gender2,
  bool? selectedZoiac,
  bool? foodPreference,
  int? prefredage,
  String? relationshipStatus,
  String? datingGoals,
  int? minAge,
  int? maxAge,
  int? tallHeigth,
  String? selectedEthencity,
  String? img1,
  String? img2,
  String? img3,
  String? img4,
  String? img5,
  String? img6,
  String? userDrink,
  String? userSmoke,
  String? userEdu,
  String? userWork,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'DOB': dob,
      'age': age,
      'Location': location,
      'Gender1': gender1,
      'Gender2': gender2,
      'SelectedZoiac': selectedZoiac,
      'foodPreference': foodPreference,
      'prefredage': prefredage,
      'relationshipStatus': relationshipStatus,
      'datingGoals': datingGoals,
      'minAge': minAge,
      'maxAge': maxAge,
      'tallHeigth': tallHeigth,
      'selectedEthencity': selectedEthencity,
      'img1': img1,
      'img2': img2,
      'img3': img3,
      'img4': img4,
      'img5': img5,
      'img6': img6,
      'userDrink': userDrink,
      'userSmoke': userSmoke,
      'userEdu': userEdu,
      'userWork': userWork,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserRecordDocumentEquality implements Equality<UserRecord> {
  const UserRecordDocumentEquality();

  @override
  bool equals(UserRecord? e1, UserRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.dob == e2?.dob &&
        e1?.age == e2?.age &&
        e1?.location == e2?.location &&
        e1?.gender1 == e2?.gender1 &&
        e1?.gender2 == e2?.gender2 &&
        e1?.selectedZoiac == e2?.selectedZoiac &&
        e1?.foodPreference == e2?.foodPreference &&
        listEquality.equals(e1?.selectedlookingfor, e2?.selectedlookingfor) &&
        e1?.prefredage == e2?.prefredage &&
        e1?.relationshipStatus == e2?.relationshipStatus &&
        e1?.datingGoals == e2?.datingGoals &&
        e1?.minAge == e2?.minAge &&
        e1?.maxAge == e2?.maxAge &&
        e1?.tallHeigth == e2?.tallHeigth &&
        listEquality.equals(e1?.selectedLanguages, e2?.selectedLanguages) &&
        e1?.selectedEthencity == e2?.selectedEthencity &&
        e1?.img1 == e2?.img1 &&
        e1?.img2 == e2?.img2 &&
        e1?.img3 == e2?.img3 &&
        e1?.img4 == e2?.img4 &&
        e1?.img5 == e2?.img5 &&
        e1?.img6 == e2?.img6 &&
        e1?.userDrink == e2?.userDrink &&
        e1?.userSmoke == e2?.userSmoke &&
        e1?.userEdu == e2?.userEdu &&
        e1?.userWork == e2?.userWork;
  }

  @override
  int hash(UserRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.dob,
        e?.age,
        e?.location,
        e?.gender1,
        e?.gender2,
        e?.selectedZoiac,
        e?.foodPreference,
        e?.selectedlookingfor,
        e?.prefredage,
        e?.relationshipStatus,
        e?.datingGoals,
        e?.minAge,
        e?.maxAge,
        e?.tallHeigth,
        e?.selectedLanguages,
        e?.selectedEthencity,
        e?.img1,
        e?.img2,
        e?.img3,
        e?.img4,
        e?.img5,
        e?.img6,
        e?.userDrink,
        e?.userSmoke,
        e?.userEdu,
        e?.userWork
      ]);

  @override
  bool isValidKey(Object? o) => o is UserRecord;
}
