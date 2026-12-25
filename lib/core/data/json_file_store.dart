import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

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
      return;
    }
  }

  Future<File> _resolve() async {
    final directory = await getApplicationSupportDirectory();
    return File('${directory.path}/$fileName');
  }
}
