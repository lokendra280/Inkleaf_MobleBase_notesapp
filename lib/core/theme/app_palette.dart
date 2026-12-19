import 'package:flutter/material.dart';

/// One selectable accent theme, with tuned tones for light and dark mode.
///
/// [swatch] is what the Settings picker shows. The other tones are tuned so
/// text on top of them stays readable in both modes.
class AccentOption {
  const AccentOption({
    required this.name,
    required this.swatch,
    required this.light,
    required this.dark,
    required this.onDark,
    required this.softLight,
    required this.softDark,
    required this.onSoftLight,
    required this.onSoftDark,
    required this.navActiveLight,
  });

  final String name;
  final Color swatch;

  /// Primary on paper (light) — buttons, active chips, checkmarks.
  final Color light;

  /// Primary on ink (dark) — a lifted tone that reads on #0B0D1A.
  final Color dark;
  final Color onDark;

  /// Tinted containers: selected tool, today marker, active toolbar button.
  final Color softLight;
  final Color softDark;
  final Color onSoftLight;
  final Color onSoftDark;

  /// Active tab pill inside the ink-dark nav bar (light mode).
  final Color navActiveLight;

  // Kept for call sites that only need the display colour.
  Color get color => swatch;
}

class NoteColor {
  const NoteColor(this.name, this.light, this.dark);
  final String name;
  final Color light;
  final Color dark;
}

/// Inkleaf's colour system: cool neutral backgrounds, a blue → indigo →
/// violet brand gradient, cyan for "done", and soft pastel note tints.
abstract final class AppPalette {
  static const paper = Color(0xFFF7F8FC);
  static const paperDark = Color(0xFF0B0D1A);

  /// Deep ink used for snack bars and tooltips in light mode.
  static const inkPill = Color(0xFF0F1222);

  // Brand colours, taken from the app icon.
  static const brandBlue = Color(0xFF2E6BFF);
  static const brandIndigo = Color(0xFF4A4CF2);
  static const brandViolet = Color(0xFF7A3BE6);
  static const cyan = Color(0xFF2FC6F2);
  static const cyanLight = Color(0xFF8CF5FF);

  /// The brand gradient: primary hero cards, the capture button, the logo.
  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandBlue, brandIndigo, brandViolet],
    stops: [0, 0.52, 1],
  );

  /// Reminder / due-date signal colour — independent of the accent.
  static const reminder = Color(0xFFC2550F);
  static const reminderDark = Color(0xFFFFB27A);

  static const accents = <AccentOption>[
    AccentOption(
      name: 'Indigo',
      swatch: Color(0xFF4A4CF2),
      light: Color(0xFF4A4CF2),
      dark: Color(0xFF8C9BFF),
      onDark: Color(0xFF0E1150),
      softLight: Color(0xFFEEF0FF),
      softDark: Color(0xFF262B57),
      onSoftLight: Color(0xFF3A37D6),
      onSoftDark: Color(0xFFDCE0FF),
      navActiveLight: Color(0xFFEEF0FF),
    ),
    AccentOption(
      name: 'Blue',
      swatch: Color(0xFF2E6BFF),
      light: Color(0xFF1F5BEB),
      dark: Color(0xFF8DB0FF),
      onDark: Color(0xFF0A1B45),
      softLight: Color(0xFFE1EEFF),
      softDark: Color(0xFF1D2F5A),
      onSoftLight: Color(0xFF1F4FC2),
      onSoftDark: Color(0xFFD6E4FF),
      navActiveLight: Color(0xFFE1EEFF),
    ),
    AccentOption(
      name: 'Violet',
      swatch: Color(0xFF7A3BE6),
      light: Color(0xFF7A3BE6),
      dark: Color(0xFFC2A3FF),
      onDark: Color(0xFF24104D),
      softLight: Color(0xFFECE8FF),
      softDark: Color(0xFF33265A),
      onSoftLight: Color(0xFF5B2BB5),
      onSoftDark: Color(0xFFE6DBFF),
      navActiveLight: Color(0xFFECE8FF),
    ),
    AccentOption(
      name: 'Cyan',
      swatch: Color(0xFF2FC6F2),
      light: Color(0xFF0A7899),
      dark: Color(0xFF6FDDF8),
      onDark: Color(0xFF032B37),
      softLight: Color(0xFFDDF6FD),
      softDark: Color(0xFF143F4C),
      onSoftLight: Color(0xFF075E79),
      onSoftDark: Color(0xFFC9F3FD),
      navActiveLight: Color(0xFFDDF6FD),
    ),
    AccentOption(
      name: 'Emerald',
      swatch: Color(0xFF12A37F),
      light: Color(0xFF0B7258),
      dark: Color(0xFF6ED9B9),
      onDark: Color(0xFF04291F),
      softLight: Color(0xFFDAF6EF),
      softDark: Color(0xFF163F35),
      onSoftLight: Color(0xFF0B5E49),
      onSoftDark: Color(0xFFCFF5EA),
      navActiveLight: Color(0xFFDAF6EF),
    ),
  ];

  static const noteColors = <NoteColor>[
    NoteColor('Paper', Color(0xFFFFFFFF), Color(0xFF1C2138)),
    NoteColor('Sage', Color(0xFFE5F3DF), Color(0xFF203527)),
    NoteColor('Peach', Color(0xFFFFE9DB), Color(0xFF3B2A25)),
    NoteColor('Lavender', Color(0xFFECE8FF), Color(0xFF2C2752)),
    NoteColor('Sky', Color(0xFFE1EEFF), Color(0xFF1D2E52)),
    NoteColor('Butter', Color(0xFFFFF4C7), Color(0xFF393322)),
    NoteColor('Rose', Color(0xFFFFE4EC), Color(0xFF3D2336)),
    NoteColor('Mint', Color(0xFFDAF6EF), Color(0xFF173A37)),
    NoteColor('Sand', Color(0xFFF1EDE6), Color(0xFF2D2B36)),
  ];

  static AccentOption accentOption(int index) => accents[index.clamp(0, accents.length - 1)];

  static Color accent(int index) => accentOption(index).swatch;

  static Color noteColor(int index, Brightness brightness) {
    final c = noteColors[index.clamp(0, noteColors.length - 1)];
    return brightness == Brightness.dark ? c.dark : c.light;
  }

  /// Folder swatches: saturated cousins of the note tints.
  static const folderColors = <Color>[
    Color(0xFF4A4CF2),
    Color(0xFF12A37F),
    Color(0xFFE8803C),
    Color(0xFF7A3BE6),
    Color(0xFF2E6BFF),
    Color(0xFFD9A20B),
    Color(0xFFE2557A),
    Color(0xFF1FB5C9),
    Color(0xFF8C7A66),
    Color(0xFF3A37D6),
  ];

  static Color folderColor(int index) => folderColors[index.clamp(0, folderColors.length - 1)];

  /// Ink colours for sketches and coloured text.
  static const inks = <Color>[
    Color(0xFF0F1222),
    Color(0xFF4A4CF2),
    Color(0xFF2FC6F2),
    Color(0xFF7A3BE6),
    Color(0xFF12A37F),
    Color(0xFFE5484D),
    Color(0xFFE8A10C),
  ];
}
