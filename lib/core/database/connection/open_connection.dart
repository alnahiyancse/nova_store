import 'package:drift/drift.dart';

import 'open_connection_stub.dart'
    if (dart.library.io) 'open_connection_io.dart'
    if (dart.library.js_interop) 'open_connection_web.dart';

QueryExecutor openAppDatabaseConnection() => createPlatformExecutor();
