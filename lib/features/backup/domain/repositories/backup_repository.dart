abstract interface class BackupRepository {
  /// Writes every note and folder to a JSON file and returns its path.
  Future<String> exportBackup();

  /// Merges a backup file into the library. Returns the number of notes imported.
  Future<int> importBackup(String path);
}
