import 'dart:typed_data';

import 'file_ops_stub.dart'
    if (dart.library.io) 'file_ops_io.dart'
    if (dart.library.js_interop) 'file_ops_web.dart';

/// Platform-safe file operations for temporary index & APK storage.
abstract class PlatformFileOps {
  static bool get supportsLocalFiles => implSupportsLocalFiles;
  static Future<String> getCacheSubdir(String name) => implGetCacheSubdir(name);
  static Future<bool> exists(String path) => implExists(path);
  static Future<void> deleteIfExists(String path) => implDeleteIfExists(path);
  static Future<Uint8List> readBytes(String path) => implReadBytes(path);
  static Future<String> sha256HexOfFile(String path) => implSha256HexOfFile(path);
}
