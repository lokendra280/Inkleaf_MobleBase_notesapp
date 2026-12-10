import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/security_usecases.dart';

enum PinMode { verify, create }

enum PinStep { enter, confirm, success }

/// Why the last entry was rejected; the page words it in the app's language.
enum PinError { wrongPin, mismatch }

class PinState extends Equatable {
  const PinState({
    required this.mode,
    this.step = PinStep.enter,
    this.entered = '',
    this.error,
    this.biometricAvailable = false,
    this.attempt = 0,
  });

  final PinMode mode;
  final PinStep step;
  final String entered;
  final PinError? error;
  final bool biometricAvailable;

  /// Bumped on every wrong entry so the view can play a shake once per failure.
  final int attempt;

  bool get isVerify => mode == PinMode.verify;

  PinState copyWith({
    PinStep? step,
    String? entered,
    PinError? Function()? error,
    bool? biometricAvailable,
    int? attempt,
  }) =>
      PinState(
        mode: mode,
        step: step ?? this.step,
        entered: entered ?? this.entered,
        error: error != null ? error() : this.error,
        biometricAvailable: biometricAvailable ?? this.biometricAvailable,
        attempt: attempt ?? this.attempt,
      );

  @override
  List<Object?> get props => [mode, step, entered, error, biometricAvailable, attempt];
}

/// Drives the 4-digit PIN pad: verifying an existing PIN, or creating one
/// with a confirmation step.
class PinCubit extends Cubit<PinState> {
  PinCubit({
    required PinMode mode,
    required VerifyPin verifyPin,
    required SetPin setPin,
    required CanUseBiometrics canUseBiometrics,
    required AuthenticateWithBiometrics authenticate,
  })  : _verify = verifyPin,
        _setPin = setPin,
        _canUseBiometrics = canUseBiometrics,
        _authenticate = authenticate,
        super(PinState(mode: mode));

  static const length = 4;

  final VerifyPin _verify;
  final SetPin _setPin;
  final CanUseBiometrics _canUseBiometrics;
  final AuthenticateWithBiometrics _authenticate;
  String? _firstEntry;

  /// Offers biometrics when verifying, if the user turned them on.
  Future<void> init({required bool biometricEnabled}) async {
    if (!state.isVerify || !biometricEnabled) return;
    final ok = await _canUseBiometrics();
    if (isClosed || !ok) return;
    emit(state.copyWith(biometricAvailable: true));
    await authenticateWithBiometrics();
  }

  Future<void> authenticateWithBiometrics() async {
    if (!state.biometricAvailable || state.step == PinStep.success) return;
    final ok = await _authenticate();
    if (!isClosed && ok) emit(state.copyWith(step: PinStep.success));
  }

  Future<void> digit(String d) async {
    if (state.entered.length >= length || state.step == PinStep.success) return;
    final entered = state.entered + d;
    emit(state.copyWith(entered: entered, error: () => null));
    if (entered.length == length) {
      // Let the last dot fill in before reacting.
      await Future<void>.delayed(const Duration(milliseconds: 120));
      if (!isClosed) await _submit(entered);
    }
  }

  void backspace() {
    if (state.entered.isEmpty) return;
    emit(state.copyWith(entered: state.entered.substring(0, state.entered.length - 1)));
  }

  Future<void> _submit(String pin) async {
    if (state.isVerify) {
      if (_verify(pin)) {
        emit(state.copyWith(step: PinStep.success));
      } else {
        _fail(PinError.wrongPin);
      }
      return;
    }

    if (_firstEntry == null) {
      _firstEntry = pin;
      emit(state.copyWith(step: PinStep.confirm, entered: ''));
    } else if (_firstEntry == pin) {
      await _setPin(pin);
      if (!isClosed) emit(state.copyWith(step: PinStep.success));
    } else {
      _firstEntry = null;
      _fail(PinError.mismatch, step: PinStep.enter);
    }
  }

  void _fail(PinError reason, {PinStep? step}) => emit(state.copyWith(
        step: step,
        entered: '',
        error: () => reason,
        attempt: state.attempt + 1,
      ));
}
