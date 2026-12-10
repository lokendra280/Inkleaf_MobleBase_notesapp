import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

/// Google sign-in through Firebase Authentication.
///
/// Google Sign-In shows the native Android account picker; its ID token is
/// then exchanged for a Firebase session, which Firebase keeps between
/// launches. The web client ID comes from `google-services.json`.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({FirebaseAuth? auth, GoogleSignIn? google})
      : _auth = auth ?? FirebaseAuth.instance,
        _google = google ?? GoogleSignIn.instance;

  final FirebaseAuth _auth;
  final GoogleSignIn _google;
  Future<void>? _googleReady;

  @override
  bool get isAvailable => true;

  @override
  AppUser? get currentUser => _toUser(_auth.currentUser);

  @override
  Stream<AppUser?> get userChanges => _auth.userChanges().map(_toUser);

  @override
  Future<AppUser?> signInWithGoogle() async {
    try {
      await (_googleReady ??= _google.initialize());
      final account = await _google.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null) throw const AuthException(AuthFailure.failed);
      final result = await _auth.signInWithCredential(GoogleAuthProvider.credential(idToken: idToken));
      return _toUser(result.user);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled || e.code == GoogleSignInExceptionCode.interrupted) {
        return null;
      }
      throw const AuthException(AuthFailure.failed);
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.code == 'network-request-failed' ? AuthFailure.network : AuthFailure.failed);
    }
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
    // Forget the chosen account too, so next time the picker asks again.
    try {
      await (_googleReady ??= _google.initialize());
      await _google.signOut();
    } on GoogleSignInException {
      // Already signed out of Google; the Firebase session is what matters.
    }
  }

  static AppUser? _toUser(User? user) => user == null
      ? null
      : AppUser(id: user.uid, name: user.displayName, email: user.email, photoUrl: user.photoURL);
}

/// Used where sign-in isn't offered (iOS for now, or a build without
/// Firebase configured). Settings then hides the account card.
class UnavailableAuthRepository implements AuthRepository {
  const UnavailableAuthRepository();

  @override
  bool get isAvailable => false;

  @override
  AppUser? get currentUser => null;

  @override
  Stream<AppUser?> get userChanges => const Stream.empty();

  @override
  Future<AppUser?> signInWithGoogle() async => null;

  @override
  Future<void> signOut() async {}
}
