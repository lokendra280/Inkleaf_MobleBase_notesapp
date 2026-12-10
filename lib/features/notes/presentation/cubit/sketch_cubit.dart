import 'dart:typed_data';
import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/file_storage.dart';
import '../../../../core/theme/app_palette.dart';

class SketchStroke extends Equatable {
  const SketchStroke({required this.color, required this.width, required this.points, this.isEraser = false});

  final Color color;
  final double width;
  final List<Offset> points;
  final bool isEraser;

  SketchStroke extend(Offset p) =>
      SketchStroke(color: color, width: width, points: [...points, p], isEraser: isEraser);

  @override
  List<Object?> get props => [color, width, points, isEraser];
}

enum SketchStatus { drawing, saving }

class SketchState extends Equatable {
  const SketchState({
    this.strokes = const [],
    this.redo = const [],
    this.color = const Color(0xFF1B1B1F),
    this.width = 4,
    this.eraser = false,
    this.status = SketchStatus.drawing,
  });

  final List<SketchStroke> strokes;
  final List<SketchStroke> redo;
  final Color color;
  final double width;
  final bool eraser;
  final SketchStatus status;

  bool get canUndo => strokes.isNotEmpty;
  bool get canRedo => redo.isNotEmpty;
  bool get isEmpty => strokes.isEmpty;

  SketchState copyWith({
    List<SketchStroke>? strokes,
    List<SketchStroke>? redo,
    Color? color,
    double? width,
    bool? eraser,
    SketchStatus? status,
  }) =>
      SketchState(
        strokes: strokes ?? this.strokes,
        redo: redo ?? this.redo,
        color: color ?? this.color,
        width: width ?? this.width,
        eraser: eraser ?? this.eraser,
        status: status ?? this.status,
      );

  @override
  List<Object?> get props => [strokes, redo, color, width, eraser, status];
}

/// Owns the sketch: strokes, undo/redo history and the active tool.
class SketchCubit extends Cubit<SketchState> {
  SketchCubit(this._storage) : super(SketchState(color: AppPalette.inks.first));

  final FileStorage _storage;

  static const _eraserScale = 4.0;

  void startStroke(Offset p) {
    final stroke = SketchStroke(
      color: state.color,
      width: state.eraser ? state.width * _eraserScale : state.width,
      points: [p],
      isEraser: state.eraser,
    );
    emit(state.copyWith(strokes: [...state.strokes, stroke], redo: const []));
  }

  void extendStroke(Offset p) {
    if (state.strokes.isEmpty) return;
    final strokes = [...state.strokes];
    strokes[strokes.length - 1] = strokes.last.extend(p);
    emit(state.copyWith(strokes: strokes));
  }

  void undo() {
    if (!state.canUndo) return;
    emit(state.copyWith(
      strokes: state.strokes.sublist(0, state.strokes.length - 1),
      redo: [...state.redo, state.strokes.last],
    ));
  }

  void redo() {
    if (!state.canRedo) return;
    emit(state.copyWith(
      strokes: [...state.strokes, state.redo.last],
      redo: state.redo.sublist(0, state.redo.length - 1),
    ));
  }

  /// Clearing is undoable: the cleared strokes go onto the redo stack in order.
  void clear() {
    if (state.isEmpty) return;
    emit(state.copyWith(strokes: const [], redo: [...state.redo, ...state.strokes.reversed]));
  }

  void selectColor(Color color) => emit(state.copyWith(color: color, eraser: false));
  void toggleEraser() => emit(state.copyWith(eraser: !state.eraser));
  void setWidth(double width) => emit(state.copyWith(width: width.clamp(1, 16)));

  /// Persists the rendered PNG and returns its path.
  Future<String> save(Future<Uint8List> Function() render) async {
    emit(state.copyWith(status: SketchStatus.saving));
    try {
      return await _storage.saveBytes(await render());
    } finally {
      if (!isClosed) emit(state.copyWith(status: SketchStatus.drawing));
    }
  }
}
