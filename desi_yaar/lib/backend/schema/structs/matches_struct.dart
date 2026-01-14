// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MatchesStruct extends FFFirebaseStruct {
  MatchesStruct({
    String? img,
    String? name,
    String? age,
    String? location,
    String? flag,
    bool? isNew,
    int? index,
    bool? isOnline,
    String? message,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _img = img,
        _name = name,
        _age = age,
        _location = location,
        _flag = flag,
        _isNew = isNew,
        _index = index,
        _isOnline = isOnline,
        _message = message,
        super(firestoreUtilData);

  // "img" field.
  String? _img;
  String get img => _img ?? '';
  set img(String? val) => _img = val;

  bool hasImg() => _img != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "age" field.
  String? _age;
  String get age => _age ?? '';
  set age(String? val) => _age = val;

  bool hasAge() => _age != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  set location(String? val) => _location = val;

  bool hasLocation() => _location != null;

  // "flag" field.
  String? _flag;
  String get flag => _flag ?? '';
  set flag(String? val) => _flag = val;

  bool hasFlag() => _flag != null;

  // "isNew" field.
  bool? _isNew;
  bool get isNew => _isNew ?? false;
  set isNew(bool? val) => _isNew = val;

  bool hasIsNew() => _isNew != null;

  // "index" field.
  int? _index;
  int get index => _index ?? 0;
  set index(int? val) => _index = val;

  void incrementIndex(int amount) => index = index + amount;

  bool hasIndex() => _index != null;

  // "isOnline" field.
  bool? _isOnline;
  bool get isOnline => _isOnline ?? false;
  set isOnline(bool? val) => _isOnline = val;

  bool hasIsOnline() => _isOnline != null;

  // "Message" field.
  String? _message;
  String get message => _message ?? '';
  set message(String? val) => _message = val;

  bool hasMessage() => _message != null;

  static MatchesStruct fromMap(Map<String, dynamic> data) => MatchesStruct(
        img: data['img'] as String?,
        name: data['name'] as String?,
        age: data['age'] as String?,
        location: data['location'] as String?,
        flag: data['flag'] as String?,
        isNew: data['isNew'] as bool?,
        index: castToType<int>(data['index']),
        isOnline: data['isOnline'] as bool?,
        message: data['Message'] as String?,
      );

  static MatchesStruct? maybeFromMap(dynamic data) =>
      data is Map ? MatchesStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'img': _img,
        'name': _name,
        'age': _age,
        'location': _location,
        'flag': _flag,
        'isNew': _isNew,
        'index': _index,
        'isOnline': _isOnline,
        'Message': _message,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'img': serializeParam(
          _img,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'age': serializeParam(
          _age,
          ParamType.String,
        ),
        'location': serializeParam(
          _location,
          ParamType.String,
        ),
        'flag': serializeParam(
          _flag,
          ParamType.String,
        ),
        'isNew': serializeParam(
          _isNew,
          ParamType.bool,
        ),
        'index': serializeParam(
          _index,
          ParamType.int,
        ),
        'isOnline': serializeParam(
          _isOnline,
          ParamType.bool,
        ),
        'Message': serializeParam(
          _message,
          ParamType.String,
        ),
      }.withoutNulls;

  static MatchesStruct fromSerializableMap(Map<String, dynamic> data) =>
      MatchesStruct(
        img: deserializeParam(
          data['img'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        age: deserializeParam(
          data['age'],
          ParamType.String,
          false,
        ),
        location: deserializeParam(
          data['location'],
          ParamType.String,
          false,
        ),
        flag: deserializeParam(
          data['flag'],
          ParamType.String,
          false,
        ),
        isNew: deserializeParam(
          data['isNew'],
          ParamType.bool,
          false,
        ),
        index: deserializeParam(
          data['index'],
          ParamType.int,
          false,
        ),
        isOnline: deserializeParam(
          data['isOnline'],
          ParamType.bool,
          false,
        ),
        message: deserializeParam(
          data['Message'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'MatchesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MatchesStruct &&
        img == other.img &&
        name == other.name &&
        age == other.age &&
        location == other.location &&
        flag == other.flag &&
        isNew == other.isNew &&
        index == other.index &&
        isOnline == other.isOnline &&
        message == other.message;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([img, name, age, location, flag, isNew, index, isOnline, message]);
}

MatchesStruct createMatchesStruct({
  String? img,
  String? name,
  String? age,
  String? location,
  String? flag,
  bool? isNew,
  int? index,
  bool? isOnline,
  String? message,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    MatchesStruct(
      img: img,
      name: name,
      age: age,
      location: location,
      flag: flag,
      isNew: isNew,
      index: index,
      isOnline: isOnline,
      message: message,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

MatchesStruct? updateMatchesStruct(
  MatchesStruct? matches, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    matches
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addMatchesStructData(
  Map<String, dynamic> firestoreData,
  MatchesStruct? matches,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (matches == null) {
    return;
  }
  if (matches.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && matches.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final matchesData = getMatchesFirestoreData(matches, forFieldValue);
  final nestedData = matchesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = matches.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getMatchesFirestoreData(
  MatchesStruct? matches, [
  bool forFieldValue = false,
]) {
  if (matches == null) {
    return {};
  }
  final firestoreData = mapToFirestore(matches.toMap());

  // Add any Firestore field values
  matches.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getMatchesListFirestoreData(
  List<MatchesStruct>? matchess,
) =>
    matchess?.map((e) => getMatchesFirestoreData(e, true)).toList() ?? [];
