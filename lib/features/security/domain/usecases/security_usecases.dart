import '../repositories/security_repository.dart';

class HasPin {
  const HasPin(this._repo);
  final SecurityRepository _repo;

  bool call() => _repo.hasPin;
}

class SetPin {
  const SetPin(this._repo);
  final SecurityRepository _repo;

  Future<void> call(String pin) {
    if (!RegExp(r'^\d{4}$').hasMatch(pin)) {
      throw ArgumentError('PIN must be exactly 4 digits');
    }
    return _repo.setPin(pin);
  }
}

class VerifyPin {
  const VerifyPin(this._repo);
  final SecurityRepository _repo;

  bool call(String pin) => _repo.verifyPin(pin);
}

class CanUseBiometrics {
  const CanUseBiometrics(this._repo);
  final SecurityRepository _repo;

  Future<bool> call() => _repo.canUseBiometrics();
}

class AuthenticateWithBiometrics {
  const AuthenticateWithBiometrics(this._repo);
  final SecurityRepository _repo;

  Future<bool> call() => _repo.authenticateWithBiometrics();
}
