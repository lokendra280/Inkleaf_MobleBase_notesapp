import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/view_status.dart';
import '../../domain/entities/note.dart';
import '../../domain/usecases/note_usecases.dart';

class NotesState extends Equatable {
  const NotesState({
    this.status = ViewStatus.initial,
    this.notes = const [],
    this.trashed = const [],
    this.folderFilter,
    this.error,
  });

  final ViewStatus status;
  final List<Note> notes;
  final List<Note> trashed;

  /// Folder chip selected on the home screen; null = all notes.
  final String? folderFilter;
  final String? error;

  NotesState copyWith({
    ViewStatus? status,
    List<Note>? notes,
    List<Note>? trashed,
    String? Function()? folderFilter,
    String? Function()? error,
  }) =>
      NotesState(
        status: status ?? this.status,
        notes: notes ?? this.notes,
        trashed: trashed ?? this.trashed,
        folderFilter: folderFilter != null ? folderFilter() : this.folderFilter,
        error: error != null ? error() : this.error,
      );

  @override
  List<Object?> get props => [status, notes, trashed, folderFilter, error];
}

/// Library-wide note state shared by the home, calendar, folders and trash screens.
class NotesCubit extends Cubit<NotesState> {
  NotesCubit({
    required GetNotes getNotes,
    required GetTrashedNotes getTrashed,
    required SaveNote saveNote,
    required MoveNoteToTrash moveToTrash,
    required RestoreNote restoreNote,
    required DeleteNoteForever deleteForever,
    required EmptyTrash emptyTrash,
  })  : _getNotes = getNotes,
        _getTrashed = getTrashed,
        _saveNote = saveNote,
        _moveToTrash = moveToTrash,
        _restore = restoreNote,
        _deleteForever = deleteForever,
        _emptyTrash = emptyTrash,
        super(const NotesState());

  final GetNotes _getNotes;
  final GetTrashedNotes _getTrashed;
  final SaveNote _saveNote;
  final MoveNoteToTrash _moveToTrash;
  final RestoreNote _restore;
  final DeleteNoteForever _deleteForever;
  final EmptyTrash _emptyTrash;

  Future<void> load() async {
    if (state.notes.isEmpty) emit(state.copyWith(status: ViewStatus.loading));
    final active = await _getNotes();
    final trashed = await _getTrashed();
    active.fold(
      (f) => emit(state.copyWith(status: ViewStatus.failure, error: () => f.message)),
      (notes) => emit(state.copyWith(
        status: ViewStatus.ready,
        notes: notes,
        trashed: trashed.valueOrNull ?? state.trashed,
        error: () => null,
      )),
    );
  }

  void filterByFolder(String? folderId) =>
      emit(state.copyWith(folderFilter: () => folderId));

  Future<void> update(Note note) async {
    await _saveNote(note);
    await load();
  }

  Future<void> trash(Note note) async {
    await _moveToTrash(note.id);
    await load();
  }

  Future<void> restore(Note note) async {
    await _restore(note.id);
    await load();
  }

  Future<void> deleteForever(Note note) async {
    await _deleteForever(note.id);
    await load();
  }

  Future<void> emptyTrash() async {
    await _emptyTrash();
    await load();
  }
}
