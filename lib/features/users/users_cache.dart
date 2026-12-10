import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'user.dart';

class UsersCache {
  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();

    return File('${dir.path}/users.json');
  }

  Future<void> save(List<User> users) async {
    final file = await _file();

    final json = jsonEncode([for (final user in users) user.toJson()]);

    await file.writeAsString(json);
  }

  Future<List<User>?> load() async {
    final file = await _file();

    if (!await file.exists()) {
      return null;
    }

    final text = await file.readAsString();
    final decoded = jsonDecode(text) as List<dynamic>;

    return decoded
        .map((item) => User.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
