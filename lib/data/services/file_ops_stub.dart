import 'dart:typed_data';

bool get implSupportsLocalFiles => false;

Future<String> implGetCacheSubdir(String name) async => name;
Future<bool> implExists(String path) async => false;
Future<void> implDeleteIfExists(String path) async {}
Future<Uint8List> implReadBytes(String path) async =>
    throw UnsupportedError('Local file reads are unsupported on this platform.');
Future<String> implSha256HexOfFile(String path) async =>
    throw UnsupportedError('File hashing is unsupported on this platform.');
