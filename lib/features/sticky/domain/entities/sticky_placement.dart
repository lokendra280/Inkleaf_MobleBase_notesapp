import 'package:equatable/equatable.dart';

/// Where a note sits on the sticky board.
///
/// [x] and [y] are fractions (0–1) of the room the board has for the sticky's
/// top-left corner, so the layout survives different screen sizes and
/// orientations and a sticky can never end up off the board.
class StickyPlacement extends Equatable {
  const StickyPlacement({required this.noteId, required this.x, required this.y});

  final String noteId;
  final double x;
  final double y;

  StickyPlacement moveTo(double x, double y) =>
      StickyPlacement(noteId: noteId, x: x.clamp(0.0, 1.0), y: y.clamp(0.0, 1.0));

  Map<String, Object> toJson() => {'id': noteId, 'x': x, 'y': y};

  static StickyPlacement? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = json['id'];
    final x = json['x'];
    final y = json['y'];
    if (id is! String || x is! num || y is! num) return null;
    return StickyPlacement(noteId: id, x: x.toDouble().clamp(0.0, 1.0), y: y.toDouble().clamp(0.0, 1.0));
  }

  @override
  List<Object?> get props => [noteId, x, y];
}
