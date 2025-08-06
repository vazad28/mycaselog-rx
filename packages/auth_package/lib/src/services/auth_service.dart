import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:twitter_login/twitter_login.dart';

import '../models/auth_user.dart';
part 'auth_failure.dart';

/// Auth Service call for calling sign in methods for
/// different OAUTH providers
class AuthService {
  AuthService({
    required firebase_auth.FirebaseAuth firebaseAuth,
    GoogleSignIn? googleSignIn,
  })  : _firebaseAuth = firebaseAuth,
        _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final firebase_auth.FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  Stream<AuthUser> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((firebaseUser) {
      return firebaseUser == null ? AuthUser.anonymous : firebaseUser.toUser;
    });
  }

  Future<void> signInWithGoogle() async {
    //print('signInWithGoogle called');
    try {
      // MUST be triggered from a user interaction (e.g., button tap)
      await _googleSignIn.initialize();
      //print('_googleSignIn initialized');

      /// *** IMPORTANT listen to the auth event before calling authenticate
      final authEventFuture = _googleSignIn.authenticationEvents.first;

      await _googleSignIn.authenticate();
      //print('_googleSignIn authenticated');

      final event = await authEventFuture;
      //print('_googleSignIn authenticationEvents first event fired');

      final user = switch (event) {
        GoogleSignInAuthenticationEventSignIn() => event.user,
        GoogleSignInAuthenticationEventSignOut() => null,
      };

      // Check for existing authorization.
      // #docregion CheckAuthorization
      final authorization =
          await user?.authorizationClient.authorizationForScopes(
        const [
          'https://www.googleapis.com/auth/userinfo.email',
          'https://www.googleapis.com/auth/userinfo.profile',
        ],
      );
      // #enddocregion CheckAuthorization
      if (user == null) {
        throw SignInCancelled();
      }

      if (authorization == null) {
        throw SignInFailure('Authorization failed');
      }
      final credential = firebase_auth.GoogleAuthProvider.credential(
        idToken: user.authentication.idToken,
      );

      await _firebaseAuth.signInWithCredential(credential);
    } on SignInCancelled {
      rethrow;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(SignInFailure(), stackTrace);
    }
  }

  // Facebook Sign-In (Fixed)
  Future<void> signInWithFacebook() async {
    try {
      final loginResult = await FacebookAuth.instance.login();
      if (loginResult.status == LoginStatus.cancelled) {
        throw SignInCancelled();
      } else if (loginResult.status == LoginStatus.failed) {
        throw SignInFailure(loginResult.message);
      }

      final accessToken = loginResult.accessToken?.tokenString;
      if (accessToken == null) {
        throw SignInFailure('Empty access token');
      }

      final credential =
          firebase_auth.FacebookAuthProvider.credential(accessToken);

      await _firebaseAuth.signInWithCredential(credential);
    } on SignInCancelled {
      rethrow;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        SignInFailure('FaceBook sign in failure'),
        stackTrace,
      );
    }
  }

  // X (Twitter) Sign-In
  Future<void> signInWithTwitter() async {
    try {
      final twitterLogin = TwitterLogin(
        apiKey: 'your-twitter-api-key',
        apiSecretKey: 'your-twitter-api-secret',
        redirectURI: 'your-redirect-uri',
      );
      final authResult = await twitterLogin.login();
      if (authResult.status != TwitterLoginStatus.loggedIn) return;

      final credential = firebase_auth.TwitterAuthProvider.credential(
        accessToken: authResult.authToken!,
        secret: authResult.authTokenSecret!,
      );

      await _firebaseAuth.signInWithCredential(credential);
    } on SignInCancelled {
      rethrow;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        SignInFailure('Twitter sign in failure'),
        stackTrace,
      );
    }
  }

  Future<void> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on firebase_auth.FirebaseAuthException catch (e, st) {
      throw SignInFailure(e.message, st);
    } on SignInCancelled {
      rethrow;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        SignInFailure('Email sign in failure'),
        stackTrace,
      );
    }
  }

  Future<void> signUpWithEmailPassword(
      {required String email, required String password,}) async {
    try {
      await _firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password,);
    } on firebase_auth.FirebaseAuthException {
      rethrow;
    } on SignInCancelled {
      rethrow;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        SignInFailure('Email sign in failure'),
        stackTrace,
      );
    }
  }

  Future<void> forgotPassword({required String email}) async {}

  Future<void> verifyEmail() async {}

  /// Sign in with Apple
  Future<void> signInWithApple() async {}

  // Sign out
  Future<void> signOut() => _firebaseAuth.signOut();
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
