import '../entities/sticky_placement.dart';

/// Persists which notes are on the sticky board and where.
abstract interface class StickyBoardRepository {
  /// Placements from back to front (the last one is drawn on top).
  List<StickyPlacement> load();

  Future<void> save(List<StickyPlacement> placements);
}
