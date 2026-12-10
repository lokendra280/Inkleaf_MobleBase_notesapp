import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../security/domain/usecases/security_usecases.dart';

class SettingsStatus extends Equatable {
  const SettingsStatus({this.hasPin = false, this.biometricsAvailable = false, this.version});

  final bool hasPin;
  final bool biometricsAvailable;
  final String? version;

  SettingsStatus copyWith({bool? hasPin, bool? biometricsAvailable, String? version}) => SettingsStatus(
        hasPin: hasPin ?? this.hasPin,
        biometricsAvailable: biometricsAvailable ?? this.biometricsAvailable,
        version: version ?? this.version,
      );

  @override
  List<Object?> get props => [hasPin, biometricsAvailable, version];
}

/// Read-only device facts the Settings screen shows next to the user's
/// preferences: whether a PIN exists, whether biometrics work, app version.
class SettingsStatusCubit extends Cubit<SettingsStatus> {
  SettingsStatusCubit({
    required HasPin hasPin,
    required CanUseBiometrics canUseBiometrics,
    required Future<String> Function() appVersion,
  })  : _hasPin = hasPin,
        _canUseBiometrics = canUseBiometrics,
        _appVersion = appVersion,
        super(SettingsStatus(hasPin: hasPin()));

  final HasPin _hasPin;
  final CanUseBiometrics _canUseBiometrics;
  final Future<String> Function() _appVersion;

  Future<void> load() async {
    final results = await Future.wait([_canUseBiometrics(), _appVersion()]);
    if (isClosed) return;
    emit(state.copyWith(
      hasPin: _hasPin(),
      biometricsAvailable: results[0] as bool,
      version: results[1] as String,
    ));
  }

  /// Call after the PIN may have been created or changed.
  void refreshPin() => emit(state.copyWith(hasPin: _hasPin()));
}
