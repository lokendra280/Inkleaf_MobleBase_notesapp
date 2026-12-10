import 'package:equatable/equatable.dart';

import '../../../notes/domain/entities/note_sort.dart';

enum AppThemeMode { system, light, dark }

class AppSettings extends Equatable {
  const AppSettings({
    this.themeMode = AppThemeMode.system,
    this.accentIndex = 0,
    this.isGridView = true,
    this.sort = NoteSort.updated,
    this.appLockEnabled = false,
    this.biometricEnabled = false,
    this.languageCode = '',
  });

  final AppThemeMode themeMode;
  final int accentIndex;
  final bool isGridView;
  final NoteSort sort;
  final bool appLockEnabled;
  final bool biometricEnabled;

  /// App language, e.g. `es`; empty follows the device language.
  final String languageCode;

  bool get followsSystemLanguage => languageCode.isEmpty;

  AppSettings copyWith({
    AppThemeMode? themeMode,
    int? accentIndex,
    bool? isGridView,
    NoteSort? sort,
    bool? appLockEnabled,
    bool? biometricEnabled,
    String? languageCode,
  }) =>
      AppSettings(
        themeMode: themeMode ?? this.themeMode,
        accentIndex: accentIndex ?? this.accentIndex,
        isGridView: isGridView ?? this.isGridView,
        sort: sort ?? this.sort,
        appLockEnabled: appLockEnabled ?? this.appLockEnabled,
        biometricEnabled: biometricEnabled ?? this.biometricEnabled,
        languageCode: languageCode ?? this.languageCode,
      );

  @override
  List<Object?> get props => [themeMode, accentIndex, isGridView, sort, appLockEnabled, biometricEnabled, languageCode];
}
