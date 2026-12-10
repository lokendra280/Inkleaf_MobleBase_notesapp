import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../notes/domain/entities/note_sort.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

class SettingsCubit extends Cubit<AppSettings> {
  SettingsCubit(this._repo) : super(_repo.load());

  final SettingsRepository _repo;

  void setThemeMode(AppThemeMode mode) => _update(state.copyWith(themeMode: mode));
  void setAccent(int index) => _update(state.copyWith(accentIndex: index));
  void toggleGrid() => _update(state.copyWith(isGridView: !state.isGridView));
  void setSort(NoteSort sort) => _update(state.copyWith(sort: sort));
  void setAppLock(bool enabled) => _update(state.copyWith(appLockEnabled: enabled));
  void setBiometric(bool enabled) => _update(state.copyWith(biometricEnabled: enabled));

  /// Empty [code] follows the device language.
  void setLanguage(String code) => _update(state.copyWith(languageCode: code));

  void _update(AppSettings next) {
    emit(next);
    _repo.save(next);
  }
}
