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
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(base).apply(
      bodyColor: ink.ink,
      displayColor: ink.ink,
    );

    final pill = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));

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
      cardTheme: CardThemeData(
        color: ink.panel,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: ink.line),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ink.accent,
        foregroundColor: ink.onAccent,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        extendedTextStyle: GoogleFonts.plusJakartaSans(fontSize: 15, fontWeight: FontWeight.w700),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: isDark ? ink.panel : Colors.white,
        modalBackgroundColor: isDark ? ink.panel : Colors.white,
        surfaceTintColor: Colors.transparent,
        showDragHandle: false,
        modalBarrierColor: ink.scrim,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? ink.panel : Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: serif(size: 20, color: ink.ink),
        contentTextStyle: GoogleFonts.plusJakartaSans(fontSize: 15, color: ink.inkBody, height: 1.45),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: isDark ? ink.panel : Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: GoogleFonts.plusJakartaSans(fontSize: 15, color: ink.ink),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? ink.muted : Colors.white,
        hintStyle: TextStyle(color: ink.inkMuted, fontWeight: FontWeight.w500),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: ink.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: ink.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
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
          minimumSize: const Size(64, 44),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: pill,
          textStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ink.accent,
          shape: pill,
          textStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink.ink,
          minimumSize: const Size(64, 44),
          side: BorderSide(color: ink.line, width: 1.5),
          shape: pill,
          textStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        side: BorderSide(color: isDark ? ink.line : const Color(0xFFC4C9FF), width: 2),
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppPalette.cyan : Colors.transparent,
        ),
        checkColor: const WidgetStatePropertyAll(Colors.white),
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
        backgroundColor: isDark ? const Color(0xFFEEF0FF) : AppPalette.inkPill,
        contentTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          color: isDark ? AppPalette.inkPill : const Color(0xFFF7F8FC),
        ),
        actionTextColor: isDark ? accent.light : accent.dark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: AppPalette.inkPill, borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.plusJakartaSans(fontSize: 12, color: const Color(0xFFF7F8FC)),
      ),
    );
  }

  /// Display face for titles. Inkleaf now uses Plus Jakarta Sans throughout;
  /// the name stays so title call sites keep working. Titles are ExtraBold
  /// with slightly tight tracking.
  static TextStyle serif({
    double size = 18,
    FontWeight weight = FontWeight.w800,
    Color? color,
    double? height,
  }) =>
      GoogleFonts.plusJakartaSans(
        fontSize: size,
        fontWeight: weight == FontWeight.w700 ? FontWeight.w800 : weight,
        color: color,
        height: height,
        letterSpacing: size >= 20 ? -0.02 * size : -0.01 * size,
      );
}
