import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart' show FlutterQuillLocalizations;

import 'core/di/injection.dart';
import 'core/theme/app_palette.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_update_listener.dart';
import 'features/folders/presentation/cubit/folders_cubit.dart';
import 'features/home/presentation/pages/home_shell.dart';
import 'features/notes/presentation/cubit/notes_cubit.dart';
import 'features/security/presentation/widgets/app_lock_gate.dart';
import 'features/settings/domain/entities/app_settings.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';

class InkleafApp extends StatelessWidget {
  const InkleafApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<SettingsCubit>()),
        BlocProvider(create: (_) => sl<NotesCubit>()..load()),
        BlocProvider(create: (_) => sl<FoldersCubit>()..load()),
      ],
      child: BlocBuilder<SettingsCubit, AppSettings>(
        buildWhen: (a, b) => a.themeMode != b.themeMode || a.accentIndex != b.accentIndex,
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
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              FlutterQuillLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en')],
            home: AppLockGate(
              // Inside the lock gate so update prompts never cover the PIN pad.
              child: AppUpdateListener(service: sl(), child: const HomeShell()),
            ),
          );
        },
      ),
    );
  }
}
