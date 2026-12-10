import 'package:equatable/equatable.dart';

class Folder extends Equatable {
  const Folder({
    required this.id,
    required this.name,
    this.parentId,
    this.colorIndex = 0,
    this.isLocked = false,
    required this.createdAt,
  });

  final String id;
  final String name;

  /// Parent folder for nested (multi-level) folders; null = top level.
  final String? parentId;
  final int colorIndex;
  final bool isLocked;
  final DateTime createdAt;

  Folder copyWith({String? name, String? Function()? parentId, int? colorIndex, bool? isLocked}) =>
      Folder(
        id: id,
        name: name ?? this.name,
        parentId: parentId != null ? parentId() : this.parentId,
        colorIndex: colorIndex ?? this.colorIndex,
        isLocked: isLocked ?? this.isLocked,
        createdAt: createdAt,
      );

  @override
  List<Object?> get props => [id, name, parentId, colorIndex, isLocked, createdAt];
}
