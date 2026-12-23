import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

bool get implSupportsLocalFiles => true;

Future<String> implGetCacheSubdir(String name) async {
  final base = await getTemporaryDirectory();
  final dir = Directory(p.join(base.path, name));
  if (!await dir.exists()) {
    await dir.create(recursive: true);
  }
  return dir.path;
}

Future<bool> implExists(String path) => File(path).exists();

Future<void> implDeleteIfExists(String path) async {
  final file = File(path);
  if (await file.exists()) {
    try {
      await file.delete();
    } catch (_) {}
  }
}

Future<Uint8List> implReadBytes(String path) => File(path).readAsBytes();

Future<String> implSha256HexOfFile(String path) async {
  final file = File(path);
  final digest = await sha256.bind(file.openRead()).first;
  return digest.toString().toLowerCase();
}
