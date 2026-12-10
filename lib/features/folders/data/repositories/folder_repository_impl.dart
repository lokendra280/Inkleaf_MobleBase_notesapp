import '../../domain/entities/folder.dart';
import '../../domain/repositories/folder_repository.dart';
import '../datasources/folder_local_data_source.dart';

class FolderRepositoryImpl implements FolderRepository {
  FolderRepositoryImpl(this._local);

  final FolderLocalDataSource _local;

  @override
  Future<List<Folder>> getFolders() => _local.getAll();

  @override
  Future<void> saveFolder(Folder folder) => _local.upsert(folder);

  @override
  Future<void> deleteFolder(String id) => _local.delete(id);
}
