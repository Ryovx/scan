import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// A small JSON document in the app's private support directory.
///
/// Writes go to a sibling file first and are then renamed over the original, so
/// a process death mid-write cannot leave half a document behind.
final class JsonFileStore {
  JsonFileStore(this.fileName);

  final String fileName;

  Future<Map<String, Object?>?> read() async {
    try {
      final file = await _resolve();
      if (!await file.exists()) return null;
      final decoded = jsonDecode(await file.readAsString());
      return decoded is Map<String, Object?> ? decoded : null;
    } on FormatException {
      return null;
    } on Exception {
      return null;
    }
  }

  Future<void> write(Map<String, Object?> data) async {
    try {
      final file = await _resolve();
      final temporary = File('${file.path}.writing');
      await temporary.writeAsString(jsonEncode(data), flush: true);
      await temporary.rename(file.path);
    } on Exception {
      // A failed write leaves the previous document in place; there is nothing
      // useful to tell the user while they are scanning.
    }
  }

  Future<File> _resolve() async {
    final directory = await getApplicationSupportDirectory();
    return File('${directory.path}/$fileName');
  }
}
