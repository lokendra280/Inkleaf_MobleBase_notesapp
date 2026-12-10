import 'package:equatable/equatable.dart';

enum AttachmentKind { image, drawing, audio, file }

class Attachment extends Equatable {
  const Attachment({
    required this.id,
    required this.path,
    required this.kind,
    this.name = '',
  });

  final String id;
  final String path;
  final AttachmentKind kind;
  final String name;

  bool get isVisual => kind == AttachmentKind.image || kind == AttachmentKind.drawing;

  @override
  List<Object?> get props => [id, path, kind, name];
}
