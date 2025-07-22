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
  final firebase_auth.FirebaseAuth _firebaseAuth =
      firebase_auth.FirebaseAuth.instance;

  Stream<AuthUser> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((firebaseUser) {
      return firebaseUser == null ? AuthUser.anonymous : firebaseUser.toUser;
    });
  }

  // String _errorMessageFromSignInException(GoogleSignInException e) {
  //   // In practice, an application should likely have specific handling for most
  //   // or all of the, but for simplicity this just handles cancel, and reports
  //   // the rest as generic errors.
  //   return switch (e.code) {
  //     GoogleSignInExceptionCode.canceled => 'Sign in canceled',
  //     _ => 'GoogleSignInException ${e.code}: ${e.description}',
  //   };
  // }

  // Future<void> signInWithGoogle() async {
  //   try {
  //     final signIn = GoogleSignIn.instance;

  //     await signIn.initialize();
  //     print('sign in initialized');

  //     signIn.authenticationEvents.listen((event) async {
  //       print('GoogleSignIn event - $event');
  //       final user = switch (event) {
  //         GoogleSignInAuthenticationEventSignIn() => event.user,
  //         GoogleSignInAuthenticationEventSignOut() => null,
  //       };
  //       print(user?.id);
  //     }).onError((err) {
  //       final errorMessage = err is GoogleSignInException
  //           ? _errorMessageFromSignInException(err)
  //           : 'Unknown error: $err';
  //       print(errorMessage);
  //     });

  //     await signIn.attemptLightweightAuthentication(); // or signIn.signIn();
  //   } catch (err) {
  //     print(err);
  //   }
  // }

  // Google Sign-In
  // Future<void> signInWithGoogleFuture() async {
  //   try {
  //     final googleSignIn = GoogleSignIn.instance;

  //     await googleSignIn.initialize();
  //     print('GoogleSignIn initialized');
  //     final googleSignInEvent = await googleSignIn.authenticationEvents.first;
  //     // .listen(_handleAuthenticationEvent)
  //     // .onError(_handleAuthenticationError);

  //     final googleUser = // ...
  //         // #enddocregion CheckAuthorization
  //         switch (googleSignInEvent) {
  //       GoogleSignInAuthenticationEventSignIn() => googleSignInEvent.user,
  //       GoogleSignInAuthenticationEventSignOut() => null,
  //     };
  //     print('googleUser obtained from signinevents');

  //     if (googleUser == null) {
  //       throw SignInCancelled();
  //     }

  //     final googleAuth = googleUser.authentication;
  //     final credential = firebase_auth.GoogleAuthProvider.credential(
  //       // accessToken: googleAuth.accessToken,
  //       idToken: googleAuth.idToken,
  //     );
  //     await _firebaseAuth.signInWithCredential(credential);
  //   } on SignInCancelled {
  //     rethrow;
  //   } catch (error, stackTrace) {
  //     print(error.toString());
  //     Error.throwWithStackTrace(
  //       SignInFailure(),
  //       stackTrace,
  //     );
  //   }
  // }

  // // Google Sign-In
  // Future<void> signInWithGoogle() async {
  //   try {
  //     final googleSignIn = GoogleSignIn();
  //     final googleUser = await googleSignIn.signIn();
  //     if (googleUser == null) {
  //       throw SignInCancelled();
  //     }

  //     final googleAuth = await googleUser.authentication;
  //     final credential = firebase_auth.GoogleAuthProvider.credential(
  //       accessToken: googleAuth.accessToken,
  //       idToken: googleAuth.idToken,
  //     );
  //     await _firebaseAuth.signInWithCredential(credential);
  //   } on SignInCancelled {
  //     rethrow;
  //   } catch (error, stackTrace) {
  //     Error.throwWithStackTrace(
  //       SignInFailure(),
  //       stackTrace,
  //     );
  //   }
  // }

  Future<void> signInWithGoogle() async {
    final googleSignIn = GoogleSignIn.instance;
    try {
      // MUST be triggered from a user interaction (e.g., button tap)
      await googleSignIn.initialize();

      // This replaces `signIn()` from older versions
      await googleSignIn.authenticate();

      // Wait for authentication result
      final event = await googleSignIn.authenticationEvents.first;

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
        //accessToken: user.authentication.,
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
