import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' show DateFormat;
import '../../../../l10n/l10n.dart';

/// Groups shown as tabs in the background picker.
enum SketchCategory {
  simple,
  planner,
  creative,
  study,
  work;

  String label(AppLocalizations l) => switch (this) {
        simple => l.tplCategorySimple,
        planner => l.tplCategoryPlanner,
        creative => l.tplCategoryCreative,
        study => l.tplCategoryStudy,
        work => l.tplCategoryWork,
      };
}

/// A page template drawn underneath a sketch.
///
/// Templates are vector drawings laid out on a reference page (300 × 400 in
/// portrait, 400 × 300 in landscape) and scaled to whatever size they are shown
/// at, so thumbnails, the preview and the canvas all look identical and stay
/// sharp in the exported PNG.
class SketchBackground {
  const SketchBackground({required this.id, required this.category, required this.draw});

  final String id;
  final SketchCategory category;

  /// Display name in the app's language.
  String name(AppLocalizations l) => l.templateName(id);

  /// Draws the template inside the reference page [page]; [l] supplies the
  /// printed headings (TO DO, NOTES…) in the app's language.
  final void Function(Canvas canvas, Size page, AppLocalizations l) draw;

  static const portraitPage = Size(300, 400);
  static const landscapePage = Size(400, 300);

  static Size pageFor({required bool landscape}) => landscape ? landscapePage : portraitPage;

  /// Paints the paper and the template, scaled to fill [size].
  void paint(Canvas canvas, Size size, {required bool landscape, required AppLocalizations labels}) {
    canvas.drawRect(Offset.zero & size, Paint()..color = _Ink.paper);
    final page = pageFor(landscape: landscape);
    canvas.save();
    canvas.scale(size.width / page.width, size.height / page.height);
    draw(canvas, page, labels);
    canvas.restore();
  }
}

/// Paints a [SketchBackground] filling its box.
class SketchBackgroundPainter extends CustomPainter {
  const SketchBackgroundPainter(this.background, {required this.landscape, required this.labels});

  final SketchBackground background;
  final bool landscape;
  final AppLocalizations labels;

  @override
  void paint(Canvas canvas, Size size) => background.paint(canvas, size, landscape: landscape, labels: labels);

  @override
  bool shouldRepaint(SketchBackgroundPainter old) =>
      old.background.id != background.id || old.landscape != landscape || old.labels.localeName != labels.localeName;
}

/// The catalogue of built-in templates.
abstract final class SketchBackgrounds {
  static const blankId = 'blank';

  /// Template labels use DM Sans, like the rest of the app. Unit tests switch
  /// this off because google_fonts can't load fonts without a widget binding.
  @visibleForTesting
  static bool useAppFont = true;

  static final List<SketchBackground> all = [
    // Simple
    const SketchBackground(id: blankId, category: SketchCategory.simple, draw: _blank),
    const SketchBackground(id: 'lined', category: SketchCategory.simple, draw: _lined),
    const SketchBackground(id: 'grid', category: SketchCategory.simple, draw: _grid),
    const SketchBackground(id: 'dots', category: SketchCategory.simple, draw: _dots),
    const SketchBackground(id: 'graph', category: SketchCategory.simple, draw: _graph),
    const SketchBackground(id: 'iso', category: SketchCategory.simple, draw: _isoDots),
    // Planner
    const SketchBackground(id: 'todo', category: SketchCategory.planner, draw: _todo),
    const SketchBackground(id: 'daily', category: SketchCategory.planner, draw: _daily),
    const SketchBackground(id: 'weekly', category: SketchCategory.planner, draw: _weekly),
    const SketchBackground(id: 'monthly', category: SketchCategory.planner, draw: _monthly),
    const SketchBackground(id: 'habits', category: SketchCategory.planner, draw: _habits),
    const SketchBackground(id: 'goals', category: SketchCategory.planner, draw: _goals),
    // Creative
    const SketchBackground(id: 'storyboard', category: SketchCategory.creative, draw: _storyboard),
    const SketchBackground(id: 'comic', category: SketchCategory.creative, draw: _comic),
    const SketchBackground(id: 'moodboard', category: SketchCategory.creative, draw: _moodboard),
    const SketchBackground(id: 'web', category: SketchCategory.creative, draw: _radarWeb),
    const SketchBackground(id: 'mandala', category: SketchCategory.creative, draw: _mandala),
    const SketchBackground(
        id: 'perspective', category: SketchCategory.creative, draw: _perspective),
    // Study
    const SketchBackground(id: 'cornell', category: SketchCategory.study, draw: _cornell),
    const SketchBackground(id: 'handwriting', category: SketchCategory.study, draw: _handwriting),
    const SketchBackground(id: 'axes', category: SketchCategory.study, draw: _axes),
    const SketchBackground(id: 'mindmap', category: SketchCategory.study, draw: _mindMap),
    const SketchBackground(id: 'staff', category: SketchCategory.study, draw: _staff),
    const SketchBackground(id: 'vocab', category: SketchCategory.study, draw: _vocabulary),
    // Work
    const SketchBackground(id: 'meeting', category: SketchCategory.work, draw: _meeting),
    const SketchBackground(id: 'kanban', category: SketchCategory.work, draw: _kanban),
    const SketchBackground(id: 'matrix', category: SketchCategory.work, draw: _matrix),
    const SketchBackground(id: 'swot', category: SketchCategory.work, draw: _swot),
    const SketchBackground(id: 'timeline', category: SketchCategory.work, draw: _timeline),
    const SketchBackground(id: 'wireframe', category: SketchCategory.work, draw: _wireframe),
  ];

