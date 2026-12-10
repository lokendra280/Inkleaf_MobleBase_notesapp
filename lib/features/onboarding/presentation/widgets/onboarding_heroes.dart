import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../../l10n/l10n.dart';

/// Illustrations for the onboarding pages, built from the app's own pieces
/// (note colours, tape, pills) so the tour previews what the app looks like.
///
/// Each hero is laid out on a 300×300 stage and scaled to fit. [delta] is how
/// far the page is from centre (-1…1); layers move by different amounts for a
/// parallax effect while swiping.
abstract final class OnboardingHeroes {
  static Widget capture(double delta) => _CaptureHero(delta);
  static Widget organise(double delta) => _OrganiseHero(delta);
  static Widget remind(double delta) => _RemindHero(delta);
  static Widget private(double delta) => _PrivateHero(delta);
}

// ── Stage & building blocks ─────────────────────────────────────────────────

class _Stage extends StatelessWidget {
  const _Stage({required this.delta, required this.layers});

  final double delta;
  final List<_Layer> layers;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return FittedBox(
      child: SizedBox.square(
        dimension: 300,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Soft backdrop that drifts slower than the cards.
            Positioned.fill(
              child: Transform.translate(
                offset: Offset(delta * -30, 0),
                child: CustomPaint(painter: _BackdropPainter(ink.accentSoft, ink.accent)),
              ),
            ),
            for (final l in layers)
              Positioned(
                left: l.left,
                top: l.top,
                right: l.right,
                bottom: l.bottom,
                child: Transform.translate(
                  offset: Offset(delta * -90 * l.depth, 0),
                  child: Transform.rotate(angle: l.angle, child: l.child),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Layer {
  const _Layer({this.left, this.top, this.right, this.bottom, this.angle = 0, this.depth = 1, required this.child});

  final double? left, top, right, bottom;
  final double angle;

  /// Parallax strength: 0 stays put, higher moves further while swiping.
  final double depth;
  final Widget child;
}

class _BackdropPainter extends CustomPainter {
  _BackdropPainter(this.soft, this.accent);

  final Color soft;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    canvas.drawCircle(c, size.width * 0.44, Paint()..color = soft.withValues(alpha: 0.55));
    canvas.drawCircle(
      c,
      size.width * 0.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = accent.withValues(alpha: 0.14),
    );
    // A few scattered dots, like ink flecks.
    final fleck = Paint()..color = accent.withValues(alpha: 0.22);
    for (final (dx, dy, r) in const [(0.06, 0.2, 3.0), (0.94, 0.12, 4.0), (0.9, 0.86, 3.0), (0.12, 0.9, 5.0)]) {
      canvas.drawCircle(Offset(size.width * dx, size.height * dy), r, fleck);
    }
  }

  @override
  bool shouldRepaint(_BackdropPainter old) => old.soft != soft || old.accent != accent;
}

/// A note-coloured card with a soft lift.
class _Card extends StatelessWidget {
  const _Card({required this.colorIndex, required this.width, required this.height, required this.child});

  final int colorIndex;
  final double width, height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = context.isDark;
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppPalette.noteColor(colorIndex, Theme.of(context).brightness),
        borderRadius: BorderRadius.circular(18),
        border: dark ? Border.all(color: context.ink.line) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.35 : 0.10),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// Placeholder text line.
class _Line extends StatelessWidget {
  const _Line(this.width, {this.opacity = 0.14});

  final double width;
  final double opacity;

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        height: 7,
        decoration: BoxDecoration(
          color: context.ink.ink.withValues(alpha: opacity),
          borderRadius: BorderRadius.circular(4),
        ),
      );
}

class _Tape extends StatelessWidget {
  const _Tape();

  @override
  Widget build(BuildContext context) => Transform.rotate(
        angle: -0.06,
        child: Container(
          width: 46,
          height: 16,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: context.isDark ? 0.18 : 0.6),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      );
}

/// A sample clock time in the app's locale ("9:00 AM", "09:00").
String _time(BuildContext context, int hour, [int minute = 0]) =>
    DateFormat.jm(context.l10n.localeName).format(DateTime(2026, 1, 1, hour, minute));

Text _title(BuildContext context, String text, {double size = 15}) =>
    Text(text, maxLines: 1, style: AppTheme.serif(size: size, color: context.ink.ink, height: 1.1));

TextStyle _small(BuildContext context, {Color? color, FontWeight weight = FontWeight.w600}) =>
    Theme.of(context).textTheme.labelSmall!.copyWith(color: color ?? context.ink.inkMuted, fontWeight: weight);

// ── 1. Capture ──────────────────────────────────────────────────────────────

class _CaptureHero extends StatelessWidget {
  const _CaptureHero(this.delta);

  final double delta;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return _Stage(
      delta: delta,
      layers: [
        _Layer(
          left: 4,
          top: 34,
          angle: -0.14,
          depth: 1.5,
          child: _Card(
            colorIndex: 4,
            width: 138,
            height: 150,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(context, context.l10n.sketch),
                const SizedBox(height: 6),
                Expanded(child: CustomPaint(size: Size.infinite, painter: _SquigglePainter(ink.accent))),
              ],
            ),
          ),
        ),
        _Layer(
          right: 2,
          top: 18,
          angle: 0.12,
          depth: 0.9,
          child: _Card(
            colorIndex: 1,
            width: 148,
            height: 158,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(context, context.l10n.sampleGroceries),
                const SizedBox(height: 12),
                _check(context, true, 64),
                const SizedBox(height: 10),
                _check(context, true, 80),
                const SizedBox(height: 10),
                _check(context, false, 56),
              ],
            ),
          ),
        ),
        _Layer(
          left: 58,
          top: 128,
          angle: -0.04,
          depth: 0.4,
          child: _Card(
            colorIndex: 0,
            width: 186,
            height: 144,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(context, context.l10n.sampleMorningPages, size: 17),
                const SizedBox(height: 12),
                const _Line(150),
                const SizedBox(height: 8),
                const _Line(126),
                const SizedBox(height: 8),
                const _Line(90),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: ink.reminder.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppIcon(AppIcons.reminder, size: 12, color: ink.reminder),
                      const SizedBox(width: 4),
                      Text(_time(context, 9), style: _small(context, color: ink.reminder)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _check(BuildContext context, bool done, double width) {
    final ink = context.ink;
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: done ? ink.accent : null,
            border: done ? null : Border.all(color: ink.ink.withValues(alpha: 0.35), width: 1.5),
          ),
          child: done ? Icon(Icons.check_rounded, size: 12, color: ink.onAccent) : null,
        ),
        const SizedBox(width: 8),
        _Line(width, opacity: done ? 0.1 : 0.2),
      ],
    );
  }
}

