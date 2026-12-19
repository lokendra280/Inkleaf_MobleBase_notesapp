import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/domain/services/reminder_scheduler.dart';
import '../../../tasks/presentation/task_groups.dart';
import '../cubit/focus_cubit.dart';
import '../../../../l10n/l10n.dart';

/// The design's Focus timer: mode tabs, a big countdown ring, the task being
/// worked on, play controls, and alert / auto-start switches.
class FocusPage extends StatelessWidget {
  const FocusPage({super.key});

  /// Opens the timer, optionally already pointed at one checklist item.
  static Future<void> open(BuildContext context, {TaskEntry? task}) => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => BlocProvider(
            create: (_) => FocusCubit(
              prefs: sl<SharedPreferences>(),
              alerts: sl<ReminderScheduler>(),
              requestAlertPermission: sl<NotificationService>().requestPermissions,
              onFinished: HapticFeedback.heavyImpact,
              taskNoteId: task?.note.id,
              taskItemId: task?.item.id,
            ),
            child: const FocusPage(),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final state = context.watch<FocusCubit>().state;
    final cubit = context.read<FocusCubit>();

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.alphaBlend(ink.accentSoft.withValues(alpha: 0.55), ink.paper), ink.paper],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              Row(
                children: [
                  RoundIconButton(
                    icon: const Icon(Icons.chevron_left_rounded, size: 24),
                    tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(
                        l.focusTitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: ink.ink),
                      ),
                    ),
                  ),
                  RoundIconButton(
                    icon: const Icon(Icons.tune_rounded),
                    tooltip: l.focusSettings,
                    onPressed: () => _showLengths(context),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _ModeTabs(state: state, onSelect: cubit.selectMode),
              const SizedBox(height: 28),
              Center(child: _Dial(state: state)),
              const SizedBox(height: 28),
              const Center(child: _TaskPicker()),
              const SizedBox(height: 24),
              _Controls(state: state),
              const SizedBox(height: 28),
              _OptionsCard(state: state),
            ],
          ),
        ),
      ),
    );
  }

  static Future<void> _showLengths(BuildContext context) {
    final cubit = context.read<FocusCubit>();
    final l = context.l10n;
    return showInkSheet<void>(
      context: context,
      title: l.focusLengths,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: BlocBuilder<FocusCubit, FocusState>(
          builder: (context, state) {
            final s = state.settings;
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _Stepper(
                    label: l.focusModeFocus,
                    value: s.focus,
                    min: 5,
                    max: 90,
                    step: 5,
                    onChanged: (v) => cubit.updateSettings(s.copyWith(focus: v)),
                  ),
                  _Stepper(
                    label: l.focusModeShort,
                    value: s.short,
                    min: 1,
                    max: 30,
                    step: 1,
                    onChanged: (v) => cubit.updateSettings(s.copyWith(short: v)),
                  ),
                  _Stepper(
                    label: l.focusModeLong,
                    value: s.long,
                    min: 5,
                    max: 60,
                    step: 5,
                    onChanged: (v) => cubit.updateSettings(s.copyWith(long: v)),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

String _modeName(AppLocalizations l, FocusMode m) => switch (m) {
      FocusMode.focus => l.focusModeFocus,
      FocusMode.short => l.focusModeShort,
      FocusMode.long => l.focusModeLong,
    };

/// "Focus · 25 | Short · 5 | Long · 15" segmented control.
class _ModeTabs extends StatelessWidget {
  const _ModeTabs({required this.state, required this.onSelect});

  final FocusState state;
  final ValueChanged<FocusMode> onSelect;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: ink.panel,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: ink.line),
      ),
      child: Row(
        children: [
          for (final m in FocusMode.values)
            Expanded(
              child: Semantics(
                selected: m == state.mode,
                button: true,
                child: Material(
                  color: m == state.mode ? ink.accent : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => onSelect(m),
                    child: SizedBox(
                      height: 46,
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              '${_modeName(l, m)} · ${state.settings.minutes(m)}',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: m == state.mode ? FontWeight.w800 : FontWeight.w700,
                                color: m == state.mode ? ink.onAccent : ink.inkBody,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The countdown: a soft track, a gradient arc for time gone, and a white
/// face with the minutes and the session.
class _Dial extends StatelessWidget {
  const _Dial({required this.state});
  final FocusState state;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final width = MediaQuery.sizeOf(context).width;
    final size = math.min(300.0, width - 80);
    final r = state.remaining;
    final mm = r.inMinutes.toString().padLeft(2, '0');
    final ss = (r.inSeconds % 60).toString().padLeft(2, '0');

    return Semantics(
      label: '${_modeName(l, state.mode)}, $mm:$ss',
      liveRegion: false,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _DialPainter(progress: state.progress, track: ink.accentSoft),
          child: Center(
            child: Container(
              width: size - 56,
              height: size - 56,
              decoration: BoxDecoration(
                color: ink.panel,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: AppPalette.brandIndigo.withValues(alpha: 0.12), blurRadius: 30, offset: const Offset(0, 12)),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '$mm:$ss',
                      style: TextStyle(
                        fontSize: 58,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                        color: ink.ink,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    state.mode == FocusMode.focus
                        ? l.focusSession(state.session, focusRoundLength)
                        : _modeName(l, state.mode),
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: ink.inkBody),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  const _DialPainter({required this.progress, required this.track});

  final double progress;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 14.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    canvas.drawOval(
      rect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = track,
    );
    final sweep = 2 * math.pi * progress.clamp(0.0, 1.0);
    if (sweep <= 0) return;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..shader = const SweepGradient(
          startAngle: -math.pi / 2,
          endAngle: 3 * math.pi / 2,
          colors: [AppPalette.brandViolet, AppPalette.brandIndigo, AppPalette.brandBlue],
          transform: GradientRotation(-math.pi / 2),
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_DialPainter old) => old.progress != progress || old.track != track;
}

/// "● Finish Q1 roadmap ⌄": which checklist item this session is for.
class _TaskPicker extends StatelessWidget {
  const _TaskPicker();

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final notes = context.select((NotesCubit c) => c.state.notes);
    final folders = context.select((FoldersCubit c) => c.state.folders);
    final state = context.watch<FocusCubit>().state;
    final open = [
      for (final (_, items) in TaskGroups.from(notes: notes, folders: folders, filter: TaskFilter.all).groups) ...items,
    ];
    final picked = open.where((e) => e.note.id == state.taskNoteId && e.item.id == state.taskItemId).firstOrNull;
    final label = picked?.item.text.trim() ?? (open.isEmpty ? l.focusNoTask : l.focusPickTask);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 300),
      child: InkSurface(
        radius: 16,
        onTap: open.isEmpty ? null : () => _pick(context, open, picked),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: picked == null ? ink.inkMuted : ink.accent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: picked == null ? ink.inkBody : ink.ink),
              ),
            ),
            if (open.isNotEmpty) ...[
              const SizedBox(width: 8),
              Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: ink.inkBody),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _pick(BuildContext context, List<TaskEntry> open, TaskEntry? picked) {
    final cubit = context.read<FocusCubit>();
    final l = context.l10n;
    return showInkSheet<void>(
      context: context,
      title: l.focusPickTask,
      builder: (ctx) {
        final ink = ctx.ink;
        Widget row(String text, bool selected, VoidCallback onTap, {String? sub}) => ListTile(
              title: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w700, color: ink.ink)),
              subtitle: sub == null || sub.isEmpty
                  ? null
                  : Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: ink.inkMuted)),
              trailing: selected ? Icon(Icons.check_rounded, color: ink.accent) : null,
              onTap: () {
                onTap();
                Navigator.pop(ctx);
              },
            );
        return ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(bottom: 16),
          children: [
            row(l.focusNoTask, picked == null, () => cubit.selectTask(null, null)),
            for (final e in open)
              row(e.item.text.trim(), e == picked, () => cubit.selectTask(e.note.id, e.item.id), sub: e.note.title.trim()),
          ],
        );
      },
    );
  }
}

/// Restart · play/pause · skip.
class _Controls extends StatelessWidget {
  const _Controls({required this.state});
  final FocusState state;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final cubit = context.read<FocusCubit>();

    Widget side(IconData icon, String tip, VoidCallback onTap) => Tooltip(
          message: tip,
          child: Semantics(
            button: true,
            label: tip,
            excludeSemantics: true,
            child: Material(
              color: ink.panel,
              shape: CircleBorder(side: BorderSide(color: ink.line)),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                child: SizedBox.square(dimension: 64, child: Icon(icon, size: 26, color: ink.ink)),
              ),
            ),
          ),
        );

    final playLabel = state.isRunning ? l.focusPause : l.focusStart;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        side(Icons.replay_rounded, l.focusRestart, cubit.restart),
        const SizedBox(width: 36),
        Tooltip(
          message: playLabel,
          child: Semantics(
            button: true,
            label: playLabel,
            excludeSemantics: true,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppPalette.brandGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: AppPalette.brandIndigo.withValues(alpha: 0.4), blurRadius: 28, offset: const Offset(0, 12)),
                ],
              ),
              child: Material(
                type: MaterialType.transparency,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: cubit.toggle,
                  child: SizedBox.square(
                    dimension: 96,
                    child: Icon(
                      state.isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      size: 44,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 36),
        side(Icons.skip_next_rounded, l.focusSkip, cubit.skip),
      ],
    );
  }
}

class _OptionsCard extends StatelessWidget {
  const _OptionsCard({required this.state});
  final FocusState state;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final cubit = context.read<FocusCubit>();

    Widget row(String title, String hint, bool value, ValueChanged<bool> onChanged) => MergeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: ink.ink)),
                      const SizedBox(height: 2),
                      Text(hint, style: TextStyle(fontSize: 13, color: ink.inkMuted)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                InkSwitch(value: value, onChanged: onChanged),
              ],
            ),
          ),
        );

    return InkSurface(
      radius: 22,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      child: Column(
        children: [
          row(l.focusAlert, l.focusAlertHint, state.settings.alert, cubit.setAlert),
          Divider(height: 1, color: ink.divider),
          row(l.focusAutoStart, l.focusAutoStartHint, state.settings.autoStart,
              (v) => cubit.updateSettings(state.settings.copyWith(autoStart: v))),
        ],
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.step,
    required this.onChanged,
  });

  final String label;
  final int value;
  final int min;
  final int max;
  final int step;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: ink.ink))),
          RoundIconButton(
            icon: const Icon(Icons.remove_rounded),
            tooltip: '−',
            onPressed: value - step >= min ? () => onChanged(value - step) : null,
          ),
          SizedBox(
            width: 80,
            child: Text(
              l.focusMinutes(value),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: ink.ink),
            ),
          ),
          RoundIconButton(
            icon: const Icon(Icons.add_rounded),
            tooltip: '+',
            onPressed: value + step <= max ? () => onChanged(value + step) : null,
          ),
        ],
      ),
    );
  }
}
