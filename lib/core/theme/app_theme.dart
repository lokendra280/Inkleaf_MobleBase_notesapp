import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_palette.dart';
import 'ink_colors.dart';

abstract final class AppTheme {
  static ThemeData build({required AccentOption accent, required Brightness brightness}) {
    final ink = InkColors.of(accent, brightness);
    final isDark = brightness == Brightness.dark;

    final scheme = ColorScheme.fromSeed(seedColor: accent.swatch, brightness: brightness).copyWith(
      primary: ink.accent,
      onPrimary: ink.onAccent,
      primaryContainer: ink.accentSoft,
      onPrimaryContainer: ink.onAccentSoft,
      secondary: ink.accent,
      onSecondary: ink.onAccent,
      tertiary: ink.reminder,
      surface: ink.paper,
      onSurface: ink.ink,
      onSurfaceVariant: ink.inkMuted,
      surfaceContainerLowest: ink.paper,
      surfaceContainerLow: ink.paper,
      surfaceContainer: ink.panel,
      surfaceContainerHigh: ink.muted,
      surfaceContainerHighest: ink.muted,
      outline: ink.inkMuted,
      outlineVariant: ink.line,
      error: ink.danger,
      scrim: ink.scrim,
    );

    final base = ThemeData(brightness: brightness, useMaterial3: true).textTheme;
    final textTheme = GoogleFonts.dmSansTextTheme(base).apply(
      bodyColor: ink.ink,
      displayColor: ink.ink,
    );

    final pill = RoundedRectangleBorder(borderRadius: BorderRadius.circular(20));

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: ink.paper,
      canvasColor: ink.paper,
      textTheme: textTheme,
      extensions: [ink],
      splashFactory: InkSparkle.splashFactory,
      iconTheme: IconThemeData(color: ink.ink, size: 22),
      dividerTheme: DividerThemeData(color: ink.line, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: ink.paper,
        foregroundColor: ink.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 4,
        titleTextStyle: serif(size: 20, color: ink.ink),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ink.accent,
        foregroundColor: ink.onAccent,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        extendedTextStyle: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w700),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: ink.paper,
        modalBackgroundColor: ink.paper,
        surfaceTintColor: Colors.transparent,
        showDragHandle: false,
        modalBarrierColor: ink.scrim,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: ink.paper,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: serif(size: 20, color: ink.ink),
        contentTextStyle: GoogleFonts.dmSans(fontSize: 15, color: ink.inkBody, height: 1.45),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: isDark ? ink.panel : Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: GoogleFonts.dmSans(fontSize: 15, color: ink.ink),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ink.muted,
        hintStyle: TextStyle(color: ink.inkMuted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ink.accent, width: 1.5),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: ink.accent,
        selectionColor: ink.accent.withValues(alpha: 0.25),
        selectionHandleColor: ink.accent,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ink.accent,
          foregroundColor: ink.onAccent,
          minimumSize: const Size(64, 40),
          padding: const EdgeInsets.symmetric(horizontal: 18),
          shape: pill,
          textStyle: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ink.accent,
          shape: pill,
          textStyle: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: ink.accent,
        inactiveTrackColor: ink.line,
        thumbColor: ink.accent,
        overlayColor: ink.accent.withValues(alpha: 0.12),
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10, elevation: 0, pressedElevation: 0),
        trackShape: const RoundedRectSliderTrackShape(),
        showValueIndicator: ShowValueIndicator.never,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: ink.accent,
        linearTrackColor: ink.accent.withValues(alpha: 0.15),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? const Color(0xFFECE8E1) : AppPalette.inkPill,
        contentTextStyle: GoogleFonts.dmSans(
          fontSize: 14,
          color: isDark ? AppPalette.inkPill : const Color(0xFFF7F3EC),
        ),
        actionTextColor: isDark ? accent.light : accent.dark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: ink.navBar, borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.dmSans(fontSize: 12, color: const Color(0xFFF7F3EC)),
      ),
    );
  }

  /// Serif display face used for titles — gives Inkleaf its bookish voice.
  static TextStyle serif({
    double size = 18,
    FontWeight weight = FontWeight.w700,
    Color? color,
    double? height,
  }) =>
      GoogleFonts.fraunces(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );
}
