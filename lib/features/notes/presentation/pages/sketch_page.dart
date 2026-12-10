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
import '../sketch/sketch_backgrounds.dart';
import '../widgets/background_picker_sheet.dart';
import '../../../../l10n/l10n.dart';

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

  @override
  void initState() {
    super.initState();
    // A new sketch starts by choosing its page, like opening a fresh notebook.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _pickBackground(starting: true);
    });
  }

  Future<void> _pickBackground({bool starting = false}) async {
    final cubit = context.read<SketchCubit>();
    final state = cubit.state;
    final choice = await showBackgroundPicker(
      context,
      currentId: state.backgroundId,
      landscape: state.landscape,
      orientationLocked: !state.canChangeOrientation,
      confirmLabel: starting ? context.l10n.startDrawing : context.l10n.useThisPage,
    );
    if (choice != null && !cubit.isClosed) cubit.setBackground(choice.id, landscape: choice.landscape);
  }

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
          title: Text(context.l10n.sketch, style: AppTheme.serif(size: 20, color: ink.ink)),
          actions: [
            BarIconButton(
                icon: const Icon(Icons.undo_rounded), tooltip: context.l10n.undo, onPressed: state.canUndo ? cubit.undo : null),
            BarIconButton(
                icon: const Icon(Icons.redo_rounded), tooltip: context.l10n.redo, onPressed: state.canRedo ? cubit.redo : null),
            BarIconButton(
              icon: const Icon(Icons.layers_clear_outlined),
              tooltip: context.l10n.clear,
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
                    : Text(context.l10n.done),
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
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: state.landscape ? 4 / 3 : 3 / 4,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: RepaintBoundary(
                            key: _boundary,
                            child: GestureDetector(
                              onPanStart: (d) => cubit.startStroke(d.localPosition),
                              onPanUpdate: (d) => cubit.extendStroke(d.localPosition),
                              child: CustomPaint(
                                painter: SketchBackgroundPainter(state.background, landscape: state.landscape, labels: context.l10n),
                                foregroundPainter: _SketchPainter(state.strokes),
                                child: const SizedBox.expand(),
                              ),
                            ),
                          ),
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
                    RoundIconButton(
                      tooltip: context.l10n.pageBackground,
                      onPressed: _pickBackground,
                      icon: const AppIcon(AppIcons.pageBackground),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Center(child: Container(width: 1, height: 24, color: ink.line)),
                    ),
                    RoundIconButton(
                      tooltip: context.l10n.eraser,
                      selected: state.eraser,
                      onPressed: cubit.toggleEraser,
                      icon: const Icon(Icons.cleaning_services_outlined),
                    ),
                    for (final c in AppPalette.inks) ...[
                      const SizedBox(width: 8),
                      RoundIconButton(
                        tooltip: context.l10n.inkColour,
                        selected: !state.eraser && state.color == c,
                        onPressed: () => cubit.selectColor(c),
                        icon: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                        ),
                      ),
                    ],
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
                        label: context.l10n.strokeWidth('${state.width.round()}'),
                        onChanged: cubit.setWidth,
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      child: Text(
                        context.l10n.strokeWidth('${state.width.round()}'),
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

class _SketchPainter extends CustomPainter {
  _SketchPainter(this.strokes);
  final List<SketchStroke> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    // Ink lives on its own layer so the eraser clears strokes and reveals the
    // page template underneath instead of painting over it.
    canvas.saveLayer(Offset.zero & size, Paint());
    for (final s in strokes) {
      final paint = Paint()
        ..color = s.color
        ..blendMode = s.isEraser ? BlendMode.clear : BlendMode.srcOver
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
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SketchPainter oldDelegate) => !identical(oldDelegate.strokes, strokes);
}
