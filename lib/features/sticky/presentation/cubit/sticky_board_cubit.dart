import 'dart:ui' show Offset;

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/sticky_placement.dart';
import '../../domain/repositories/sticky_board_repository.dart';

class StickyBoardState extends Equatable {
  const StickyBoardState({this.placements = const [], this.draggingId});

  /// Back to front: the last placement is drawn on top.
  final List<StickyPlacement> placements;

  /// The sticky under the user's finger, drawn lifted.
  final String? draggingId;

  bool contains(String noteId) => placements.any((p) => p.noteId == noteId);

  StickyBoardState copyWith({List<StickyPlacement>? placements, String? Function()? draggingId}) => StickyBoardState(
        placements: placements ?? this.placements,
        draggingId: draggingId != null ? draggingId() : this.draggingId,
      );

  @override
  List<Object?> get props => [placements, draggingId];
}

/// Owns the sticky board: which notes are stuck to it, where, and in what
/// stacking order. Positions are saved when a drag ends, not on every frame.
class StickyBoardCubit extends Cubit<StickyBoardState> {
  StickyBoardCubit(this._repo) : super(StickyBoardState(placements: _repo.load()));

  final StickyBoardRepository _repo;

  /// Starting spots for new stickies, tried in order: a loose two-column
  /// layout down the board.
  static const _slots = [
    Offset(0.04, 0.03),
    Offset(0.96, 0.08),
    Offset(0.06, 0.36),
    Offset(0.94, 0.41),
    Offset(0.05, 0.69),
    Offset(0.95, 0.74),
    Offset(0.5, 0.2),
    Offset(0.5, 0.55),
  ];

  void stick(String noteId) {
    if (state.contains(noteId)) return;
    final spot = _freeSpot();
    _update([...state.placements, StickyPlacement(noteId: noteId, x: spot.dx, y: spot.dy)]);
  }

  void unstick(String noteId) {
    if (!state.contains(noteId)) return;
    _update([
      for (final p in state.placements)
        if (p.noteId != noteId) p
    ]);
  }

  void toggle(String noteId) => state.contains(noteId) ? unstick(noteId) : stick(noteId);

  /// Lifts a sticky and brings it to the front.
  void startDrag(String noteId) {
    final index = state.placements.indexWhere((p) => p.noteId == noteId);
    if (index < 0) return;
    final placements = [...state.placements];
    placements.add(placements.removeAt(index));
    emit(state.copyWith(placements: placements, draggingId: () => noteId));
  }

  /// Moves the lifted sticky by [delta], given as a fraction of the board's
  /// free room on each axis.
  void drag(Offset delta) {
    final id = state.draggingId;
    if (id == null) return;
    emit(state.copyWith(placements: [
      for (final p in state.placements) p.noteId == id ? p.moveTo(p.x + delta.dx, p.y + delta.dy) : p,
    ]));
  }

  void endDrag() {
    if (state.draggingId == null) return;
    emit(state.copyWith(draggingId: () => null));
    _repo.save(state.placements);
  }

  /// Forgets placements for notes that no longer exist anywhere, e.g. a new
  /// sticky that was left blank, or a note deleted forever. Trashed notes keep
  /// their spot so restoring one puts it back on the board.
  void forgetMissing(Set<String> existingNoteIds) {
    final kept = [
      for (final p in state.placements)
        if (existingNoteIds.contains(p.noteId)) p
    ];
    if (kept.length != state.placements.length) _update(kept);
  }

  void _update(List<StickyPlacement> placements) {
    emit(state.copyWith(placements: placements));
    _repo.save(placements);
  }

  Offset _freeSpot() {
    bool isFree(Offset o) => state.placements.every((p) => (Offset(p.x, p.y) - o).distance > 0.25);
    for (final slot in _slots) {
      if (isFree(slot)) return slot;
    }
    // Board is busy: cascade from the middle so new stickies stay visible.
    final step = (state.placements.length % 8) * 0.05;
    return Offset(0.3 + step, 0.25 + step);
  }
}
