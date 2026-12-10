import 'package:shared_preferences/shared_preferences.dart';

import '../../../notes/domain/entities/note_sort.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;

  static const _theme = 'settings.theme';
  static const _accent = 'settings.accent';
  static const _grid = 'settings.grid';
  static const _sort = 'settings.sort';
  static const _appLock = 'settings.appLock';
  static const _bio = 'settings.biometric';
  static const _language = 'settings.language';

  @override
  AppSettings load() => AppSettings(
        themeMode: AppThemeMode.values.firstWhere(
          (m) => m.name == _prefs.getString(_theme),
          orElse: () => AppThemeMode.system,
        ),
        accentIndex: _prefs.getInt(_accent) ?? 0,
        isGridView: _prefs.getBool(_grid) ?? true,
        sort: NoteSort.values.firstWhere(
          (s) => s.name == _prefs.getString(_sort),
          orElse: () => NoteSort.updated,
        ),
        appLockEnabled: _prefs.getBool(_appLock) ?? false,
        biometricEnabled: _prefs.getBool(_bio) ?? false,
        languageCode: _prefs.getString(_language) ?? '',
      );

  @override
  Future<void> save(AppSettings s) async {
    await _prefs.setString(_theme, s.themeMode.name);
    await _prefs.setInt(_accent, s.accentIndex);
    await _prefs.setBool(_grid, s.isGridView);
    await _prefs.setString(_sort, s.sort.name);
    await _prefs.setBool(_appLock, s.appLockEnabled);
    await _prefs.setBool(_bio, s.biometricEnabled);
    await _prefs.setString(_language, s.languageCode);
  }
}
