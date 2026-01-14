import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyC3rhSEXGcy_XwK2tymTZhsk4VVNdS34U0",
            authDomain: "desiyaar-54c53.firebaseapp.com",
            projectId: "desiyaar-54c53",
            storageBucket: "desiyaar-54c53.firebasestorage.app",
            messagingSenderId: "155650424768",
            appId: "1:155650424768:web:81417a750addc631a89225",
            measurementId: "G-PJVRBJYBSY"));
  } else {
    await Firebase.initializeApp();
  }
}
