import 'dart:convert';

import 'package:drift/drift.dart';

import '../constants/app_constants.dart';
import 'connection/open_connection.dart';

part 'app_database.g.dart';

/// Persisted F-Droid compatible repositories.
class Repositories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get url => text().unique()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get fingerprint => text().nullable()();
  TextColumn get verifiedFingerprint => text().nullable()();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  IntColumn get priority => integer().withDefault(const Constant(10))();
  IntColumn get lastSyncedAt => integer().nullable()();
  IntColumn get repoTimestamp => integer().nullable()();
  TextColumn get lastSyncStatus =>
      text().withDefault(const Constant('never'))();
  TextColumn get lastSyncError => text().nullable()();
  TextColumn get etag => text().nullable()();
  TextColumn get lastModifiedHeader => text().nullable()();
  IntColumn get appCount => integer().withDefault(const Constant(0))();
  TextColumn get indexFormat => text().withDefault(const Constant('v1'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Application metadata cached from F-Droid repositories.
/// Composite PK (repoId, packageName) cleanly supports duplicate packages
/// across multiple repositories and version comparison.
class Apps extends Table {
  TextColumn get repoId =>
      text().references(Repositories, #id, onDelete: KeyAction.cascade)();
  TextColumn get repoName => text()();
  TextColumn get packageName => text()();
  TextColumn get name => text()();
  TextColumn get summary => text().withDefault(const Constant(''))();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get developer => text().withDefault(const Constant(''))();
  TextColumn get categoriesJson => text().withDefault(const Constant('[]'))();
  TextColumn get license => text().withDefault(const Constant('Unknown'))();
  TextColumn get website => text().nullable()();
  TextColumn get sourceCode => text().nullable()();
  TextColumn get issueTracker => text().nullable()();
  TextColumn get changelog => text().nullable()();
  TextColumn get donateUrl => text().nullable()();
  TextColumn get iconUrl => text().nullable()();
  TextColumn get screenshotsJson => text().withDefault(const Constant('[]'))();
  TextColumn get antiFeaturesJson => text().withDefault(const Constant('[]'))();
  IntColumn get addedAt => integer().withDefault(const Constant(0))();
  IntColumn get lastUpdatedAt => integer().withDefault(const Constant(0))();
  TextColumn get latestVersionName => text().withDefault(const Constant(''))();
  IntColumn get latestVersionCode => integer().withDefault(const Constant(0))();
  IntColumn get latestSizeBytes => integer().withDefault(const Constant(0))();
  IntColumn get minSdkVersion => integer().withDefault(const Constant(0))();
  TextColumn get permissionsJson => text().withDefault(const Constant('[]'))();
  IntColumn get suggestedVersionCode =>
      integer().withDefault(const Constant(0))();
  BoolColumn get isFeatured => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {repoId, packageName};
}

/// Individual APK versions belonging to an app in a specific repository.
class AppVersions extends Table {
  TextColumn get repoId =>
      text().references(Repositories, #id, onDelete: KeyAction.cascade)();
  TextColumn get packageName => text()();
  IntColumn get versionCode => integer()();
  TextColumn get versionName => text()();
  TextColumn get apkName => text()();
  TextColumn get hash => text()();
  TextColumn get hashType => text().withDefault(const Constant('sha256'))();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();
  IntColumn get minSdkVersion => integer().withDefault(const Constant(0))();
  IntColumn get targetSdkVersion => integer().withDefault(const Constant(0))();
  TextColumn get permissionsJson => text().withDefault(const Constant('[]'))();
  TextColumn get nativeCodesJson => text().withDefault(const Constant('[]'))();
  IntColumn get addedAt => integer().withDefault(const Constant(0))();
  TextColumn get signer => text().nullable()();

  @override
  Set<Column> get primaryKey => {repoId, packageName, versionCode};
}

/// Download queue and history.
class Downloads extends Table {
  TextColumn get id => text()();
  TextColumn get repoId => text()();
  TextColumn get packageName => text()();
  TextColumn get appName => text()();
  TextColumn get versionName => text()();
  IntColumn get versionCode => integer()();
  TextColumn get apkUrl => text()();
  TextColumn get expectedSha256 => text()();
  IntColumn get expectedSizeBytes => integer().withDefault(const Constant(0))();
  TextColumn get status => text()();
  RealColumn get progress => real().withDefault(const Constant(0.0))();
  IntColumn get downloadedBytes => integer().withDefault(const Constant(0))();
  RealColumn get speedBytesPerSec => real().withDefault(const Constant(0.0))();
  TextColumn get localFilePath => text().nullable()();
  TextColumn get errorMessage => text().nullable()();
  TextColumn get iconUrl => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Favorited / bookmarked package names.
class Favorites extends Table {
  TextColumn get packageName => text()();
  IntColumn get addedAt => integer()();

  @override
  Set<Column> get primaryKey => {packageName};
}

/// Packages whose updates the user chose to ignore.
class IgnoredUpdates extends Table {
  TextColumn get packageName => text()();
  IntColumn get ignoredVersionCode => integer()();
  IntColumn get ignoredAt => integer()();

  @override
  Set<Column> get primaryKey => {packageName};
}

/// Local search history.
class SearchHistory extends Table {
  TextColumn get query => text()();
  IntColumn get searchedAt => integer()();

  @override
  Set<Column> get primaryKey => {query};
}

@DriftDatabase(
  tables: [
    Repositories,
    Apps,
    AppVersions,
    Downloads,
    Favorites,
    IgnoredUpdates,
    SearchHistory,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexes();
          await seedDefaultRepositories();
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
          await customStatement('PRAGMA journal_mode = WAL;');
        },
      );

  Future<void> _createIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_apps_pkg ON apps (package_name);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_apps_updated ON apps (last_updated_at DESC);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_apps_added ON apps (added_at DESC);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_apps_name ON apps (name COLLATE NOCASE);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_versions_pkg ON app_versions (package_name, version_code DESC);',
    );
  }

  /// Ensures F-Droid and IzzyOnDroid exist in the database.
  Future<void> seedDefaultRepositories() async {
    for (final seed in AppConstants.defaultRepositories) {
      await into(repositories).insertOnConflictUpdate(
        RepositoriesCompanion(
          id: Value(seed.id),
          name: Value(seed.name),
          url: Value(seed.url),
          description: Value(seed.description),
          fingerprint: Value(seed.fingerprint),
          enabled: const Value(true),
          isDefault: const Value(true),
          priority: Value(seed.priority),
        ),
      );
    }
  }

  // -------------------- Repositories --------------------

  Stream<List<Repository>> watchRepositories() {
    return (select(repositories)
          ..orderBy([(r) => OrderingTerm.asc(r.priority)]))
        .watch();
  }

  Future<List<Repository>> getAllRepositories() {
    return (select(repositories)
          ..orderBy([(r) => OrderingTerm.asc(r.priority)]))
        .get();
  }

  Future<List<Repository>> getEnabledRepositories() {
    return (select(repositories)
          ..where((r) => r.enabled.equals(true))
          ..orderBy([(r) => OrderingTerm.asc(r.priority)]))
        .get();
  }

  Future<Repository?> getRepositoryById(String id) {
    return (select(repositories)..where((r) => r.id.equals(id)))
        .getSingleOrNull();
  }

  Future<void> setRepositoryEnabled(String id, bool enabled) {
    return (update(repositories)..where((r) => r.id.equals(id)))
        .write(RepositoriesCompanion(enabled: Value(enabled)));
  }

  Future<void> deleteRepositoryById(String id) async {
    await transaction(() async {
      await (delete(appVersions)..where((v) => v.repoId.equals(id))).go();
      await (delete(apps)..where((a) => a.repoId.equals(id))).go();
      await (delete(repositories)..where((r) => r.id.equals(id))).go();
    });
  }

  // -------------------- Bulk Sync Replace --------------------

  /// Replaces a repository's catalog atomically inside a single transaction.
  Future<void> replaceRepositoryCatalog({
    required String repoId,
    required List<AppsCompanion> appRows,
    required List<AppVersionsCompanion> versionRows,
    required RepositoriesCompanion repoUpdate,
  }) async {
    await transaction(() async {
      await (delete(appVersions)..where((v) => v.repoId.equals(repoId))).go();
      await (delete(apps)..where((a) => a.repoId.equals(repoId))).go();

      await batch((b) {
        if (appRows.isNotEmpty) {
          b.insertAll(apps, appRows, mode: InsertMode.insertOrReplace);
        }
        if (versionRows.isNotEmpty) {
          b.insertAll(
            appVersions,
            versionRows,
            mode: InsertMode.insertOrReplace,
          );
        }
      });

      await (update(repositories)..where((r) => r.id.equals(repoId)))
          .write(repoUpdate);
    });
  }

  // -------------------- Catalog Queries --------------------

  Future<int> getTotalAppCount() async {
    final countExp = apps.packageName.count(distinct: true);
    final query = selectOnly(apps)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  Future<List<App>> getRecentlyUpdated({int limit = 20}) {
    final query = select(apps).join([
      innerJoin(
        repositories,
        repositories.id.equalsExp(apps.repoId) &
            repositories.enabled.equals(true),
      ),
    ])
      ..orderBy([OrderingTerm.desc(apps.lastUpdatedAt)])
      ..limit(limit);
    return query.map((row) => row.readTable(apps)).get();
  }

  Future<List<App>> getRecentlyAdded({int limit = 20}) {
    final query = select(apps).join([
      innerJoin(
        repositories,
        repositories.id.equalsExp(apps.repoId) &
            repositories.enabled.equals(true),
      ),
    ])
      ..orderBy([OrderingTerm.desc(apps.addedAt)])
      ..limit(limit);
    return query.map((row) => row.readTable(apps)).get();
  }

  Future<List<App>> getFeaturedApps({int limit = 10}) {
    final query = select(apps).join([
      innerJoin(
        repositories,
        repositories.id.equalsExp(apps.repoId) &
            repositories.enabled.equals(true),
      ),
    ])
      ..where(apps.isFeatured.equals(true))
      ..orderBy([OrderingTerm.desc(apps.lastUpdatedAt)])
      ..limit(limit);
    return query.map((row) => row.readTable(apps)).get();
  }

  Future<List<App>> getAppsByPackage(String packageName) {
    final query = select(apps).join([
      innerJoin(
        repositories,
        repositories.id.equalsExp(apps.repoId) &
            repositories.enabled.equals(true),
      ),
    ])
      ..where(apps.packageName.equals(packageName))
      ..orderBy([
        OrderingTerm.desc(apps.latestVersionCode),
        OrderingTerm.asc(repositories.priority),
      ]);
    return query.map((row) => row.readTable(apps)).get();
  }

  Future<List<AppVersion>> getVersionsForPackage(String packageName) {
    return (select(appVersions)
          ..where((v) => v.packageName.equals(packageName))
          ..orderBy([(v) => OrderingTerm.desc(v.versionCode)]))
        .get();
  }

  Future<List<App>> queryApps({
    String? search,
    String? category,
    String? repoId,
    String sortBy = 'updated',
    bool onlyWithSource = false,
    bool hideAntiFeatures = false,
    int limit = 100,
    int offset = 0,
  }) {
    final joinQuery = select(apps).join([
      innerJoin(
        repositories,
        repositories.id.equalsExp(apps.repoId) &
            repositories.enabled.equals(true),
      ),
    ]);

    Expression<bool> predicate = const Constant(true);

    if (repoId != null && repoId.isNotEmpty) {
      predicate = predicate & apps.repoId.equals(repoId);
    }

    if (category != null && category.isNotEmpty && category != 'All') {
      predicate = predicate & apps.categoriesJson.contains('"$category"');
    }

    if (search != null && search.trim().isNotEmpty) {
      final q = '%${search.trim()}%';
      predicate = predicate &
          (apps.name.like(q) |
              apps.packageName.like(q) |
              apps.developer.like(q) |
              apps.summary.like(q) |
              apps.description.like(q) |
              apps.categoriesJson.like(q));
    }

    if (onlyWithSource) {
      predicate = predicate &
          apps.sourceCode.isNotNull() &
          apps.sourceCode.equals('').not();
    }

    if (hideAntiFeatures) {
      predicate = predicate & apps.antiFeaturesJson.equals('[]');
    }

    joinQuery.where(predicate);

    switch (sortBy) {
      case 'name':
        joinQuery.orderBy([OrderingTerm.asc(apps.name)]);
        break;
      case 'added':
        joinQuery.orderBy([OrderingTerm.desc(apps.addedAt)]);
        break;
      case 'size':
        joinQuery.orderBy([OrderingTerm.asc(apps.latestSizeBytes)]);
        break;
      case 'updated':
      default:
        joinQuery.orderBy([OrderingTerm.desc(apps.lastUpdatedAt)]);
        break;
    }

    joinQuery.limit(limit, offset: offset);
    return joinQuery.map((row) => row.readTable(apps)).get();
  }

  /// Extracts all distinct categories and their app counts from cached apps.
  Future<Map<String, int>> getCategoryCounts() async {
    final rows = await (selectOnly(apps)..addColumns([apps.categoriesJson])).get();
    final counts = <String, int>{};
    for (final row in rows) {
      final raw = row.read(apps.categoriesJson);
      if (raw == null || raw.isEmpty) continue;
      try {
        final list = (jsonDecode(raw) as List<dynamic>).cast<String>();
        for (final cat in list) {
          if (cat.trim().isEmpty) continue;
          counts[cat] = (counts[cat] ?? 0) + 1;
        }
      } catch (_) {
        // Ignore malformed JSON row.
      }
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Map<String, int>.fromEntries(sorted);
  }

  /// Returns all apps matching a set of installed package names.
  Future<List<App>> getAppsByPackages(Set<String> packageNames) {
    if (packageNames.isEmpty) return Future.value([]);
    final query = select(apps).join([
      innerJoin(
        repositories,
        repositories.id.equalsExp(apps.repoId) &
            repositories.enabled.equals(true),
      ),
    ])
      ..where(apps.packageName.isIn(packageNames))
      ..orderBy([
        OrderingTerm.desc(apps.latestVersionCode),
        OrderingTerm.asc(repositories.priority),
      ]);
    return query.map((row) => row.readTable(apps)).get();
  }

  // -------------------- Favorites --------------------

  Stream<Set<String>> watchFavoritePackageNames() {
    return select(favorites)
        .watch()
        .map((rows) => rows.map((e) => e.packageName).toSet());
  }

  Future<bool> isFavorite(String packageName) async {
    final row = await (select(favorites)
          ..where((f) => f.packageName.equals(packageName)))
        .getSingleOrNull();
    return row != null;
  }

  Future<void> toggleFavorite(String packageName) async {
    final exists = await isFavorite(packageName);
    if (exists) {
      await (delete(favorites)..where((f) => f.packageName.equals(packageName)))
          .go();
    } else {
      await into(favorites).insertOnConflictUpdate(
        FavoritesCompanion(
          packageName: Value(packageName),
          addedAt: Value(DateTime.now().millisecondsSinceEpoch),
        ),
      );
    }
  }

  // -------------------- Ignored Updates --------------------

  Stream<Map<String, int>> watchIgnoredUpdates() {
    return select(ignoredUpdates).watch().map((rows) => {
          for (final r in rows) r.packageName: r.ignoredVersionCode,
        });
  }

  Future<void> ignoreUpdate(String packageName, int versionCode) {
    return into(ignoredUpdates).insertOnConflictUpdate(
      IgnoredUpdatesCompanion(
        packageName: Value(packageName),
        ignoredVersionCode: Value(versionCode),
        ignoredAt: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> unignoreUpdate(String packageName) {
    return (delete(ignoredUpdates)
          ..where((i) => i.packageName.equals(packageName)))
        .go();
  }

  // -------------------- Search History --------------------

  Stream<List<String>> watchSearchHistory({int limit = 15}) {
    return (select(searchHistory)
          ..orderBy([(h) => OrderingTerm.desc(h.searchedAt)])
          ..limit(limit))
        .watch()
        .map((rows) => rows.map((e) => e.query).toList());
  }

  Future<void> addSearchQuery(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    await into(searchHistory).insertOnConflictUpdate(
      SearchHistoryCompanion(
        query: Value(trimmed),
        searchedAt: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> removeSearchQuery(String query) {
    return (delete(searchHistory)..where((h) => h.query.equals(query))).go();
  }

  Future<void> clearSearchHistory() => delete(searchHistory).go();

  // -------------------- Downloads --------------------

  Stream<List<Download>> watchDownloads() {
    return (select(downloads)
          ..orderBy([(d) => OrderingTerm.desc(d.updatedAt)]))
        .watch();
  }

  Future<void> upsertDownload(DownloadsCompanion entry) {
    return into(downloads).insertOnConflictUpdate(entry);
  }

  Future<void> deleteDownload(String id) {
    return (delete(downloads)..where((d) => d.id.equals(id))).go();
  }

  Future<void> clearCompletedDownloads() {
    return (delete(downloads)
          ..where(
            (d) =>
                d.status.isIn(['installed', 'cancelled', 'failed']),
          ))
        .go();
  }
}

QueryExecutor _openConnection() => openAppDatabaseConnection();
