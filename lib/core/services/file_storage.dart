import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../utils/id.dart';

/// Copies attachments into the app's private folder so they survive
/// even if the original photo or file is deleted.
class FileStorage {
  Future<Directory> _dir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(base.path, 'attachments'));
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  Future<String> importFile(String sourcePath) async {
    final dir = await _dir();
    final dest = p.join(dir.path, '${newId()}${p.extension(sourcePath)}');
    await File(sourcePath).copy(dest);
    return dest;
  }

  Future<String> saveBytes(Uint8List bytes, {String extension = '.png'}) async {
    final dir = await _dir();
    final dest = p.join(dir.path, '${newId()}$extension');
    await File(dest).writeAsBytes(bytes, flush: true);
    return dest;
  }

  Future<void> delete(String path) async {
    final file = File(path);
    if (await file.exists()) await file.delete();
  }
}
