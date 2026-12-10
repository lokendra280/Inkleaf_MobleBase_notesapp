import 'package:flutter/material.dart';

import 'app_palette.dart';

/// Inkleaf design tokens that Material's [ColorScheme] has no slot for.
///
/// Read them with `context.ink`.
@immutable
class InkColors extends ThemeExtension<InkColors> {
  const InkColors({
    required this.paper,
    required this.ink,
    required this.inkBody,
    required this.inkMuted,
    required this.muted,
    required this.line,
    required this.panel,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
    required this.onAccentSoft,
    required this.navBar,
    required this.navIdle,
    required this.navActive,
    required this.onNavActive,
    required this.reminder,
    required this.danger,
    required this.scrim,
    required this.divider,
    required this.chipOnNote,
  });

  factory InkColors.of(AccentOption accent, Brightness brightness) {
    if (brightness == Brightness.dark) {
      return InkColors(
        paper: AppPalette.paperDark,
        ink: const Color(0xFFECE8E1),
        inkBody: const Color(0xFFC4C9CE),
        inkMuted: const Color(0xFFA9AFB5),
        muted: const Color(0xFF25292D),
        line: const Color(0xFF2C3136),
        panel: const Color(0xFF1A1D20),
        accent: accent.dark,
        onAccent: accent.onDark,
        accentSoft: accent.softDark,
        onAccentSoft: accent.onSoftDark,
        navBar: const Color(0xFF2A2E33),
        navIdle: const Color(0xFFA9AFB5),
        navActive: accent.softDark,
        onNavActive: accent.onSoftDark,
        reminder: AppPalette.reminderDark,
        danger: const Color(0xFFF2B8B5),
        scrim: const Color(0x99000000),
        divider: const Color(0x12FFFFFF),
        chipOnNote: const Color(0x1AFFFFFF),
      );
    }
    return InkColors(
      paper: AppPalette.paper,
      ink: const Color(0xFF1C1F23),
      inkBody: const Color(0xFF4A4F55),
      inkMuted: const Color(0xFF5A5F66),
      muted: const Color(0xFFECE8E1),
      line: const Color(0xFFE2DCD1),
      panel: const Color(0xFFEFEBE4),
      accent: accent.light,
      onAccent: Colors.white,
      accentSoft: accent.softLight,
      onAccentSoft: accent.onSoftLight,
      navBar: AppPalette.inkPill,
      navIdle: const Color(0xFFC9CCD0),
      navActive: accent.navActiveLight,
      onNavActive: accent.onSoftLight,
      reminder: AppPalette.reminder,
      danger: const Color(0xFFB3261E),
      scrim: const Color(0x731C1F23),
      divider: const Color(0x121C1F23),
      chipOnNote: const Color(0xFFECE8E1),
    );
  }

  /// Page background.
  final Color paper;

  /// Primary text and icons.
  final Color ink;

  /// Body copy inside cards (slightly softer than [ink]).
  final Color inkBody;

  /// Secondary text, captions, idle icons.
  final Color inkMuted;

  /// Filled controls: round icon buttons, idle chips, keypad keys.
  final Color muted;

  /// Hairlines and outlines.
  final Color line;

  /// Raised panels such as the calendar month card.
  final Color panel;

  final Color accent;
  final Color onAccent;
  final Color accentSoft;
  final Color onAccentSoft;

  final Color navBar;
  final Color navIdle;
  final Color navActive;
  final Color onNavActive;

  final Color reminder;
  final Color danger;
  final Color scrim;

  /// Separators between checklist rows.
  final Color divider;

  /// Meta chips drawn on top of a coloured note.
  final Color chipOnNote;

  @override
  InkColors copyWith() => this;

  @override
  InkColors lerp(covariant InkColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return InkColors(
      paper: l(paper, other.paper),
      ink: l(ink, other.ink),
      inkBody: l(inkBody, other.inkBody),
      inkMuted: l(inkMuted, other.inkMuted),
      muted: l(muted, other.muted),
      line: l(line, other.line),
      panel: l(panel, other.panel),
      accent: l(accent, other.accent),
      onAccent: l(onAccent, other.onAccent),
      accentSoft: l(accentSoft, other.accentSoft),
      onAccentSoft: l(onAccentSoft, other.onAccentSoft),
      navBar: l(navBar, other.navBar),
      navIdle: l(navIdle, other.navIdle),
      navActive: l(navActive, other.navActive),
      onNavActive: l(onNavActive, other.onNavActive),
      reminder: l(reminder, other.reminder),
      danger: l(danger, other.danger),
      scrim: l(scrim, other.scrim),
      divider: l(divider, other.divider),
      chipOnNote: l(chipOnNote, other.chipOnNote),
    );
  }
}

extension InkColorsX on BuildContext {
  InkColors get ink => Theme.of(this).extension<InkColors>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
