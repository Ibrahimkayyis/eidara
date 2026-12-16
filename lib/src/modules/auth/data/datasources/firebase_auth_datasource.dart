import 'package:eidara/src/core/error/exceptions.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

@lazySingleton
class FirebaseAuthDataSource {
  FirebaseAuthDataSource(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;
  bool _googleInitialized = false;

  AuthUser? get currentUser => _mapUser(_firebaseAuth.currentUser);

  Stream<AuthUser?> watchAuthState() =>
      _firebaseAuth.authStateChanges().map(_mapUser);

  Future<AuthUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = _mapUser(credential.user);
      if (user == null) {
        throw const AuthException('Authentication failed.', 'null-user');
      }
      return user;
    } on FirebaseAuthException catch (e) {
      // Never leak whether email or password specifically failed (PRD F1).
      throw AuthException('Invalid credentials or network error.', e.code);
    }
  }

  Future<AuthUser> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final trimmedName = fullName.trim();
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final firebaseUser = credential.user;
      if (firebaseUser == null) {
        throw const AuthException('Registration failed.', 'null-user');
      }
      if (trimmedName.isNotEmpty) {
        await firebaseUser.updateDisplayName(trimmedName);
      }
      return AuthUser(
        uid: firebaseUser.uid,
        email: firebaseUser.email,
        displayName: trimmedName.isNotEmpty
            ? trimmedName
            : firebaseUser.displayName,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Registration failed.', e.code);
    }
  }

  Future<AuthUser> signInWithGoogle() async {
    try {
      if (!_googleInitialized) {
        await GoogleSignIn.instance.initialize();
        _googleInitialized = true;
      }
      final account = await GoogleSignIn.instance.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null) {
        throw const AuthException('Missing Google ID token.', 'missing-token');
      }
      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );
      final user = _mapUser(userCredential.user);
      if (user == null) {
        throw const AuthException('Google sign-in failed.', 'null-user');
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Google sign-in failed.', e.code);
    } on GoogleSignInException catch (e) {
      throw AuthException(
        e.description ?? 'Google sign-in cancelled or failed.',
        e.code.name,
      );
    }
  }

  Future<AuthUser> signInWithApple() async {
    if (defaultTargetPlatform != TargetPlatform.iOS &&
        defaultTargetPlatform != TargetPlatform.macOS) {
      throw const AuthException(
        'Sign in with Apple is only supported on Apple platforms.',
        'unsupported-platform',
      );
    }
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      final oauthCredential = OAuthProvider('apple.com').credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );
      final userCredential = await _firebaseAuth.signInWithCredential(
        oauthCredential,
      );
      final user = _mapUser(userCredential.user);
      if (user == null) {
        throw const AuthException('Apple sign-in failed.', 'null-user');
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Apple sign-in failed.', e.code);
    }
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      // Never leak whether an email is registered (PRD F1 / UF-02).
      if (e.code == 'user-not-found') return;
      throw AuthException(
        e.message ?? 'Unable to send reset link. Please try again.',
        e.code,
      );
    }
  }

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
    if (_googleInitialized) {
      await GoogleSignIn.instance.signOut();
    }
  }

  AuthUser? _mapUser(User? user) {
    if (user == null) return null;
    return AuthUser(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
    );
  }
}
