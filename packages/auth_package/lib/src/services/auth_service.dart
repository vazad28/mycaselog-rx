import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:twitter_login/twitter_login.dart';

import '../models/auth_user.dart';

class AuthService {
  final firebase_auth.FirebaseAuth _firebaseAuth =
      firebase_auth.FirebaseAuth.instance;

  Stream<AuthUser> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((firebaseUser) {
      return firebaseUser == null ? AuthUser.anonymous : firebaseUser.toUser;
    });
  }

  // Google Sign-In
  Future<void> signInWithGoogle() async {
    final googleSignIn = GoogleSignIn();
    final googleUser = await googleSignIn.signIn();
    if (googleUser == null) return;

    final googleAuth = await googleUser.authentication;
    final credential = firebase_auth.GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    await _firebaseAuth.signInWithCredential(credential);
  }

  // Facebook Sign-In (Fixed)
  Future<void> signInWithFacebook() async {
    final loginResult = await FacebookAuth.instance.login();
    if (loginResult.status != LoginStatus.success) return;

    // Use tokenString instead of token
    final credential = firebase_auth.FacebookAuthProvider.credential(
      loginResult.accessToken!.tokenString,
    );

    await _firebaseAuth.signInWithCredential(credential);
  }

  // X (Twitter) Sign-In
  Future<void> signInWithTwitter() async {
    final twitterLogin = TwitterLogin(
      apiKey: 'your-twitter-api-key',
      apiSecretKey: 'your-twitter-api-secret',
      redirectURI: 'your-redirect-uri',
    );
    final authResult = await twitterLogin.login();
    if (authResult.status != TwitterLoginStatus.loggedIn) return null;

    final credential = firebase_auth.TwitterAuthProvider.credential(
      accessToken: authResult.authToken!,
      secret: authResult.authTokenSecret!,
    );

    await _firebaseAuth.signInWithCredential(credential);
  }

  // Sign out
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}

extension on firebase_auth.User {
  AuthUser get toUser {
    final creationTime = metadata.creationTime;
    final lastSignInTime = metadata.lastSignInTime;
    var isNewUser = false;

    if (creationTime != null && lastSignInTime != null) {
      final diff = lastSignInTime.difference(creationTime).inMilliseconds;
      isNewUser = diff < 10000;
    }

    return AuthUser(
      id: uid,
      email: email,
      emailVerified: emailVerified,
      name: displayName,
      photo: photoURL,
      isNewUser: isNewUser,
    );
  }
}
