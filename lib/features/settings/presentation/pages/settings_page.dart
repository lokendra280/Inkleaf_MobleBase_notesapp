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
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../widgets/account_card.dart';
import '../widgets/language_sheet.dart';
import '../widgets/sort_sheet.dart';
import '../../../../l10n/l10n.dart';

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
        showSnack(context, context.l10n.latestVersion);
      case UpdateCheckOutcome.failed:
        showSnack(context, context.l10n.updateCheckFailed);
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
          subject: context.l10n.backupShareSubject,
          text: context.l10n.backupShareText,
        ));
      case Err<String>(:final failure):
        showSnack(context, context.l10n.backupFailed(failure.message));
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
      (_) => showSnack(context, context.l10n.importFailed),
      (count) => showSnack(context, context.l10n.importedNotes(count)),
    );
  }

  Future<void> _changePin() async {
    final status = context.read<SettingsStatusCubit>();
    final ok = await LockGate.changePin(context);
    status.refreshPin();
    if (ok && mounted) showSnack(context, context.l10n.pinSaved);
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
    final l = context.l10n;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 140),
        children: [
          ScreenHeader(title: l.tabSettings),

          // ── Account (optional; hidden where sign-in isn't offered) ──
          if (context.select((AuthCubit c) => c.state.isAvailable)) ...[
            SectionLabel(l.account),
            const AccountCard(),
          ],

          // ── Appearance ──
          SectionLabel(l.appearance),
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
                Text(l.accentName(settings.accentIndex), style: AppTheme.serif(size: 14, color: ink.ink)),
              ],
            ),
          ),

          InkListRow(
            icon: const Icon(Icons.translate_rounded),
            title: l.language,
            onTap: () => showLanguageSheet(context),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(currentLanguageName(context), style: TextStyle(fontSize: 13, color: ink.inkMuted)),
              const SizedBox(width: 4),
              Icon(Icons.expand_more_rounded, size: 18, color: ink.inkMuted),
            ]),
          ),

          // ── Notes ──
          SectionLabel(l.tabNotes),
          InkListRow(
            icon: const AppIcon(AppIcons.grid),
            title: l.gridLayout,
            subtitle: l.gridLayoutSubtitle,
            onTap: cubit.toggleGrid,
            trailing: InkSwitch(value: settings.isGridView, onChanged: (_) => cubit.toggleGrid()),
          ),
          InkListRow(
            icon: const AppIcon(AppIcons.sort),
            title: l.sortNotesBy,
            onTap: () => showSortSheet(context),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(l.sortLabel(settings.sort), style: TextStyle(fontSize: 13, color: ink.inkMuted)),
              const SizedBox(width: 4),
              Icon(Icons.expand_more_rounded, size: 18, color: ink.inkMuted),
            ]),
          ),
          InkListRow(
            icon: const AppIcon(AppIcons.trash),
            title: l.trash,
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TrashPage())),
            trailing: Icon(Icons.chevron_right_rounded, size: 20, color: ink.inkMuted),
          ),

          // ── Privacy ──
          SectionLabel(l.privacy),
          InkListRow(
            icon: const Icon(Icons.pin_outlined),
            title: status.hasPin ? l.changePin : l.setUpPin,
            subtitle: l.pinSubtitle,
            onTap: _changePin,
          ),
          InkListRow(
            icon: const AppIcon(AppIcons.fingerprint),
            title: l.unlockWithBiometrics,
            subtitle: status.biometricsAvailable ? l.biometricsSubtitle : l.biometricsUnavailable,
            onTap: status.biometricsAvailable
                ? () => _toggleWithPin(!settings.biometricEnabled, cubit.setBiometric)
                : null,
            trailing: InkSwitch(
              value: settings.biometricEnabled && status.biometricsAvailable,
              onChanged: status.biometricsAvailable ? (v) => _toggleWithPin(v, cubit.setBiometric) : null,
            ),
          ),
          InkListRow(
            icon: const AppIcon(AppIcons.lock),
            title: l.lockOnStart,
            subtitle: l.lockOnStartSubtitle,
            onTap: () => _toggleWithPin(!settings.appLockEnabled, cubit.setAppLock),
            trailing: InkSwitch(
              value: settings.appLockEnabled,
              onChanged: (v) => _toggleWithPin(v, cubit.setAppLock),
            ),
          ),

          // ── Backup ──
          SectionLabel(l.backup),
          InkListRow(
            icon: const AppIcon(AppIcons.export),
            title: l.exportBackup,
            subtitle: l.exportBackupSubtitle,
            onTap: _exportBackup,
          ),
          InkListRow(
            icon: const AppIcon(AppIcons.import),
            title: l.importBackup,
            subtitle: l.importBackupSubtitle,
            onTap: _importBackup,
          ),

          // ── About ──
          SectionLabel(l.about),
          InkListRow(
            icon: const Icon(Icons.eco_outlined),
            title: 'Inkleaf',
            subtitle: l.versionInfo(status.version ?? '…'),
            onTap: () => showLicensePage(
              context: context,
              applicationName: 'Inkleaf',
              applicationVersion: status.version,
            ),
          ),
          InkListRow(
            icon: const AppIcon(AppIcons.update),
            title: l.checkForUpdates,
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

  static List<(AppThemeMode, IconData, String)> _optionsFor(AppLocalizations l) => [
        (AppThemeMode.system, Icons.contrast_rounded, l.themeAuto),
        (AppThemeMode.light, Icons.light_mode_outlined, l.themeLight),
        (AppThemeMode.dark, Icons.dark_mode_outlined, l.themeDark),
      ];

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final options = _optionsFor(context.l10n);
    return Container(
      height: 40,
      // Clip the segments to the pill, and draw the outline on top so the
      // selected fill can't cover it at the rounded ends.
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      foregroundDecoration: BoxDecoration(
        border: Border.all(color: ink.line),
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        // Stretch so the selected fill covers the whole segment, not just its label.
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) VerticalDivider(width: 1, color: ink.line),
            Expanded(
              child: Semantics(
                selected: options[i].$1 == value,
                button: true,
                child: Material(
                  color: options[i].$1 == value ? ink.accentSoft : Colors.transparent,
                  child: InkWell(
                    onTap: () => onChanged(options[i].$1),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          options[i].$2,
                          size: 16,
                          color: options[i].$1 == value ? ink.onAccentSoft : ink.ink,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          options[i].$3,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: options[i].$1 == value ? FontWeight.w700 : FontWeight.w400,
                            color: options[i].$1 == value ? ink.onAccentSoft : ink.ink,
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
      label: context.l10n.accentLabel(context.l10n.accentName(AppPalette.accents.indexOf(option))),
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
