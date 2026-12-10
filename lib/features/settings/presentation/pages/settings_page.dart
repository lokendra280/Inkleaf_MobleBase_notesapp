import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/services/app_update_service.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/widgets/app_update_listener.dart';
import '../../../../core/widgets/common.dart';
import '../../../backup/domain/usecases/backup_usecases.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/pages/trash_page.dart';
import '../../../security/presentation/widgets/lock_gate.dart';
import '../../domain/entities/app_settings.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/settings_status_cubit.dart';
import '../widgets/sort_sheet.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => SettingsStatusCubit(
          hasPin: sl(),
          canUseBiometrics: sl(),
          appVersion: () async => (await sl<AppUpdateService>().packageInfo).version,
        )..load(),
        child: const _SettingsView(),
      );
}

class _SettingsView extends StatefulWidget {
  const _SettingsView();

  @override
  State<_SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<_SettingsView> {
  // Tied to the in-flight request on AppUpdateListener; purely visual.
  bool _checkingUpdate = false;

  Future<void> _checkForUpdates() async {
    final listener = AppUpdateListener.maybeOf(context);
    if (listener == null) return;
    setState(() => _checkingUpdate = true);
    final outcome = await listener.checkNow(manual: true);
    if (!mounted) return;
    setState(() => _checkingUpdate = false);
    switch (outcome) {
      case UpdateCheckOutcome.upToDate:
        showSnack(context, "You're on the latest version");
      case UpdateCheckOutcome.failed:
        showSnack(context, "Couldn't check for updates. Try again later.");
      case UpdateCheckOutcome.prompted:
        break;
    }
  }

  Future<void> _exportBackup() async {
    final result = await sl<ExportBackup>()();
    if (!mounted) return;
    switch (result) {
      case Ok<String>(:final value):
        await SharePlus.instance.share(ShareParams(
          files: [XFile(value)],
          subject: 'Inkleaf backup',
          text: 'Inkleaf backup — keep this file somewhere safe.',
        ));
      case Err<String>(:final failure):
        showSnack(context, 'Backup failed: ${failure.message}');
    }
  }

  Future<void> _importBackup() async {
    final picked = await FilePicker.pickFiles(type: FileType.any);
    final path = picked?.single.path;
    if (path == null || !mounted) return;
    final notes = context.read<NotesCubit>();
    final folders = context.read<FoldersCubit>();
    final result = await sl<ImportBackup>()(path);
    await notes.load();
    await folders.load();
    if (!mounted) return;
    result.fold(
      (f) => showSnack(context, 'Import failed: ${f.message}'),
      (count) => showSnack(context, 'Imported $count ${count == 1 ? 'note' : 'notes'}'),
    );
  }

  Future<void> _changePin() async {
    final status = context.read<SettingsStatusCubit>();
    final ok = await LockGate.changePin(context);
    status.refreshPin();
    if (ok && mounted) showSnack(context, 'PIN saved');
  }

  /// Turning on a lock feature first makes sure a PIN exists.
  Future<void> _toggleWithPin(bool value, ValueChanged<bool> apply) async {
    final status = context.read<SettingsStatusCubit>();
    if (value && !await LockGate.ensurePin(context)) return;
    status.refreshPin();
    apply(value);
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final settings = context.watch<SettingsCubit>().state;
    final status = context.watch<SettingsStatusCubit>().state;
    final cubit = context.read<SettingsCubit>();
    final accent = AppPalette.accentOption(settings.accentIndex);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 140),
        children: [
          const ScreenHeader(title: 'Settings'),

          // ── Appearance ──
          const SectionLabel('Appearance'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _ThemeModeControl(value: settings.themeMode, onChanged: cubit.setThemeMode),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
            child: Row(
              children: [
                for (var i = 0; i < AppPalette.accents.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: _AccentDot(
                      option: AppPalette.accents[i],
                      selected: i == settings.accentIndex,
                      onTap: () => cubit.setAccent(i),
                    ),
                  ),
                const Spacer(),
                Text(accent.name, style: AppTheme.serif(size: 14, color: ink.ink)),
              ],
            ),
          ),

          // ── Notes ──
          const SectionLabel('Notes'),
          InkListRow(
            icon: Icons.grid_view_rounded,
            title: 'Grid layout',
            subtitle: 'Masonry cards instead of a list',
            onTap: cubit.toggleGrid,
            trailing: InkSwitch(value: settings.isGridView, onChanged: (_) => cubit.toggleGrid()),
          ),
          InkListRow(
            icon: Icons.swap_vert_rounded,
            title: 'Sort notes by',
            onTap: () => showSortSheet(context),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(settings.sort.label, style: TextStyle(fontSize: 13, color: ink.inkMuted)),
              const SizedBox(width: 4),
              Icon(Icons.expand_more_rounded, size: 18, color: ink.inkMuted),
            ]),
          ),
          InkListRow(
            icon: Icons.delete_outline_rounded,
            title: 'Trash',
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TrashPage())),
            trailing: Icon(Icons.chevron_right_rounded, size: 20, color: ink.inkMuted),
          ),

          // ── Privacy ──
          const SectionLabel('Privacy'),
          InkListRow(
            icon: Icons.pin_outlined,
            title: status.hasPin ? 'Change PIN' : 'Set up PIN',
            subtitle: 'Protects locked notes and folders',
            onTap: _changePin,
          ),
          InkListRow(
            icon: Icons.fingerprint_rounded,
            title: 'Unlock with biometrics',
            subtitle: status.biometricsAvailable ? 'Fingerprint or face, PIN as backup' : 'Not available on this device',
            onTap: status.biometricsAvailable
                ? () => _toggleWithPin(!settings.biometricEnabled, cubit.setBiometric)
                : null,
            trailing: InkSwitch(
              value: settings.biometricEnabled && status.biometricsAvailable,
              onChanged: status.biometricsAvailable ? (v) => _toggleWithPin(v, cubit.setBiometric) : null,
            ),
          ),
          InkListRow(
            icon: Icons.lock_clock_outlined,
            title: 'Lock app on start',
            subtitle: 'Ask for your PIN every time Inkleaf opens',
            onTap: () => _toggleWithPin(!settings.appLockEnabled, cubit.setAppLock),
            trailing: InkSwitch(
              value: settings.appLockEnabled,
              onChanged: (v) => _toggleWithPin(v, cubit.setAppLock),
            ),
          ),

          // ── Backup ──
          const SectionLabel('Backup'),
          InkListRow(
            icon: Icons.upload_outlined,
            title: 'Export backup',
            subtitle: 'Save notes and folders as a file',
            onTap: _exportBackup,
          ),
          InkListRow(
            icon: Icons.download_outlined,
            title: 'Import backup',
            subtitle: 'Restore from an Inkleaf backup',
            onTap: _importBackup,
          ),

          // ── About ──
          const SectionLabel('About'),
          InkListRow(
            icon: Icons.eco_outlined,
            title: 'Inkleaf',
            subtitle: 'Version ${status.version ?? '…'} · Your notes stay on this device',
            onTap: () => showLicensePage(
              context: context,
              applicationName: 'Inkleaf',
              applicationVersion: status.version,
            ),
          ),
          InkListRow(
            icon: Icons.system_update_outlined,
            title: 'Check for updates',
            onTap: _checkingUpdate ? null : _checkForUpdates,
            trailing: _checkingUpdate
                ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : null,
          ),
        ],
      ),
    );
  }
}

