import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/id.dart';
import '../../../../core/utils/view_status.dart';
import '../../domain/entities/folder.dart';
import '../../domain/usecases/folder_usecases.dart';

class FoldersState extends Equatable {
  const FoldersState({this.status = ViewStatus.initial, this.folders = const [], this.error});

  final ViewStatus status;
  final List<Folder> folders;
  final String? error;

  @override
  List<Object?> get props => [status, folders, error];
}

class FoldersCubit extends Cubit<FoldersState> {
  FoldersCubit({
    required GetFolders getFolders,
    required SaveFolder saveFolder,
    required DeleteFolder deleteFolder,
  })  : _get = getFolders,
        _save = saveFolder,
        _delete = deleteFolder,
        super(const FoldersState());

  final GetFolders _get;
  final SaveFolder _save;
  final DeleteFolder _delete;

  Future<void> load() async {
    final result = await _get();
    result.fold(
      (f) => emit(FoldersState(status: ViewStatus.failure, folders: state.folders, error: f.message)),
      (folders) => emit(FoldersState(status: ViewStatus.ready, folders: folders)),
    );
  }

  Future<void> create({required String name, int colorIndex = 0, String? parentId}) async {
    await _save(Folder(
      id: newId(),
      name: name,
      parentId: parentId,
      colorIndex: colorIndex,
      createdAt: DateTime.now(),
    ));
    await load();
  }

  Future<void> save(Folder folder) async {
    await _save(folder);
    await load();
  }

  Future<void> delete(Folder folder) async {
    await _delete(folder.id);
    await load();
  }
}
