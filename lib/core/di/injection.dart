import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/repositories/firebase_auth_repository.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/backup/data/repositories/backup_repository_impl.dart';
import '../../features/backup/domain/repositories/backup_repository.dart';
import '../../features/backup/domain/usecases/backup_usecases.dart';
import '../../features/folders/data/datasources/folder_local_data_source.dart';
import '../../features/folders/data/repositories/folder_repository_impl.dart';
import '../../features/folders/domain/repositories/folder_repository.dart';
import '../../features/folders/domain/usecases/folder_usecases.dart';
import '../../features/folders/presentation/cubit/folders_cubit.dart';
import '../../features/notes/data/datasources/note_local_data_source.dart';
import '../../features/notes/data/repositories/note_repository_impl.dart';
import '../../features/notes/domain/repositories/note_repository.dart';
import '../../features/notes/domain/services/reminder_scheduler.dart';
import '../../features/notes/domain/usecases/note_usecases.dart';
import '../../features/notes/presentation/cubit/notes_cubit.dart';
import '../../features/onboarding/data/repositories/onboarding_repository_impl.dart';
import '../../features/onboarding/domain/repositories/onboarding_repository.dart';
import '../../features/onboarding/presentation/cubit/app_start_cubit.dart';
import '../../features/search/presentation/cubit/search_cubit.dart';
import '../../features/security/data/repositories/security_repository_impl.dart';
import '../../features/security/domain/repositories/security_repository.dart';
import '../../features/security/domain/usecases/security_usecases.dart';
import '../../features/settings/data/repositories/settings_repository_impl.dart';
import '../../features/settings/domain/repositories/settings_repository.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';
import '../../features/sticky/data/repositories/sticky_board_repository_impl.dart';
import '../../features/sticky/domain/repositories/sticky_board_repository.dart';
import '../../features/sticky/presentation/cubit/sticky_board_cubit.dart';
import '../database/app_database.dart';
import '../services/app_update_service.dart';
import '../services/export_service.dart';
import '../services/file_storage.dart';
import '../services/notification_service.dart';

/// Service locator. Only `main.dart` and page/route factories call `sl`;
/// everything else receives its dependencies through constructors.
final sl = GetIt.instance;

Future<void> initDependencies() async {
  // ── External / core ──────────────────────────────────────────────
  sl.registerSingleton<SharedPreferences>(await SharedPreferences.getInstance());
  sl.registerLazySingleton<AppDatabase>(AppDatabase.new);
  sl.registerLazySingleton<LocalAuthentication>(LocalAuthentication.new);
  sl.registerLazySingleton<FileStorage>(FileStorage.new);
  sl.registerLazySingleton<ExportService>(ExportService.new);
  sl.registerLazySingleton<AppUpdateService>(() => AppUpdateService(sl()));

  final notifications = NotificationService();
  await notifications.init();
  sl.registerSingleton<NotificationService>(notifications);
  sl.registerSingleton<ReminderScheduler>(notifications);

  // ── Data sources ────────────────────────────────────────────────
  sl.registerLazySingleton<NoteLocalDataSource>(() => NoteLocalDataSourceImpl(sl()));
  sl.registerLazySingleton<FolderLocalDataSource>(() => FolderLocalDataSourceImpl(sl()));

  // ── Repositories ────────────────────────────────────────────────
  sl.registerLazySingleton<NoteRepository>(() => NoteRepositoryImpl(sl(), sl()));
  sl.registerLazySingleton<FolderRepository>(() => FolderRepositoryImpl(sl()));
  sl.registerLazySingleton<SettingsRepository>(() => SettingsRepositoryImpl(sl()));
  sl.registerLazySingleton<SecurityRepository>(() => SecurityRepositoryImpl(sl(), sl()));
  sl.registerLazySingleton<BackupRepository>(() => BackupRepositoryImpl(sl()));
  sl.registerLazySingleton<StickyBoardRepository>(() => StickyBoardRepositoryImpl(sl()));
  sl.registerSingleton<AuthRepository>(
    await _startFirebase() ? FirebaseAuthRepository() : const UnavailableAuthRepository(),
  );
  sl.registerLazySingleton<OnboardingRepository>(() => OnboardingRepositoryImpl(sl()));

  // ── Use cases ───────────────────────────────────────────────────
  sl
    ..registerLazySingleton(() => GetNotes(sl()))
    ..registerLazySingleton(() => GetTrashedNotes(sl()))
    ..registerLazySingleton(() => SaveNote(sl(), sl()))
    ..registerLazySingleton(() => MoveNoteToTrash(sl(), sl()))
    ..registerLazySingleton(() => RestoreNote(sl()))
    ..registerLazySingleton(() => DeleteNoteForever(sl()))
    ..registerLazySingleton(() => EmptyTrash(sl()))
    ..registerLazySingleton(() => SearchNotes(sl()))
    ..registerLazySingleton(() => GetFolders(sl()))
    ..registerLazySingleton(() => SaveFolder(sl()))
    ..registerLazySingleton(() => DeleteFolder(sl()))
    ..registerLazySingleton(() => HasPin(sl()))
    ..registerLazySingleton(() => SetPin(sl()))
    ..registerLazySingleton(() => VerifyPin(sl()))
    ..registerLazySingleton(() => CanUseBiometrics(sl()))
    ..registerLazySingleton(() => AuthenticateWithBiometrics(sl()))
    ..registerLazySingleton(() => ExportBackup(sl()))
    ..registerLazySingleton(() => ImportBackup(sl()));

  // ── Presentation (factories: a fresh cubit per provider) ────────
  sl
    ..registerFactory(() => SettingsCubit(sl()))
    ..registerFactory(() => NotesCubit(
          getNotes: sl(),
          getTrashed: sl(),
          saveNote: sl(),
          moveToTrash: sl(),
          restoreNote: sl(),
          deleteForever: sl(),
          emptyTrash: sl(),
        ))
    ..registerFactory(() => FoldersCubit(getFolders: sl(), saveFolder: sl(), deleteFolder: sl()))
    ..registerFactory(() => SearchCubit(sl()))
    ..registerFactory(() => StickyBoardCubit(sl()))
    ..registerFactory(() => AppStartCubit(sl()))
    ..registerFactory(() => AuthCubit(sl()));
}

/// Google sign-in is Android-only for now. Firebase reads its settings from
/// `android/app/google-services.json`; a build without that file (or iOS)
/// simply runs without sign-in instead of failing to start.
Future<bool> _startFirebase() async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return false;
  try {
    await Firebase.initializeApp();
    return true;
  } catch (e) {
    debugPrint('Firebase not configured, Google sign-in disabled: $e');
    return false;
  }
}
