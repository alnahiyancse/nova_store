import 'package:drift/drift.dart';

QueryExecutor createPlatformExecutor() {
  throw UnsupportedError('No database executor available for this platform.');
}
