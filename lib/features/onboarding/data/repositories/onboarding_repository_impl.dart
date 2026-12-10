import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;

  static const _key = 'onboarding_complete_v1';

  @override
  bool get isComplete => _prefs.getBool(_key) ?? false;

  @override
  Future<void> markComplete() => _prefs.setBool(_key, true);
}
