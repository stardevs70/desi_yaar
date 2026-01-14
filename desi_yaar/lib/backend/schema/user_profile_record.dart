import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserProfileRecord extends FirestoreRecord {
  UserProfileRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "UserPreference" field.
  String? _userPreference;
  String get userPreference => _userPreference ?? '';
  bool hasUserPreference() => _userPreference != null;

  // "SelectedZoiac" field.
  bool? _selectedZoiac;
  bool get selectedZoiac => _selectedZoiac ?? false;
  bool hasSelectedZoiac() => _selectedZoiac != null;

  void _initializeFields() {
    _userPreference = snapshotData['UserPreference'] as String?;
    _selectedZoiac = snapshotData['SelectedZoiac'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('UserProfile');

  static Stream<UserProfileRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserProfileRecord.fromSnapshot(s));

  static Future<UserProfileRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserProfileRecord.fromSnapshot(s));

  static UserProfileRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UserProfileRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserProfileRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserProfileRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserProfileRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserProfileRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserProfileRecordData({
  String? userPreference,
  bool? selectedZoiac,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'UserPreference': userPreference,
      'SelectedZoiac': selectedZoiac,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserProfileRecordDocumentEquality implements Equality<UserProfileRecord> {
  const UserProfileRecordDocumentEquality();

  @override
  bool equals(UserProfileRecord? e1, UserProfileRecord? e2) {
    return e1?.userPreference == e2?.userPreference &&
        e1?.selectedZoiac == e2?.selectedZoiac;
  }

  @override
  int hash(UserProfileRecord? e) =>
      const ListEquality().hash([e?.userPreference, e?.selectedZoiac]);

  @override
  bool isValidKey(Object? o) => o is UserProfileRecord;
}
