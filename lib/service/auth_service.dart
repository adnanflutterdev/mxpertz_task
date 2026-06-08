import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mxpertz_task/models/user_data.dart';
import 'package:mxpertz_task/notifier/is_signin_executed.dart';

class AuthService {
  AuthService._();

  static Future<bool> googleSignin(BuildContext context) async {
    try {
      await GoogleSignIn.instance.initialize(serverClientId: '1001271810602-kcrcr1f7ieosre9agn2e1pqpujcvb38n.apps.googleusercontent.com');
      GoogleSignInAccount? googleUser = await GoogleSignIn.instance
          .authenticate();
      OAuthCredential oAuthCredential = GoogleAuthProvider.credential(
        idToken: googleUser.authentication.idToken,
      );

      UserCredential credential = await FirebaseAuth.instance
          .signInWithCredential(oAuthCredential);

      final users = FirebaseFirestore.instance.collection('users');

      if (credential.user != null) {
        User user = credential.user!;
        final uid = user.uid;
        final doc = await users.doc(uid).get();
        if (!doc.exists) {
          UserData userData = UserData(
            name: user.displayName ?? 'Name',
            email: user.email ?? 'Email',
            phone: user.phoneNumber,
          );
          users.doc(uid).set(userData.toMap());
        }
        isSigninExecuted.value = true;
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
