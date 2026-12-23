import 'package:drift/drift.dart';
import 'package:drift/web.dart';

QueryExecutor createPlatformExecutor() {
  return WebDatabase('nova_store_db');
}
