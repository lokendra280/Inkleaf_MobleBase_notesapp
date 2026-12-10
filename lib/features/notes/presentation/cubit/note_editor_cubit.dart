import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/note.dart';
import '../../domain/usecases/note_usecases.dart';

class NoteEditorState extends Equatable {
  const NoteEditorState({required this.note, required this.isNew, this.error});

  final Note note;
  final bool isNew;
  final String? error;

  NoteEditorState copyWith({Note? note, bool? isNew, String? error}) =>
      NoteEditorState(note: note ?? this.note, isNew: isNew ?? this.isNew, error: error);

  @override
  List<Object?> get props => [note, isNew, error];
}

/// Holds the draft of one note while it is being edited.
/// The rich-text body lives in the page's QuillController and is
/// handed over on [save], so typing never rebuilds the whole screen.
class NoteEditorCubit extends Cubit<NoteEditorState> {
  NoteEditorCubit({
    required Note initial,
    required bool isNew,
    required SaveNote saveNote,
    required MoveNoteToTrash moveToTrash,
  })  : _saved = initial,
        _saveNote = saveNote,
        _moveToTrash = moveToTrash,
        super(NoteEditorState(note: initial, isNew: isNew));

  final SaveNote _saveNote;
  final MoveNoteToTrash _moveToTrash;
  Note _saved;

  /// Apply any change to the draft: `edit((n) => n.copyWith(isPinned: true))`.
  void edit(Note Function(Note note) change) => emit(state.copyWith(note: change(state.note)));

  Future<bool> save({required String title, String? content, String? plainText}) async {
    var draft = state.note.copyWith(title: title.trim(), content: content, plainText: plainText);
    if (draft.type == NoteType.checklist) {
      draft = draft.copyWith(plainText: draft.previewText);
    }
    if (draft == _saved) return true; // nothing changed
    if (state.isNew && draft.isBlank) return true; // don't keep empty new notes

    final result = await _saveNote(draft);
    return result.fold(
      (f) {
        emit(state.copyWith(error: f.message));
        return false;
      },
      (saved) {
        _saved = saved;
        emit(state.copyWith(note: saved, isNew: false));
        return true;
      },
    );
  }

  Future<void> moveToTrash() async {
    if (state.isNew) return;
    await _moveToTrash(state.note.id);
  }
}
