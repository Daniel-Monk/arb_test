import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  const AuthState(this.user);
  final User? user;

  bool get signedIn => user != null;
  bool get verified => user?.emailVerified ?? false;
}

class AuthController extends Notifier<AuthState> {
  FirebaseAuth get _auth => FirebaseAuth.instance;

  @override
  AuthState build() {
    final sub = _auth.userChanges().listen((user) => state = AuthState(user));
    ref.onDispose(sub.cancel);
    return AuthState(_auth.currentUser);
  }

  Future<void> signIn(String email, String password) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> register(String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await cred.user?.sendEmailVerification();
  }

  Future<void> resendVerification() async {
    await _auth.currentUser?.sendEmailVerification();
  }

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim());

  Future<bool> refreshVerification() async {
    final user = _auth.currentUser;
    if (user == null) {
      return false;
    }
    await user.reload();
    final fresh = _auth.currentUser;
    if (fresh?.emailVerified ?? false) {
      await fresh!.getIdToken(true);
    }
    state = AuthState(fresh);
    return fresh?.emailVerified ?? false;
  }

  Future<void> signOut() => _auth.signOut();
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

String describeAuthError(Object e) {
  if (e is FirebaseAuthException) {
    return switch (e.code) {
      'invalid-email' => 'That email address looks wrong.',
      'user-disabled' => 'This account has been disabled.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => 'Email or password is incorrect.',
      'email-already-in-use' => 'An account already exists for that email.',
      'weak-password' => 'Choose a stronger password (at least 8 characters).',
      'too-many-requests' =>
        'Too many attempts. Please wait a moment and try again.',
      'network-request-failed' =>
        'No connection. Signing in needs internet the first time.',
      _ => e.message ?? 'Something went wrong (${e.code}).',
    };
  }
  return 'Something went wrong. Please try again.';
}
