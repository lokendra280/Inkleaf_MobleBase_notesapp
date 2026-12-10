import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../entities/folder.dart';
import '../repositories/folder_repository.dart';

class GetFolders {
  const GetFolders(this._repo);
  final FolderRepository _repo;

  Future<Result<List<Folder>>> call() => guard(_repo.getFolders);
}

class SaveFolder {
  const SaveFolder(this._repo);
  final FolderRepository _repo;

  Future<Result<void>> call(Folder folder) {
    if (folder.name.trim().isEmpty) {
      return Future.value(const Err(Failure('Folder name cannot be empty')));
    }
    return guard(() => _repo.saveFolder(folder.copyWith(name: folder.name.trim())));
  }
}

class DeleteFolder {
  const DeleteFolder(this._repo);
  final FolderRepository _repo;

  Future<Result<void>> call(String id) => guard(() => _repo.deleteFolder(id));
}