class _SquigglePainter extends CustomPainter {
  _SquigglePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final w = size.width, h = size.height;
    // A little hill-and-sun doodle.
    final hill = Path()
      ..moveTo(0, h * 0.85)
      ..quadraticBezierTo(w * 0.25, h * 0.35, w * 0.5, h * 0.7)
      ..quadraticBezierTo(w * 0.72, h * 0.95, w, h * 0.5);
    canvas.drawPath(hill, p);
    canvas.drawCircle(Offset(w * 0.74, h * 0.2), h * 0.12, p..color = AppPalette.reminder);
  }

  @override
  bool shouldRepaint(_SquigglePainter old) => old.color != color;
}

// ── 2. Organise ─────────────────────────────────────────────────────────────

class _OrganiseHero extends StatelessWidget {
  const _OrganiseHero(this.delta);

  final double delta;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    Widget sticky(int color, String text) => _Card(
          colorIndex: color,
          width: 122,
          height: 122,
          child: Column(
            children: [
              Transform.translate(offset: const Offset(0, -22), child: const _Tape()),
              Text(text, textAlign: TextAlign.center, style: AppTheme.serif(size: 16, color: ink.ink, height: 1.2)),
            ],
          ),
        );

    Widget folder(int color, String name, int count) => Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppPalette.folderColors[color].withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Center(child: AppIcon(AppIcons.folders, size: 16, color: AppPalette.folderColors[color])),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(name, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: ink.ink)),
            ),
            Text('$count', style: _small(context)),
          ],
        );

    return _Stage(
      delta: delta,
      layers: [
        _Layer(left: 18, top: 26, angle: -0.12, depth: 1.4, child: sticky(5, context.l10n.sampleCallBakery)),
        _Layer(right: 14, top: 40, angle: 0.1, depth: 1.0, child: sticky(2, context.l10n.sampleBigIdea)),
        _Layer(
          left: 46,
          top: 150,
          angle: -0.03,
          depth: 0.4,
          child: _Card(
            colorIndex: 0,
            width: 206,
            height: 128,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                folder(0, context.l10n.sampleWork, 12),
                folder(2, context.l10n.sampleIdeas, 8),
                folder(1, context.l10n.sampleTravel, 5),
              ],
            ),
          ),
        ),
        _Layer(
          right: 4,
          bottom: 4,
          angle: 0.05,
          depth: 0.8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: context.isDark ? ink.panel : Colors.white,
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: ink.line),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final i in const [1, 2, 3, 5, 6])
                  Container(
                    width: 16,
                    height: 16,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppPalette.noteColors[i].light,
                      border: Border.all(color: Colors.black.withValues(alpha: 0.08)),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ── 3. Remind ───────────────────────────────────────────────────────────────

class _RemindHero extends StatelessWidget {
  const _RemindHero(this.delta);

  final double delta;

  static const _today = 10;
  static const _withReminders = {4, 14, 18, 24};

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final dayStyle = _small(context, color: ink.inkBody, weight: FontWeight.w500);

    Widget cell(int day) {
      if (day < 1 || day > 31) return const SizedBox(width: 26, height: 26);
      final today = day == _today;
      return SizedBox(
        width: 26,
        height: 26,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (today) Container(decoration: BoxDecoration(color: ink.accent, shape: BoxShape.circle)),
            Text('$day', style: today ? dayStyle.copyWith(color: ink.onAccent, fontWeight: FontWeight.w700) : dayStyle),
            if (_withReminders.contains(day))
              Positioned(
                bottom: 0,
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(color: ink.reminder, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
      );
    }

    return _Stage(
      delta: delta,
      layers: [
        _Layer(
          left: 34,
          top: 22,
          angle: -0.03,
          depth: 0.5,
          child: _Card(
            colorIndex: 0,
            width: 232,
            height: 232,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _title(context, DateFormat.MMMM(context.l10n.localeName).format(DateTime(2026, 12)), size: 18),
                    const Spacer(),
                    AppIcon(AppIcons.calendar, size: 18, color: ink.inkMuted),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (var i = 0; i < 7; i++)
                      SizedBox(
                        width: 26,
                        child: Center(
                          child: Text(
                            // Narrow weekday, Monday first (1 Jan 2024 was a Monday).
                            DateFormat('EEEEE', context.l10n.localeName).format(DateTime(2024, 1, 1 + i)),
                            style: _small(context),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                for (var week = 0; week < 5; week++)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [for (var d = 0; d < 7; d++) cell(week * 7 + d)],
                  ),
              ],
            ),
          ),
        ),
        _Layer(
          right: -6,
          bottom: 12,
          angle: -0.04,
          depth: 1.4,
          child: Container(
            padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
            decoration: BoxDecoration(
              color: context.isDark ? const Color(0xFFECE8E1) : AppPalette.inkPill,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.22), blurRadius: 20, offset: const Offset(0, 10)),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(color: AppPalette.reminder, shape: BoxShape.circle),
                  child: const Center(child: AppIcon(AppIcons.reminder, size: 18, color: Colors.white)),
                ),
                const SizedBox(width: 10),
                Builder(builder: (context) {
                  final on = context.isDark ? AppPalette.inkPill : const Color(0xFFF7F3EC);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(context.l10n.sampleCallMom, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: on)),
                      Text(context.l10n.todayAt(_time(context, 18, 30)), style: _small(context, color: on.withValues(alpha: 0.7))),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ── 4. Private ──────────────────────────────────────────────────────────────

class _PrivateHero extends StatelessWidget {
  const _PrivateHero(this.delta);

  final double delta;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final surface = context.isDark ? ink.panel : Colors.white;
    return _Stage(
      delta: delta,
      layers: [
        _Layer(
          left: 80,
          top: 62,
          depth: 0.3,
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              color: ink.accent,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: ink.accent.withValues(alpha: 0.35), blurRadius: 30, offset: const Offset(0, 14)),
              ],
            ),
            child: Center(child: AppIcon(AppIcons.lock, size: 56, color: ink.onAccent)),
          ),
        ),
        _Layer(
          right: 22,
          top: 30,
          angle: 0.16,
          depth: 1.3,
          child: Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: ink.line),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 16, offset: const Offset(0, 8)),
              ],
            ),
            child: Center(child: AppIcon(AppIcons.fingerprint, size: 32, color: ink.accent)),
          ),
        ),
        _Layer(
          left: 14,
          top: 52,
          angle: -0.1,
          depth: 1.1,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: AppPalette.noteColor(7, Theme.of(context).brightness),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(context.l10n.onDevice, style: _small(context, color: ink.ink)),
          ),
        ),
        _Layer(
          left: 62,
          bottom: 22,
          depth: 0.7,
          child: Container(
            width: 176,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: ink.line),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 18, offset: const Offset(0, 8)),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < 4; i++)
                  Container(
                    width: 14,
                    height: 14,
                    margin: const EdgeInsets.symmetric(horizontal: 7),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i < 3 ? ink.accent : null,
                      border: i < 3 ? null : Border.all(color: ink.inkMuted, width: 1.5),
                    ),
                  ),
              ],
            ),
          ),
        ),
        // Small sparkle to balance the composition.
        _Layer(
          right: 40,
          bottom: 96,
          angle: math.pi / 4,
          depth: 1.6,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: ink.reminder, borderRadius: BorderRadius.circular(3)),
          ),
        ),
      ],
    );
  }
}
