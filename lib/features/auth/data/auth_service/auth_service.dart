import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class AuthService {
  static FirebaseAuth auth = FirebaseAuth.instance;

  static Future<UserCredential?> registernewuser({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await userCredential.user!.updateDisplayName(name);
      await userCredential.user!.reload();
      return userCredential;
    } on FirebaseException catch (e) {
      log(e.toString());
      print(e);
    }
  }

  static  login({
    required String email,
    required String password,
  }) async {
    try {
      return await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseException catch (e) {
      print(e);
       log(e.toString());
      
    }
  }
}