  static SketchBackground byId(String id) => all.firstWhere((b) => b.id == id, orElse: () => all.first);

  static List<SketchBackground> inCategory(SketchCategory c) => [
        for (final b in all)
          if (b.category == c) b
      ];
}

// ---------------------------------------------------------------------------
// Palette: soft enough to sit behind ink without competing with it.

abstract final class _Ink {
  static const paper = Color(0xFFFFFFFF);
  static const line = Color(0xFFD9DEE5);
  static const lineStrong = Color(0xFFB9C2CD);
  static const label = Color(0xFF8A929C);
  static const margin = Color(0xFFF2B8B5);
  static const blue = Color(0xFFDCEAF6);
  static const blueLine = Color(0xFFBCD6EE);
  static const pink = Color(0xFFFBE1E4);
  static const pinkLine = Color(0xFFF2BAC2);
  static const yellow = Color(0xFFFDF0C4);
  static const yellowLine = Color(0xFFF1D78A);
  static const green = Color(0xFFDDEFDD);
  static const greenLine = Color(0xFFB4D8B4);
  static const lavender = Color(0xFFE8E2F7);
  static const lavenderLine = Color(0xFFC9BDEB);
  static const peach = Color(0xFFFDE4D6);
  static const peachLine = Color(0xFFF4BE9F);

  static const pastels = [blue, pink, yellow, green, lavender, peach];
  static const pastelLines = [blueLine, pinkLine, yellowLine, greenLine, lavenderLine, peachLine];
}

const _m = 16.0; // page margin

Paint _stroke(Color c, [double w = 0.8]) => Paint()
  ..color = c
  ..strokeWidth = w
  ..style = PaintingStyle.stroke
  ..strokeCap = StrokeCap.round;

Paint _fill(Color c) => Paint()..color = c;

bool _isLandscape(Size s) => s.width > s.height;

Rect _content(Size s, {double top = _m}) => Rect.fromLTRB(_m, top, s.width - _m, s.height - _m);

void _hLines(Canvas c, Rect r, double gap, Paint p, {double? start}) {
  for (var y = start ?? r.top + gap; y <= r.bottom + 0.01; y += gap) {
    c.drawLine(Offset(r.left, y), Offset(r.right, y), p);
  }
}

void _vLines(Canvas c, Rect r, double gap, Paint p) {
  for (var x = r.left + gap; x < r.right - 0.01; x += gap) {
    c.drawLine(Offset(x, r.top), Offset(x, r.bottom), p);
  }
}

/// Weekday names Monday→Sunday in the app's language ('EEE' Mon, 'EEEEE' M).
List<String> _weekdays(AppLocalizations l, String pattern) =>
    [for (var i = 0; i < 7; i++) DateFormat(pattern, l.localeName).format(DateTime(2024, 1, 1 + i))];

void _dashed(Canvas c, Offset a, Offset b, Paint p, {double dash = 3, double gap = 2.5}) {
  final total = (b - a).distance;
  if (total == 0) return;
  final dir = (b - a) / total;
  for (var d = 0.0; d < total; d += dash + gap) {
    c.drawLine(a + dir * d, a + dir * math.min(d + dash, total), p);
  }
}

void _box(Canvas c, Rect r, {Color? fill, Color? border, double radius = 6, double width = 0.9}) {
  final rr = RRect.fromRectAndRadius(r, Radius.circular(radius));
  if (fill != null) c.drawRRect(rr, _fill(fill));
  if (border != null) c.drawRRect(rr, _stroke(border, width));
}

