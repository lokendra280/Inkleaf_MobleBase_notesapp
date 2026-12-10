import 'dart:async';

import 'package:flutter/material.dart';
import 'package:in_app_update/in_app_update.dart';

import '../services/app_update_service.dart';
import '../theme/app_theme.dart';
import '../../core/widgets/common.dart';
import '../../l10n/l10n.dart';

enum UpdateCheckOutcome { upToDate, prompted, failed }

/// Checks the store for a newer version on launch and on resume (at most once
/// per [AppUpdateService.autoCheckInterval]) and walks the user through it:
///
/// * Android — Play In-App Updates. Priority 4–5 releases use the blocking
///   immediate flow; others download in the background, then a snackbar
///   offers to restart.
/// * iOS — a dialog that opens the App Store page.
///
/// Settings calls [AppUpdateListener.of] for a manual "Check for updates".
class AppUpdateListener extends StatefulWidget {
  const AppUpdateListener({super.key, required this.service, required this.child});

  final AppUpdateService service;
  final Widget child;

  static AppUpdateListenerState? maybeOf(BuildContext context) =>
      context.findAncestorStateOfType<AppUpdateListenerState>();

  @override
  State<AppUpdateListener> createState() => AppUpdateListenerState();
}

class AppUpdateListenerState extends State<AppUpdateListener> with WidgetsBindingObserver {
  AppUpdateService get _service => widget.service;
  StreamSubscription<InstallStatus>? _installSub;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _autoCheck());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _installSub?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _autoCheck();
  }

  Future<void> _autoCheck() async {
    if (!_service.isAutoCheckDue) return;
    await checkNow();
  }

  /// Checks the store and, if there is an update, starts its flow.
  Future<UpdateCheckOutcome> checkNow({bool manual = false}) async {
    if (_busy) return UpdateCheckOutcome.prompted;
    _busy = true;
    try {
      final update = await _service.check(manual: manual);
      if (!mounted) return UpdateCheckOutcome.failed;
      switch (update) {
        case null:
          return UpdateCheckOutcome.upToDate;
        case PlayUpdate():
          await _runPlayFlow(update);
        case AppStoreUpdate():
          await _showAppStoreDialog(update, manual: manual);
      }
      return UpdateCheckOutcome.prompted;
    } catch (_) {
      return UpdateCheckOutcome.failed;
    } finally {
      _busy = false;
    }
  }

  // ── Android ──────────────────────────────────────────────────────

  Future<void> _runPlayFlow(PlayUpdate update) async {
    if (update.alreadyDownloaded) return _showRestartSnack();
    if (update.isCritical) {
      await _service.performImmediateUpdate();
      return;
    }
    if (update.flexibleAllowed) {
      _installSub ??= _service.playInstallStatus.listen((status) {
        if (status == InstallStatus.downloaded) _showRestartSnack();
      });
      final accepted = await _service.startFlexibleUpdate();
      if (accepted && mounted) _snack(context.l10n.updateDownloading);
      return;
    }
    if (update.immediateAllowed) await _service.performImmediateUpdate();
  }

  void _showRestartSnack() {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(context.l10n.updateReady),
        duration: const Duration(days: 1),
        action: SnackBarAction(label: context.l10n.restart, onPressed: _service.completeFlexibleUpdate),
      ));
  }

  // ── iOS ──────────────────────────────────────────────────────────

  Future<void> _showAppStoreDialog(AppStoreUpdate update, {required bool manual}) async {
    final scheme = Theme.of(context).colorScheme;
    final choice = await showDialog<_StoreChoice>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: AppIcon(AppIcons.update, color: scheme.primary),
        title: Text(context.l10n.updateAvailable, style: AppTheme.serif(size: 22)),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 240),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.updateOnStore(update.version)),
                if (update.releaseNotes case final notes? when notes.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text(context.l10n.whatsNew, style: TextStyle(fontWeight: FontWeight.w700, color: scheme.onSurface)),
                  const SizedBox(height: 4),
                  Text(notes, style: TextStyle(color: scheme.onSurfaceVariant)),
                ],
              ],
            ),
          ),
        ),
        actions: [
          if (!manual)
            TextButton(onPressed: () => Navigator.pop(ctx, _StoreChoice.skip), child: Text(context.l10n.skip)),
          TextButton(onPressed: () => Navigator.pop(ctx, _StoreChoice.later), child: Text(context.l10n.later)),
          FilledButton(onPressed: () => Navigator.pop(ctx, _StoreChoice.update), child: Text(context.l10n.update)),
        ],
      ),
    );
    switch (choice) {
      case _StoreChoice.update:
        await _service.openStore(update.storeUrl);
      case _StoreChoice.skip:
        await _service.skipVersion(update.version);
      case _StoreChoice.later || null:
        break;
    }
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

enum _StoreChoice { update, later, skip }
