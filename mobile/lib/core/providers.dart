import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'clock.dart';



/// Firebase sign-in (Authentication).
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) => FirebaseAuth.instance);

/// The Firestore database.
final firestoreProvider = Provider<FirebaseFirestore>((ref) => FirebaseFirestore.instance);

final clockProvider = Provider<Clock>((ref) => const SystemClock());