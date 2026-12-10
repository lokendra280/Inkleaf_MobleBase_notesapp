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

  /// Primary on ink (dark) — a lifted tone that reads on #111315.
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

/// Inkleaf's colour system: warm paper backgrounds, an ink-dark
/// navigation pill, and soft botanical note colours.
abstract final class AppPalette {
  static const paper = Color(0xFFF7F3EC);
  static const paperDark = Color(0xFF111315);
  static const inkPill = Color(0xFF1C1F23);

  /// Reminder / due-date signal colour — independent of the accent.
  static const reminder = Color(0xFFE36414);
  static const reminderDark = Color(0xFFF0965A);

  static const accents = <AccentOption>[
    AccentOption(
      name: 'Lagoon',
      swatch: Color(0xFF0F4C5C),
      light: Color(0xFF0F4C5C),
      dark: Color(0xFF7FC3D3),
      onDark: Color(0xFF0B2A31),
      softLight: Color(0xFFC6E1E7),
      softDark: Color(0xFF1F4650),
      onSoftLight: Color(0xFF0F4C5C),
      onSoftDark: Color(0xFFBFE3EC),
      navActiveLight: Color(0xFFB9DCE4),
    ),
    AccentOption(
      name: 'Ember',
      swatch: Color(0xFFE36414),
      light: Color(0xFFB4500F),
      dark: Color(0xFFF0965A),
      onDark: Color(0xFF3A1A05),
      softLight: Color(0xFFFBDCC6),
      softDark: Color(0xFF4A2A18),
      onSoftLight: Color(0xFF8A3A08),
      onSoftDark: Color(0xFFFFD3B5),
      navActiveLight: Color(0xFFF6C9AA),
    ),
    AccentOption(
      name: 'Plum',
      swatch: Color(0xFF6A4C93),
      light: Color(0xFF6A4C93),
      dark: Color(0xFFC3AEE6),
      onDark: Color(0xFF2A1A40),
      softLight: Color(0xFFE3D9F2),
      softDark: Color(0xFF3A2D52),
      onSoftLight: Color(0xFF4E3470),
      onSoftDark: Color(0xFFE3D6F7),
      navActiveLight: Color(0xFFD8CAEE),
    ),
    AccentOption(
      name: 'Fern',
      swatch: Color(0xFF2D6A4F),
      light: Color(0xFF2D6A4F),
      dark: Color(0xFF8FD0AE),
      onDark: Color(0xFF0E2C1F),
      softLight: Color(0xFFCBE6D7),
      softDark: Color(0xFF1F4434),
      onSoftLight: Color(0xFF1F4D38),
      onSoftDark: Color(0xFFC3EBD5),
      navActiveLight: Color(0xFFBFE0CD),
    ),
    AccentOption(
      name: 'Harbor',
      swatch: Color(0xFF3D5A80),
      light: Color(0xFF3D5A80),
      dark: Color(0xFFA9C2E4),
      onDark: Color(0xFF15253A),
      softLight: Color(0xFFD3DEEC),
      softDark: Color(0xFF26374F),
      onSoftLight: Color(0xFF2C4463),
      onSoftDark: Color(0xFFD2E1F5),
      navActiveLight: Color(0xFFC6D5E9),
    ),
  ];

  static const noteColors = <NoteColor>[
    NoteColor('Paper', Color(0xFFFFFFFF), Color(0xFF1E2124)),
    NoteColor('Sage', Color(0xFFDDE5D3), Color(0xFF2C3A2A)),
    NoteColor('Peach', Color(0xFFFFD8BE), Color(0xFF4A3426)),
    NoteColor('Lavender', Color(0xFFE2D9F3), Color(0xFF352E47)),
    NoteColor('Sky', Color(0xFFD3E4F1), Color(0xFF243747)),
    NoteColor('Butter', Color(0xFFFFF1B8), Color(0xFF4A4220)),
    NoteColor('Rose', Color(0xFFF8D5DC), Color(0xFF4A2C33)),
    NoteColor('Mint', Color(0xFFCDEFE3), Color(0xFF1F3F35)),
    NoteColor('Sand', Color(0xFFEADFCB), Color(0xFF3D362B)),
  ];

  static AccentOption accentOption(int index) => accents[index.clamp(0, accents.length - 1)];

  static Color accent(int index) => accentOption(index).swatch;

  static Color noteColor(int index, Brightness brightness) {
    final c = noteColors[index.clamp(0, noteColors.length - 1)];
    return brightness == Brightness.dark ? c.dark : c.light;
  }

  /// Folder swatches reuse the note colours' saturated cousins.
  static const folderColors = <Color>[
    Color(0xFF0F4C5C),
    Color(0xFF7A9E7E),
    Color(0xFFE38B5B),
    Color(0xFF8E7CC3),
    Color(0xFF5B8DB8),
    Color(0xFFD9B44A),
    Color(0xFFD27A8C),
    Color(0xFF4FA88B),
    Color(0xFFA68A64),
    Color(0xFF3D5A80),
  ];

  static Color folderColor(int index) => folderColors[index.clamp(0, folderColors.length - 1)];

  /// Ink colours for sketches and coloured text.
  static const inks = <Color>[
    Color(0xFF1B1B1F),
    Color(0xFF0F4C5C),
    Color(0xFFE36414),
    Color(0xFF6A4C93),
    Color(0xFF2D6A4F),
    Color(0xFFD1495B),
    Color(0xFFEDAE49),
  ];
}
