import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The Inkleaf mark: a cream leaf on a lagoon tile, with an ember dot.
///
/// Drawn from the brand SVG (100×100 viewBox) so it stays sharp at any size.
/// [reveal] grows the leaf and draws its veins, for the splash animation;
/// leave it at 1 for a static logo.
class InkleafLogo extends StatelessWidget {
  const InkleafLogo({super.key, this.size = 48, this.reveal = 1});

  final double size;
  final double reveal;

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Inkleaf',
        image: true,
        child: CustomPaint(size: Size.square(size), painter: _LogoPainter(reveal.clamp(0.0, 1.0))),
      );
}

class _LogoPainter extends CustomPainter {
  _LogoPainter(this.reveal);

  final double reveal;

  // Brand gradient tile, white leaf, cyan "done" dot.
  static const tile = Color(0xFF4A4CF2);
  static const leaf = Color(0xFFFFFFFF);
  static const ember = Color(0xFF8CF5FF);
  static const _tileShader = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2E6BFF), Color(0xFF4A4CF2), Color(0xFF7A3BE6)],
    stops: [0, 0.52, 1],
  );

  static final _leafPath = Path()
    ..moveTo(50, 12)
    ..cubicTo(71, 21, 81, 42, 73, 62)
    ..cubicTo(67, 76, 57, 84, 50, 94)
    ..cubicTo(43, 84, 33, 76, 27, 62)
    ..cubicTo(19, 42, 29, 21, 50, 12)
    ..close();

  static final _stem = Path()
    ..moveTo(50, 92)
    ..lineTo(50, 55);

  static final _veins = Path()
    ..moveTo(50, 72)
    ..cubicTo(56, 66, 62, 61, 67, 52)
    ..moveTo(50, 72)
    ..cubicTo(44, 66, 38, 61, 33, 52);

  /// The first [t] of every contour in [path].
  static Path _partial(Path path, double t) {
    final out = Path();
    for (final m in path.computeMetrics()) {
      out.addPath(m.extractPath(0, m.length * t), Offset.zero);
    }
    return out;
  }

  static double _interval(double t, double begin, double end) => ((t - begin) / (end - begin)).clamp(0.0, 1.0);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100, size.height / 100);
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(0, 0, 100, 100), const Radius.circular(23)),
      Paint()..shader = _tileShader.createShader(const Rect.fromLTWH(0, 0, 100, 100)),
    );

    final grow = Curves.easeOutBack.transform(_interval(reveal, 0, 0.55));
    final draw = Curves.easeInOut.transform(_interval(reveal, 0.4, 0.9));
    final dot = Curves.elasticOut.transform(_interval(reveal, 0.7, 1));

    canvas.save();
    canvas.translate(50, 50);
    canvas.rotate(28 * math.pi / 180);
    canvas.scale(0.86 * grow);
    canvas.translate(-50, -53);
    canvas.drawPath(_leafPath, Paint()..color = leaf);
    if (draw > 0) {
      final line = Paint()
        ..color = tile
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      canvas.drawPath(_partial(_stem, draw), line..strokeWidth = 3.2);
      canvas.drawCircle(const Offset(50, 48.5), 4.4 * draw, Paint()..color = tile);
      canvas.drawPath(_partial(_veins, draw), line..strokeWidth = 2.6);
    }
    canvas.restore();

    if (dot > 0) canvas.drawCircle(const Offset(25, 88), 4.6 * dot, Paint()..color = ember);
  }

  @override
  bool shouldRepaint(_LogoPainter old) => old.reveal != reveal;
}
