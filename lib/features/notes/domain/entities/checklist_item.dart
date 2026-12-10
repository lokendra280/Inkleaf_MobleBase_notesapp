import 'package:equatable/equatable.dart';

class ChecklistItem extends Equatable {
  const ChecklistItem({required this.id, this.text = '', this.done = false});

  final String id;
  final String text;
  final bool done;

  ChecklistItem copyWith({String? text, bool? done}) =>
      ChecklistItem(id: id, text: text ?? this.text, done: done ?? this.done);

  @override
  List<Object?> get props => [id, text, done];
}
