import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/utils/id.dart';
import '../../domain/repositories/security_repository.dart';
import '../../../../l10n/l10n.dart';

/// Stores only a salted SHA-256 hash of the PIN — never the PIN itself.
class SecurityRepositoryImpl implements SecurityRepository {
  SecurityRepositoryImpl(this._prefs, this._auth);

  final SharedPreferences _prefs;
  final LocalAuthentication _auth;

  static const _hashKey = 'security.pinHash';
  static const _saltKey = 'security.pinSalt';

  @override
  bool get hasPin => _prefs.containsKey(_hashKey);

  @override
  Future<void> setPin(String pin) async {
    final salt = newId();
    await _prefs.setString(_saltKey, salt);
    await _prefs.setString(_hashKey, _hash(salt, pin));
  }

  @override
  bool verifyPin(String pin) {
    final salt = _prefs.getString(_saltKey);
    final hash = _prefs.getString(_hashKey);
    if (salt == null || hash == null) return false;
    return _hash(salt, pin) == hash;
  }

  @override
  Future<bool> canUseBiometrics() async {
    try {
      return await _auth.canCheckBiometrics && await _auth.isDeviceSupported();
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> authenticateWithBiometrics() async {
    try {
      return await _auth.authenticate(
        localizedReason: L10n.current.biometricReason,
        options: const AuthenticationOptions(biometricOnly: true, stickyAuth: true),
      );
    } catch (_) {
      return false;
    }
  }

  String _hash(String salt, String pin) =>
      sha256.convert(utf8.encode('$salt:$pin')).toString();
}