void _text(
  Canvas c,
  String s,
  Offset at, {
  double size = 7,
  Color color = _Ink.label,
  FontWeight weight = FontWeight.w600,
  bool center = false,
}) {
  final tp = TextPainter(
    text: TextSpan(
      text: s,
      style: SketchBackgrounds.useAppFont
          ? GoogleFonts.plusJakartaSans(fontSize: size, color: color, fontWeight: weight)
          : TextStyle(fontSize: size, color: color, fontWeight: weight),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  tp.paint(c, center ? at - Offset(tp.width / 2, tp.height / 2) : at);
}

void _checkbox(Canvas c, Offset topLeft, double size, Color color) =>
    _box(c, topLeft & Size(size, size), border: color, radius: 2, width: 0.9);

/// Splits [r] into a [cols] × [rows] grid of cells separated by [gap].
List<Rect> _cells(Rect r, int cols, int rows, {double gap = 8}) {
  final w = (r.width - gap * (cols - 1)) / cols;
  final h = (r.height - gap * (rows - 1)) / rows;
  return [
    for (var y = 0; y < rows; y++)
      for (var x = 0; x < cols; x++) Rect.fromLTWH(r.left + x * (w + gap), r.top + y * (h + gap), w, h),
  ];
}

// ---------------------------------------------------------------------------
// Simple

void _blank(Canvas c, Size s, AppLocalizations l) {}

void _lined(Canvas c, Size s, AppLocalizations l) {
  _hLines(c, Rect.fromLTWH(0, 0, s.width, s.height), 18, _stroke(_Ink.blueLine), start: 40);
  c.drawLine(const Offset(38, 0), Offset(38, s.height), _stroke(_Ink.margin));
}

void _grid(Canvas c, Size s, AppLocalizations l) {
  final r = Offset.zero & s;
  final p = _stroke(_Ink.line, 0.6);
  _hLines(c, r, 15, p);
  _vLines(c, r, 15, p);
}

void _dots(Canvas c, Size s, AppLocalizations l) {
  final p = _fill(_Ink.lineStrong);
  for (var y = 15.0; y < s.height; y += 15) {
    for (var x = 15.0; x < s.width; x += 15) {
      c.drawCircle(Offset(x, y), 0.9, p);
    }
  }
}

void _graph(Canvas c, Size s, AppLocalizations l) {
  final r = Offset.zero & s;
  _hLines(c, r, 7.5, _stroke(_Ink.blue, 0.5));
  _vLines(c, r, 7.5, _stroke(_Ink.blue, 0.5));
  _hLines(c, r, 37.5, _stroke(_Ink.blueLine, 0.8));
  _vLines(c, r, 37.5, _stroke(_Ink.blueLine, 0.8));
}

void _isoDots(Canvas c, Size s, AppLocalizations l) {
  const dx = 16.0;
  final dy = dx * math.sin(math.pi / 3);
  final p = _fill(_Ink.lineStrong);
  var row = 0;
  for (var y = 12.0; y < s.height; y += dy, row++) {
    for (var x = row.isOdd ? dx : dx / 2; x < s.width; x += dx) {
      c.drawCircle(Offset(x, y), 0.9, p);
    }
  }
}

// ---------------------------------------------------------------------------
// Planner

void _todo(Canvas c, Size s, AppLocalizations l) {
  _box(c, Rect.fromLTWH(_m, _m, s.width * 0.5, 26), fill: _Ink.yellow, radius: 8);
  _text(c, l.pgTodo, const Offset(_m + 10, _m + 8), size: 8, weight: FontWeight.w700);
  final line = _stroke(_Ink.line);
  for (var y = _m + 50; y < s.height - _m; y += 24) {
    _checkbox(c, Offset(_m + 2, y - 10), 9, _Ink.yellowLine);
    _dashed(c, Offset(_m + 18, y), Offset(s.width - _m, y), line);
  }
}

void _daily(Canvas c, Size s, AppLocalizations l) {
  _box(c, Rect.fromLTWH(_m, _m, s.width - _m * 2, 26), fill: _Ink.peach, radius: 8);
  _text(c, l.pgToday, const Offset(_m + 10, _m + 8), size: 8, weight: FontWeight.w700);
  final top = _m + 40;
  final rows = _isLandscape(s) ? 12 : 17;
  final gap = (s.height - _m - top) / rows;
  final line = _stroke(_Ink.line);
  for (var i = 0; i <= rows; i++) {
    final y = top + i * gap;
    c.drawLine(Offset(_m + 30, y), Offset(s.width - _m, y), line);
    if (i < rows) {
      final hour = 6 + i;
      _text(c, DateFormat.j(l.localeName).format(DateTime(2024, 1, 1, hour)), Offset(_m, y + 2), size: 6);
    }
  }
  c.drawLine(Offset(_m + 30, top), Offset(_m + 30, s.height - _m), _stroke(_Ink.peachLine));
}

void _weekly(Canvas c, Size s, AppLocalizations l) {
  final days = [..._weekdays(l, 'EEE').map((d) => d.toUpperCase()), l.pgNotes];
  final landscape = _isLandscape(s);
  final cells = _cells(_content(s), landscape ? 4 : 2, landscape ? 2 : 4);
  for (var i = 0; i < cells.length; i++) {
    final r = cells[i];
    final color = _Ink.pastels[i % _Ink.pastels.length];
    _box(c, r, border: _Ink.pastelLines[i % _Ink.pastelLines.length], radius: 8);
    _box(c, Rect.fromLTWH(r.left, r.top, r.width, 16), fill: color, radius: 8);
    c.drawRect(Rect.fromLTWH(r.left + 0.5, r.top + 8, r.width - 1, 8), _fill(color));
    _text(c, days[i], Offset(r.left + 8, r.top + 4), size: 6.5, weight: FontWeight.w700);
    _hLines(c, Rect.fromLTRB(r.left + 8, r.top + 16, r.right - 8, r.bottom - 4), 14, _stroke(_Ink.line, 0.6));
  }
}

void _monthly(Canvas c, Size s, AppLocalizations l) {
  final week = _weekdays(l, 'EEEEE');
  _box(c, Rect.fromLTWH(_m, _m, s.width - _m * 2, 26), fill: _Ink.lavender, radius: 8);
  _text(c, l.pgMonth, const Offset(_m + 10, _m + 8), size: 8, weight: FontWeight.w700);
  final area = _content(s, top: _m + 34);
  final colW = area.width / 7;
  for (var i = 0; i < 7; i++) {
    _text(c, week[i], Offset(area.left + colW * i + colW / 2, area.top + 6), size: 6.5, center: true);
  }
  final grid = Rect.fromLTRB(area.left, area.top + 14, area.right, area.bottom);
  final rowH = grid.height / 5;
  final p = _stroke(_Ink.lavenderLine, 0.7);
  _box(c, grid, border: _Ink.lavenderLine, radius: 6);
  for (var i = 1; i < 5; i++) {
    c.drawLine(Offset(grid.left, grid.top + rowH * i), Offset(grid.right, grid.top + rowH * i), p);
  }
  for (var i = 1; i < 7; i++) {
    c.drawLine(Offset(grid.left + colW * i, grid.top), Offset(grid.left + colW * i, grid.bottom), p);
  }
}

void _habits(Canvas c, Size s, AppLocalizations l) {
  _box(c, Rect.fromLTWH(_m, _m, s.width * 0.5, 26), fill: _Ink.green, radius: 8);
  _text(c, l.pgHabits, const Offset(_m + 10, _m + 8), size: 8, weight: FontWeight.w700);
  final area = _content(s, top: _m + 40);
  const nameW = 70.0;
  final days = _isLandscape(s) ? 14 : 10;
  final cell = (area.width - nameW) / days;
  for (var d = 0; d < days; d++) {
    _text(c, '${d + 1}', Offset(area.left + nameW + cell * d + cell / 2, area.top + 4), size: 6, center: true);
  }
  final line = _stroke(_Ink.line, 0.6);
  for (var y = area.top + 12; y + cell <= area.bottom; y += cell + 4) {
    c.drawLine(Offset(area.left, y + cell - 2), Offset(area.left + nameW - 8, y + cell - 2), line);
    for (var d = 0; d < days; d++) {
      c.drawCircle(
        Offset(area.left + nameW + cell * d + cell / 2, y + cell / 2),
        cell * 0.32,
        _stroke(_Ink.greenLine, 0.8),
      );
    }
  }
}

void _goals(Canvas c, Size s, AppLocalizations l) {
  final landscape = _isLandscape(s);
  final cells = _cells(_content(s), landscape ? 3 : 1, landscape ? 1 : 3, gap: 12);
  for (var i = 0; i < cells.length; i++) {
    final r = cells[i];
    _box(c, r, fill: _Ink.pastels[i * 2 % 6], radius: 12);
    c.drawCircle(Offset(r.left + 18, r.top + 18), 9, _fill(_Ink.paper));
    _text(c, '${i + 1}', Offset(r.left + 18, r.top + 18), size: 8, weight: FontWeight.w700, center: true);
    final lines = Rect.fromLTRB(r.left + 12, r.top + 32, r.right - 12, r.bottom - 8);
    _hLines(c, lines, 16, _stroke(_Ink.pastelLines[i * 2 % 6], 0.7), start: lines.top + 10);
  }
}

// ---------------------------------------------------------------------------
// Creative

void _storyboard(Canvas c, Size s, AppLocalizations l) {
  final landscape = _isLandscape(s);
  final cells = _cells(_content(s), landscape ? 3 : 2, landscape ? 2 : 3, gap: 12);
  for (final r in cells) {
    final frame = Rect.fromLTRB(r.left, r.top, r.right, r.bottom - 22);
    _box(c, frame, border: _Ink.lineStrong, radius: 4, width: 1);
    _hLines(c, Rect.fromLTRB(r.left, frame.bottom, r.right, r.bottom), 9, _stroke(_Ink.line, 0.6));
  }
}

void _comic(Canvas c, Size s, AppLocalizations l) {
  final r = _content(s);
  const g = 7.0;
  final p = _stroke(const Color(0xFF7D858F), 1.4);
  final landscape = _isLandscape(s);
  final rows = landscape ? [0.55, 0.45] : [0.3, 0.38, 0.32];
  final splits = landscape
      ? [
          [0.35, 0.65],
          [0.25, 0.45, 0.3],
        ]
      : [
          [0.6, 0.4],
          [1.0],
          [0.33, 0.34, 0.33],
        ];
  final usableH = r.height - g * (rows.length - 1);
  var y = r.top;
  for (var i = 0; i < rows.length; i++) {
    final h = usableH * rows[i];
    final usableW = r.width - g * (splits[i].length - 1);
    var x = r.left;
    for (final f in splits[i]) {
      final w = usableW * f;
      c.drawRect(Rect.fromLTWH(x, y, w, h), p);
      x += w + g;
    }
    y += h + g;
  }
}

void _moodboard(Canvas c, Size s, AppLocalizations l) {
  final r = _content(s);
  const g = 8.0;
  final cols = _isLandscape(s) ? 4 : 3;
  final colW = (r.width - g * (cols - 1)) / cols;
  const pattern = [0.34, 0.22, 0.44, 0.28, 0.4, 0.32, 0.25, 0.43, 0.3];
  var k = 0;
  for (var col = 0; col < cols; col++) {
    var y = r.top;
    final x = r.left + col * (colW + g);
    while (y < r.bottom - 10) {
      final h = math.min(r.height * pattern[k % pattern.length], r.bottom - y);
      _box(c, Rect.fromLTWH(x, y, colW, h), fill: _Ink.pastels[(k + col) % _Ink.pastels.length], radius: 8);
      y += h + g;
      k++;
    }
  }
}

void _radarWeb(Canvas c, Size s, AppLocalizations l) {
  final center = s.center(Offset.zero);
  final radius = s.shortestSide / 2 - _m - 8;
  const sides = 6;
  Offset at(int i, double r) {
    final a = -math.pi / 2 + i * 2 * math.pi / sides;
    return center + Offset(math.cos(a), math.sin(a)) * r;
  }

  for (var ring = 1; ring <= 5; ring++) {
    final path = Path();
    for (var i = 0; i <= sides; i++) {
      final p = at(i % sides, radius * ring / 5);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    c.drawPath(path, _stroke(_Ink.pastelLines[ring % _Ink.pastelLines.length], 0.9));
  }
  for (var i = 0; i < sides; i++) {
    c.drawLine(center, at(i, radius), _stroke(_Ink.line, 0.7));
  }
}

void _mandala(Canvas c, Size s, AppLocalizations l) {
  final center = s.center(Offset.zero);
  final radius = s.shortestSide / 2 - _m;
  for (var i = 1; i <= 6; i++) {
    c.drawCircle(center, radius * i / 6, _stroke(i.isEven ? _Ink.lavenderLine : _Ink.line, 0.7));
  }
  for (var i = 0; i < 16; i++) {
    final a = i * math.pi / 8;
    _dashed(c, center, center + Offset(math.cos(a), math.sin(a)) * radius, _stroke(_Ink.line, 0.6));
  }
}

void _perspective(Canvas c, Size s, AppLocalizations l) {
  final horizon = s.height * 0.42;
  final vp = Offset(s.width / 2, horizon);
  c.drawLine(Offset(0, horizon), Offset(s.width, horizon), _stroke(_Ink.blueLine, 1));
  final p = _stroke(_Ink.line, 0.6);
  const n = 10;
  for (var i = 0; i <= n; i++) {
    c.drawLine(vp, Offset(s.width * i / n, s.height), p);
    c.drawLine(vp, Offset(s.width * i / n, 0), p);
  }
  for (var i = 1; i < 6; i++) {
    final y = i / 6;
    c.drawLine(vp, Offset(0, s.height * y), p);
    c.drawLine(vp, Offset(s.width, s.height * y), p);
  }
  c.drawCircle(vp, 2.2, _fill(_Ink.margin));
}

// ---------------------------------------------------------------------------
// Study

void _cornell(Canvas c, Size s, AppLocalizations l) {
  _box(c, Rect.fromLTWH(_m, _m, s.width - _m * 2, 30), fill: _Ink.blue, radius: 8);
  _text(c, l.pgTopic, const Offset(_m + 10, _m + 6), size: 6.5, weight: FontWeight.w700);
  final top = _m + 42;
  final summaryTop = s.height - s.height * 0.2;
  final cueX = _m + (s.width - _m * 2) * 0.3;
  final strong = _stroke(_Ink.blueLine, 1);
  c.drawLine(Offset(cueX, top), Offset(cueX, summaryTop), strong);
  c.drawLine(Offset(_m, summaryTop), Offset(s.width - _m, summaryTop), strong);
  _text(c, l.pgCues, Offset(_m, top), size: 6);
  _text(c, l.pgNotes, Offset(cueX + 8, top), size: 6);
  _text(c, l.pgSummary, Offset(_m, summaryTop + 6), size: 6);
  _hLines(c, Rect.fromLTRB(cueX + 8, top + 6, s.width - _m, summaryTop - 4), 16, _stroke(_Ink.line, 0.6));
}

void _handwriting(Canvas c, Size s, AppLocalizations l) {
  final solid = _stroke(_Ink.blueLine, 0.8);
  final base = _stroke(_Ink.margin, 0.9);
  final mid = _stroke(_Ink.line, 0.7);
  for (var y = _m + 14; y + 24 < s.height - _m; y += 40) {
    c.drawLine(Offset(_m, y), Offset(s.width - _m, y), solid);
    _dashed(c, Offset(_m, y + 12), Offset(s.width - _m, y + 12), mid);
    c.drawLine(Offset(_m, y + 24), Offset(s.width - _m, y + 24), base);
  }
}

void _axes(Canvas c, Size s, AppLocalizations l) {
  final r = Offset.zero & s;
  _hLines(c, r, 15, _stroke(_Ink.line, 0.5));
  _vLines(c, r, 15, _stroke(_Ink.line, 0.5));
  final origin = Offset((s.width / 30).floor() * 15, (s.height / 30).floor() * 15);
  final axis = _stroke(const Color(0xFF8A929C), 1.1);
  c.drawLine(Offset(_m, origin.dy), Offset(s.width - _m, origin.dy), axis);
  c.drawLine(Offset(origin.dx, s.height - _m), Offset(origin.dx, _m), axis);
  final xEnd = Offset(s.width - _m, origin.dy);
  final yEnd = Offset(origin.dx, _m);
  c.drawPath(
    Path()
      ..moveTo(xEnd.dx - 5, xEnd.dy - 3)
      ..lineTo(xEnd.dx, xEnd.dy)
      ..lineTo(xEnd.dx - 5, xEnd.dy + 3),
    axis,
  );
  c.drawPath(
    Path()
      ..moveTo(yEnd.dx - 3, yEnd.dy + 5)
      ..lineTo(yEnd.dx, yEnd.dy)
      ..lineTo(yEnd.dx + 3, yEnd.dy + 5),
    axis,
  );
  _text(c, 'x', xEnd + const Offset(-8, 4), size: 7);
  _text(c, 'y', yEnd + const Offset(5, 0), size: 7);
}

void _mindMap(Canvas c, Size s, AppLocalizations l) {
  final center = s.center(Offset.zero);
  final rx = s.width / 2 - _m - 34;
  final ry = s.height / 2 - _m - 20;
  for (var i = 0; i < 6; i++) {
    final a = -math.pi / 2 + math.pi / 6 + i * math.pi / 3;
    final node = center + Offset(math.cos(a) * rx, math.sin(a) * ry);
    final ctrl = Offset.lerp(center, node, 0.5)! + Offset(0, (i.isEven ? -1 : 1) * 12);
    c.drawPath(
      Path()
        ..moveTo(center.dx, center.dy)
        ..quadraticBezierTo(ctrl.dx, ctrl.dy, node.dx, node.dy),
      _stroke(_Ink.pastelLines[i], 1.1),
    );
    final r = Rect.fromCenter(center: node, width: 58, height: 28);
    _box(c, r, fill: _Ink.pastels[i], radius: 14);
  }
  _box(c, Rect.fromCenter(center: center, width: 82, height: 40),
      fill: _Ink.yellow, border: _Ink.yellowLine, radius: 20);
}

void _staff(Canvas c, Size s, AppLocalizations l) {
  final p = _stroke(_Ink.lineStrong, 0.7);
  for (var top = _m + 14; top + 18 < s.height - _m; top += 44) {
    for (var i = 0; i < 5; i++) {
      final y = top + i * 4.5;
      c.drawLine(Offset(_m, y), Offset(s.width - _m, y), p);
    }
    c.drawLine(Offset(_m, top), Offset(_m, top + 18), p);
    c.drawLine(Offset(s.width - _m, top), Offset(s.width - _m, top + 18), p);
  }
}

void _vocabulary(Canvas c, Size s, AppLocalizations l) {
  final r = _content(s);
  _box(c, Rect.fromLTWH(r.left, r.top, r.width, 22), fill: _Ink.green, radius: 6);
  final split = r.left + r.width * 0.38;
  _text(c, l.pgWord, Offset(r.left + 8, r.top + 7), size: 6.5, weight: FontWeight.w700);
  _text(c, l.pgMeaning, Offset(split + 8, r.top + 7), size: 6.5, weight: FontWeight.w700);
  c.drawLine(Offset(split, r.top + 22), Offset(split, r.bottom), _stroke(_Ink.greenLine, 0.9));
  _hLines(c, Rect.fromLTRB(r.left, r.top + 22, r.right, r.bottom), 20, _stroke(_Ink.line, 0.7));
}

// ---------------------------------------------------------------------------
// Work

void _meeting(Canvas c, Size s, AppLocalizations l) {
  final r = _content(s);
  final landscape = _isLandscape(s);
  final fieldW = (r.width - 8) / 2;
  for (var i = 0; i < 2; i++) {
    final f = Rect.fromLTWH(r.left + i * (fieldW + 8), r.top, fieldW, 22);
    _box(c, f, border: _Ink.blueLine, radius: 11);
    _text(c, i == 0 ? l.pgDate : l.pgAttendees, Offset(f.left + 10, f.top + 7), size: 6);
  }
  final body = Rect.fromLTRB(r.left, r.top + 32, r.right, r.bottom);
  final sections = landscape
      ? _cells(body, 2, 1, gap: 12)
      : [
          Rect.fromLTRB(body.left, body.top, body.right, body.top + body.height * 0.55),
          Rect.fromLTRB(body.left, body.top + body.height * 0.55 + 10, body.right, body.bottom)
        ];
  final titles = [l.pgAgenda, l.pgActionItems];
  for (var i = 0; i < 2; i++) {
    final sec = sections[i];
    _box(c, Rect.fromLTWH(sec.left, sec.top, sec.width, 18), fill: i == 0 ? _Ink.blue : _Ink.peach, radius: 6);
    _text(c, titles[i], Offset(sec.left + 8, sec.top + 5), size: 6.5, weight: FontWeight.w700);
    for (var y = sec.top + 36; y <= sec.bottom; y += 18) {
      if (i == 1) _checkbox(c, Offset(sec.left, y - 9), 8, _Ink.peachLine);
      c.drawLine(Offset(sec.left + (i == 1 ? 14 : 0), y), Offset(sec.right, y), _stroke(_Ink.line, 0.7));
    }
  }
}

void _kanban(Canvas c, Size s, AppLocalizations l) {
  final titles = [l.pgTodo, l.pgDoing, l.pgDone];
  const fills = [_Ink.blue, _Ink.yellow, _Ink.green];
  const lines = [_Ink.blueLine, _Ink.yellowLine, _Ink.greenLine];
  final cols = _cells(_content(s), 3, 1, gap: 10);
  for (var i = 0; i < 3; i++) {
    final col = cols[i];
    _box(c, col, fill: const Color(0xFFF7F8FA), radius: 10);
    _box(c, Rect.fromLTWH(col.left + 6, col.top + 6, col.width - 12, 18), fill: fills[i], radius: 9);
    _text(c, titles[i], Offset(col.center.dx, col.top + 15), size: 6.5, weight: FontWeight.w700, center: true);
    final cardH = _isLandscape(s) ? 40.0 : 46.0;
    for (var y = col.top + 32; y + cardH < col.bottom - 4; y += cardH + 8) {
      _box(c, Rect.fromLTWH(col.left + 6, y, col.width - 12, cardH), fill: _Ink.paper, border: lines[i], radius: 6);
    }
  }
}

void _matrix(Canvas c, Size s, AppLocalizations l) {
  final labels = [l.pgDoNow, l.pgPlan, l.pgDelegate, l.pgDrop];
  final r = _content(s, top: _m + 14);
  final grid = Rect.fromLTRB(r.left + 14, r.top, r.right, r.bottom);
  _text(c, l.pgUrgent, Offset(grid.left + grid.width / 4, _m + 6), size: 6, center: true);
  _text(c, l.pgNotUrgent, Offset(grid.left + grid.width * 3 / 4, _m + 6), size: 6, center: true);
  for (final (i, label) in [(0, l.pgImportant), (1, l.pgNotImportant)]) {
    c.save();
    c.translate(_m + 4, grid.top + grid.height * (i == 0 ? 0.25 : 0.75));
    c.rotate(-math.pi / 2);
    _text(c, label, Offset.zero, size: 6, center: true);
    c.restore();
  }
  const fills = [_Ink.pink, _Ink.blue, _Ink.yellow, _Ink.green];
  final cells = _cells(grid, 2, 2, gap: 6);
  for (var i = 0; i < 4; i++) {
    _box(c, cells[i], fill: fills[i], radius: 10);
    _text(c, labels[i], cells[i].topLeft + const Offset(10, 8), size: 7, weight: FontWeight.w700);
  }
}

void _swot(Canvas c, Size s, AppLocalizations l) {
  final words = [l.pgStrengths, l.pgWeaknesses, l.pgOpportunities, l.pgThreats];
  // Initials follow the language (SWOT, FODA, DAFO…).
  final letters = [for (final w in words) w.characters.first.toUpperCase()];
  const fills = [_Ink.green, _Ink.pink, _Ink.blue, _Ink.yellow];
  const lines = [_Ink.greenLine, _Ink.pinkLine, _Ink.blueLine, _Ink.yellowLine];
  final cells = _cells(_content(s), 2, 2, gap: 8);
  for (var i = 0; i < 4; i++) {
    final r = cells[i];
    _box(c, r, border: lines[i], radius: 10);
    _box(c, Rect.fromLTWH(r.left, r.top, r.width, 22), fill: fills[i], radius: 10);
    c.drawRect(Rect.fromLTWH(r.left + 0.5, r.top + 11, r.width - 1, 11), _fill(fills[i]));
    _text(c, letters[i], Offset(r.left + 8, r.top + 4),
        size: 10, weight: FontWeight.w700, color: const Color(0xFF6B737D));
    _text(c, words[i], Offset(r.left + 22, r.top + 7.5), size: 6.5);
  }
}

void _timeline(Canvas c, Size s, AppLocalizations l) {
  final r = _content(s);
  const labelW = 56.0;
  final weeks = _isLandscape(s) ? 8 : 5;
  final colW = (r.width - labelW) / weeks;
  for (var w = 0; w < weeks; w++) {
    final x = r.left + labelW + w * colW;
    _box(c, Rect.fromLTWH(x + 1, r.top, colW - 2, 16), fill: _Ink.lavender, radius: 5);
    _text(c, l.pgWeek('${w + 1}'), Offset(x + colW / 2, r.top + 8), size: 6, center: true);
    c.drawLine(Offset(x, r.top + 20), Offset(x, r.bottom), _stroke(_Ink.line, 0.5));
  }
  const rowH = 22.0;
  var row = 0;
  for (var y = r.top + 22; y + rowH <= r.bottom; y += rowH, row++) {
    c.drawLine(Offset(r.left, y + rowH), Offset(r.right, y + rowH), _stroke(_Ink.line, 0.6));
    if (row < 5) {
      final start = row % weeks;
      final span = math.min(2 + row % 2, weeks - start);
      _box(
        c,
        Rect.fromLTWH(r.left + labelW + start * colW + 3, y + 6, span * colW - 6, rowH - 12),
        fill: _Ink.pastels[row],
        radius: 5,
      );
    }
  }
}

void _wireframe(Canvas c, Size s, AppLocalizations l) {
  final count = _isLandscape(s) ? 3 : 2;
  final r = _content(s);
  const gap = 14.0;
  final w = math.min((r.width - gap * (count - 1)) / count, r.height * 0.5);
  final h = math.min(w * 2.05, r.height);
  final total = w * count + gap * (count - 1);
  final top = r.center.dy - h / 2;
  for (var i = 0; i < count; i++) {
    final left = r.center.dx - total / 2 + i * (w + gap);
    final phone = Rect.fromLTWH(left, top, w, h);
    _box(c, phone, border: _Ink.lineStrong, radius: 14, width: 1.2);
    _box(c, Rect.fromCenter(center: Offset(phone.center.dx, top + 8), width: w * 0.3, height: 4),
        fill: _Ink.line, radius: 2);
    final inner = phone.deflate(8);
    _box(c, Rect.fromLTWH(inner.left, inner.top + 10, inner.width, 14), fill: _Ink.blue, radius: 4);
    _box(c, Rect.fromLTWH(inner.left, inner.top + 30, inner.width, inner.height * 0.32),
        fill: const Color(0xFFF1F3F6), radius: 6);
    for (var k = 0; k < 3; k++) {
      final y = inner.top + 40 + inner.height * 0.32 + k * 14;
      _box(c, Rect.fromLTWH(inner.left, y, inner.width * (k == 1 ? 0.7 : 0.9), 6), fill: _Ink.line, radius: 3);
    }
    _box(c, Rect.fromLTWH(inner.left, inner.bottom - 18, inner.width, 16), fill: _Ink.lavender, radius: 8);
  }
}
