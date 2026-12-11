import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import 'app_config.dart';


const emulatorFirebaseOptions = FirebaseOptions(
  apiKey: 'demo-api-key',
  appId: '1:000000000000:web:0000000000000000',
  messagingSenderId: '000000000000',
  projectId: 'demo-sukoon',
);




Future<void> setUpFirebase({required FirebaseOptions realOptions}) async {
  if (AppConfig.useEmulators) {
    await Firebase.initializeApp(options: emulatorFirebaseOptions);
    FirebaseFirestore.instance.useFirestoreEmulator(AppConfig.emulatorHost, 8080);
    await FirebaseAuth.instance.useAuthEmulator(AppConfig.emulatorHost, 9099);
  } else {
    await Firebase.initializeApp(options: realOptions);
  }
}