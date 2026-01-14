import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/register/components/advice_for_photo/advice_for_photo_widget.dart';
import '/register/upload_image/upload_image_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'create_profile3_widget.dart' show CreateProfile3Widget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class CreateProfile3Model extends FlutterFlowModel<CreateProfile3Widget> {
  ///  Local state fields for this page.

  FFUploadedFile? img1;

  FFUploadedFile? img2;

  FFUploadedFile? img3;

  FFUploadedFile? img4;

  FFUploadedFile? img5;

  FFUploadedFile? img6;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Stores action output result for [Bottom Sheet - UploadImage] action in Container widget.
  FFUploadedFile? image1;
  bool isDataUploading_uploadDataKub = false;
  FFUploadedFile uploadedLocalFile_uploadDataKub =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataKub = '';

  // Stores action output result for [Backend Call - Read Document] action in Icon widget.
  UserRecord? img;
  // Stores action output result for [Bottom Sheet - UploadImage] action in Container widget.
  FFUploadedFile? image2;
  // Stores action output result for [Bottom Sheet - UploadImage] action in Container widget.
  FFUploadedFile? image3;
  // Stores action output result for [Bottom Sheet - UploadImage] action in Container widget.
  FFUploadedFile? image4;
  // Stores action output result for [Bottom Sheet - UploadImage] action in Container widget.
  FFUploadedFile? image5;
  // Stores action output result for [Bottom Sheet - UploadImage] action in Container widget.
  FFUploadedFile? image6;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
