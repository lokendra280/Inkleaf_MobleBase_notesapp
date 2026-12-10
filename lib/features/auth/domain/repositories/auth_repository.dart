import '../entities/app_user.dart';

/// Why a sign-in attempt didn't finish. A cancelled picker is not an error.
enum AuthFailure { network, failed }

class AuthException implements Exception {
  const AuthException(this.failure);

  final AuthFailure failure;
}

/// Optional account sign-in. Inkleaf works fully without it.
abstract interface class AuthRepository {
  /// False where sign-in isn't offered: not Android yet, or Firebase isn't
  /// configured for this build.
  bool get isAvailable;

  AppUser? get currentUser;

  /// Emits whenever someone signs in or out, including restored sessions.
  Stream<AppUser?> get userChanges;

  /// Shows the Google account picker. Returns null if the person cancels;
  /// throws [AuthException] if sign-in fails.
  Future<AppUser?> signInWithGoogle();

  Future<void> signOut();
}
