abstract interface class SecurityRepository {
  bool get hasPin;
  Future<void> setPin(String pin);
  bool verifyPin(String pin);
  Future<bool> canUseBiometrics();
  Future<bool> authenticateWithBiometrics();
}
