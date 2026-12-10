import '../../../../core/utils/result.dart';
import '../repositories/backup_repository.dart';

class ExportBackup {
  const ExportBackup(this._repo);
  final BackupRepository _repo;

  Future<Result<String>> call() => guard(_repo.exportBackup);
}

class ImportBackup {
  const ImportBackup(this._repo);
  final BackupRepository _repo;

  Future<Result<int>> call(String path) => guard(() => _repo.importBackup(path));
}
