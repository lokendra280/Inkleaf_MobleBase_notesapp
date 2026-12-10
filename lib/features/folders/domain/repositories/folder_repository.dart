import '../entities/folder.dart';

abstract interface class FolderRepository {
  Future<List<Folder>> getFolders();
  Future<void> saveFolder(Folder folder);

  /// Deletes a folder. Its notes and sub-folders move up to its parent.
  Future<void> deleteFolder(String id);
}