/// Auto / Light / Dark segmented control.
class _ThemeModeControl extends StatelessWidget {
  const _ThemeModeControl({required this.value, required this.onChanged});

  final AppThemeMode value;
  final ValueChanged<AppThemeMode> onChanged;

  static const _options = [
    (AppThemeMode.system, Icons.contrast_rounded, 'Auto'),
    (AppThemeMode.light, Icons.light_mode_outlined, 'Light'),
    (AppThemeMode.dark, Icons.dark_mode_outlined, 'Dark'),
  ];

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Container(
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(color: ink.line),
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          for (var i = 0; i < _options.length; i++) ...[
            if (i > 0) VerticalDivider(width: 1, color: ink.line),
            Expanded(
              child: Semantics(
                selected: _options[i].$1 == value,
                button: true,
                child: Material(
                  color: _options[i].$1 == value ? ink.accentSoft : Colors.transparent,
                  child: InkWell(
                    onTap: () => onChanged(_options[i].$1),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _options[i].$2,
                          size: 16,
                          color: _options[i].$1 == value ? ink.onAccentSoft : ink.ink,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _options[i].$3,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: _options[i].$1 == value ? FontWeight.w700 : FontWeight.w400,
                            color: _options[i].$1 == value ? ink.onAccentSoft : ink.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _AccentDot extends StatelessWidget {
  const _AccentDot({required this.option, required this.selected, required this.onTap});

  final AccentOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Semantics(
      button: true,
      selected: selected,
      label: '${option.name} accent',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: option.swatch,
            shape: BoxShape.circle,
            boxShadow: selected
                ? [
                    BoxShadow(color: ink.accent, spreadRadius: 5),
                    BoxShadow(color: ink.paper, spreadRadius: 3),
                  ]
                : null,
          ),
        ),
      ),
    );
  }
}
