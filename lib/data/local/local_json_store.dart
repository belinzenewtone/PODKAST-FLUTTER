import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Small on-device JSON file used for optional account, radio, and interests state.
final class LocalJsonStore {
  const LocalJsonStore(this.fileName);

  final String fileName;

  Future<File> _file() async {
    final dir = await getApplicationSupportDirectory();
    return File(p.join(dir.path, fileName));
  }

  Future<Map<String, dynamic>?> readMap() async {
    try {
      final file = await _file();
      if (!file.existsSync()) return null;
      final decoded = jsonDecode(await file.readAsString());
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> writeMap(Map<String, dynamic> value) async {
    try {
      final file = await _file();
      await file.writeAsString(jsonEncode(value));
    } catch (_) {}
  }
}
