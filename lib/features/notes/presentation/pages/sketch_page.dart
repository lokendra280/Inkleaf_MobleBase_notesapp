import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../cubit/sketch_cubit.dart';

/// Finger-drawing board. Pops with the saved PNG path, or null.
class SketchPage extends StatelessWidget {
  const SketchPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => SketchCubit(sl()),
        child: const _SketchView(),
      );
}

class _SketchView extends StatefulWidget {
  const _SketchView();

  @override
  State<_SketchView> createState() => _SketchViewState();
}

class _SketchViewState extends State<_SketchView> {
  final _boundary = GlobalKey();

  Future<Uint8List> _render() async {
    final boundary = _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2.5);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  }

  Future<void> _done() async {
    final cubit = context.read<SketchCubit>();
    if (cubit.state.isEmpty) {
      Navigator.pop(context);
      return;
    }
    final path = await cubit.save(_render);
    if (mounted) Navigator.pop(context, path);
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final cubit = context.read<SketchCubit>();

    return BlocBuilder<SketchCubit, SketchState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          leading: const InkBackButton(),
          title: Text('Sketch', style: AppTheme.serif(size: 20, color: ink.ink)),
          actions: [
            BarIconButton(icon: Icons.undo_rounded, tooltip: 'Undo', onPressed: state.canUndo ? cubit.undo : null),
            BarIconButton(icon: Icons.redo_rounded, tooltip: 'Redo', onPressed: state.canRedo ? cubit.redo : null),
            BarIconButton(
              icon: Icons.layers_clear_outlined,
              tooltip: 'Clear',
              onPressed: state.isEmpty ? null : cubit.clear,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 6, right: 12),
              child: FilledButton(
                onPressed: state.status == SketchStatus.saving ? null : _done,
                child: state.status == SketchStatus.saving
                    ? SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: ink.onAccent),
                      )
                    : const Text('Done'),
              ),
            ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: RepaintBoundary(
                      key: _boundary,
                      child: GestureDetector(
                        onPanStart: (d) => cubit.startStroke(d.localPosition),
                        onPanUpdate: (d) => cubit.extendStroke(d.localPosition),
                        child: CustomPaint(
                          painter: _SketchPainter(state.strokes),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 56,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  children: [
                    _ToolButton(
                      label: 'Eraser',
                      selected: state.eraser,
                      onTap: cubit.toggleEraser,
                      child: Icon(Icons.cleaning_services_outlined, size: 20, color: ink.ink),
                    ),
                    for (final c in AppPalette.inks)
                      _ToolButton(
                        label: 'Ink colour',
                        selected: !state.eraser && state.color == c,
                        onTap: () => cubit.selectColor(c),
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
                child: Row(
                  children: [
                    Icon(Icons.edit_outlined, size: 20, color: ink.inkMuted),
                    Expanded(
                      child: Slider(
                        value: state.width,
                        min: 1,
                        max: 16,
                        label: '${state.width.round()} px',
                        onChanged: cubit.setWidth,
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      child: Text(
                        '${state.width.round()} px',
                        textAlign: TextAlign.end,
                        style: TextStyle(fontSize: 12, color: ink.inkMuted),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToolButton extends StatelessWidget {
  const _ToolButton({required this.label, required this.selected, required this.onTap, required this.child});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? ink.accentSoft : ink.muted,
              border: Border.all(color: selected ? ink.accent : Colors.transparent, width: 2),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _SketchPainter extends CustomPainter {
  _SketchPainter(this.strokes);
  final List<SketchStroke> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);
    for (final s in strokes) {
      final paint = Paint()
        ..color = s.isEraser ? Colors.white : s.color
        ..strokeWidth = s.width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      if (s.points.length == 1) {
        canvas.drawCircle(s.points.first, s.width / 2, paint..style = PaintingStyle.fill);
        continue;
      }
      final path = Path()..moveTo(s.points.first.dx, s.points.first.dy);
      for (var i = 1; i < s.points.length; i++) {
        final p0 = s.points[i - 1];
        final p1 = s.points[i];
        path.quadraticBezierTo(p0.dx, p0.dy, (p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SketchPainter oldDelegate) => !identical(oldDelegate.strokes, strokes);
}
