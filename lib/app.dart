import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart' show FlutterQuillLocalizations;

import 'core/di/injection.dart';
import 'core/theme/app_palette.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_update_listener.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/folders/presentation/cubit/folders_cubit.dart';
import 'features/home/presentation/pages/home_shell.dart';
import 'features/notes/presentation/cubit/notes_cubit.dart';
import 'features/onboarding/presentation/cubit/app_start_cubit.dart';
import 'features/onboarding/presentation/pages/launch_flow.dart';
import 'features/security/presentation/widgets/app_lock_gate.dart';
import 'features/settings/domain/entities/app_settings.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';
import 'features/sticky/presentation/cubit/sticky_board_cubit.dart';
import 'l10n/l10n.dart';

class InkleafApp extends StatelessWidget {
  const InkleafApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<SettingsCubit>()),
        BlocProvider(create: (_) => sl<NotesCubit>()..load()),
        BlocProvider(create: (_) => sl<FoldersCubit>()..load()),
        BlocProvider(create: (_) => sl<StickyBoardCubit>()),
        BlocProvider(create: (_) => sl<AppStartCubit>()),
        BlocProvider(create: (_) => sl<AuthCubit>()),
      ],
      child: BlocBuilder<SettingsCubit, AppSettings>(
        buildWhen: (a, b) =>
            a.themeMode != b.themeMode || a.accentIndex != b.accentIndex || a.languageCode != b.languageCode,
        builder: (context, settings) {
          final accent = AppPalette.accentOption(settings.accentIndex);
          return MaterialApp(
            title: 'Inkleaf',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.build(accent: accent, brightness: Brightness.light),
            darkTheme: AppTheme.build(accent: accent, brightness: Brightness.dark),
            themeMode: switch (settings.themeMode) {
              AppThemeMode.system => ThemeMode.system,
              AppThemeMode.light => ThemeMode.light,
              AppThemeMode.dark => ThemeMode.dark,
            },
            // Empty language code: follow the device, falling back to English.
            locale: settings.followsSystemLanguage ? null : Locale(settings.languageCode),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              FlutterQuillLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) {
              // Keeps context-free strings (notifications, PDF export) in the
              // same language as the screens.
              L10n.current = AppLocalizations.of(context);
              return child!;
            },
            home: LaunchFlow(
              // The lock gate comes after the splash and tour, so a PIN is asked
              // for only once the app is ready to show notes.
              home: AppLockGate(
                // Inside the lock gate so update prompts never cover the PIN pad.
                child: AppUpdateListener(service: sl(), child: const HomeShell()),
              ),
            ),
          );
        },
      ),
    );
  }
}
