// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RepositoriesTable extends Repositories
    with TableInfo<$RepositoriesTable, Repository> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RepositoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _fingerprintMeta = const VerificationMeta(
    'fingerprint',
  );
  @override
  late final GeneratedColumn<String> fingerprint = GeneratedColumn<String>(
    'fingerprint',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verifiedFingerprintMeta =
      const VerificationMeta('verifiedFingerprint');
  @override
  late final GeneratedColumn<String> verifiedFingerprint =
      GeneratedColumn<String>(
        'verified_fingerprint',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<int> lastSyncedAt = GeneratedColumn<int>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _repoTimestampMeta = const VerificationMeta(
    'repoTimestamp',
  );
  @override
  late final GeneratedColumn<int> repoTimestamp = GeneratedColumn<int>(
    'repo_timestamp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncStatusMeta = const VerificationMeta(
    'lastSyncStatus',
  );
  @override
  late final GeneratedColumn<String> lastSyncStatus = GeneratedColumn<String>(
    'last_sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('never'),
  );
  static const VerificationMeta _lastSyncErrorMeta = const VerificationMeta(
    'lastSyncError',
  );
  @override
  late final GeneratedColumn<String> lastSyncError = GeneratedColumn<String>(
    'last_sync_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _etagMeta = const VerificationMeta('etag');
  @override
  late final GeneratedColumn<String> etag = GeneratedColumn<String>(
    'etag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastModifiedHeaderMeta =
      const VerificationMeta('lastModifiedHeader');
  @override
  late final GeneratedColumn<String> lastModifiedHeader =
      GeneratedColumn<String>(
        'last_modified_header',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _appCountMeta = const VerificationMeta(
    'appCount',
  );
  @override
  late final GeneratedColumn<int> appCount = GeneratedColumn<int>(
    'app_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _indexFormatMeta = const VerificationMeta(
    'indexFormat',
  );
  @override
  late final GeneratedColumn<String> indexFormat = GeneratedColumn<String>(
    'index_format',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('v1'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    url,
    description,
    fingerprint,
    verifiedFingerprint,
    enabled,
    isDefault,
    priority,
    lastSyncedAt,
    repoTimestamp,
    lastSyncStatus,
    lastSyncError,
    etag,
    lastModifiedHeader,
    appCount,
    indexFormat,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'repositories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Repository> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('fingerprint')) {
      context.handle(
        _fingerprintMeta,
        fingerprint.isAcceptableOrUnknown(
          data['fingerprint']!,
          _fingerprintMeta,
        ),
      );
    }
    if (data.containsKey('verified_fingerprint')) {
      context.handle(
        _verifiedFingerprintMeta,
        verifiedFingerprint.isAcceptableOrUnknown(
          data['verified_fingerprint']!,
          _verifiedFingerprintMeta,
        ),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    if (data.containsKey('repo_timestamp')) {
      context.handle(
        _repoTimestampMeta,
        repoTimestamp.isAcceptableOrUnknown(
          data['repo_timestamp']!,
          _repoTimestampMeta,
        ),
      );
    }
    if (data.containsKey('last_sync_status')) {
      context.handle(
        _lastSyncStatusMeta,
        lastSyncStatus.isAcceptableOrUnknown(
          data['last_sync_status']!,
          _lastSyncStatusMeta,
        ),
      );
    }
    if (data.containsKey('last_sync_error')) {
      context.handle(
        _lastSyncErrorMeta,
        lastSyncError.isAcceptableOrUnknown(
          data['last_sync_error']!,
          _lastSyncErrorMeta,
        ),
      );
    }
    if (data.containsKey('etag')) {
      context.handle(
        _etagMeta,
        etag.isAcceptableOrUnknown(data['etag']!, _etagMeta),
      );
    }
    if (data.containsKey('last_modified_header')) {
      context.handle(
        _lastModifiedHeaderMeta,
        lastModifiedHeader.isAcceptableOrUnknown(
          data['last_modified_header']!,
          _lastModifiedHeaderMeta,
        ),
      );
    }
    if (data.containsKey('app_count')) {
      context.handle(
        _appCountMeta,
        appCount.isAcceptableOrUnknown(data['app_count']!, _appCountMeta),
      );
    }
    if (data.containsKey('index_format')) {
      context.handle(
        _indexFormatMeta,
        indexFormat.isAcceptableOrUnknown(
          data['index_format']!,
          _indexFormatMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Repository map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Repository(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      fingerprint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fingerprint'],
      ),
      verifiedFingerprint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verified_fingerprint'],
      ),
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_synced_at'],
      ),
      repoTimestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repo_timestamp'],
      ),
      lastSyncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_sync_status'],
      )!,
      lastSyncError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_sync_error'],
      ),
      etag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etag'],
      ),
      lastModifiedHeader: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_modified_header'],
      ),
      appCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}app_count'],
      )!,
      indexFormat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}index_format'],
      )!,
    );
  }

  @override
  $RepositoriesTable createAlias(String alias) {
    return $RepositoriesTable(attachedDatabase, alias);
  }
}

class Repository extends DataClass implements Insertable<Repository> {
  final String id;
  final String name;
  final String url;
  final String description;
  final String? fingerprint;
  final String? verifiedFingerprint;
  final bool enabled;
  final bool isDefault;
  final int priority;
  final int? lastSyncedAt;
  final int? repoTimestamp;
  final String lastSyncStatus;
  final String? lastSyncError;
  final String? etag;
  final String? lastModifiedHeader;
  final int appCount;
  final String indexFormat;
  const Repository({
    required this.id,
    required this.name,
    required this.url,
    required this.description,
    this.fingerprint,
    this.verifiedFingerprint,
    required this.enabled,
    required this.isDefault,
    required this.priority,
    this.lastSyncedAt,
    this.repoTimestamp,
    required this.lastSyncStatus,
    this.lastSyncError,
    this.etag,
    this.lastModifiedHeader,
    required this.appCount,
    required this.indexFormat,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['url'] = Variable<String>(url);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || fingerprint != null) {
      map['fingerprint'] = Variable<String>(fingerprint);
    }
    if (!nullToAbsent || verifiedFingerprint != null) {
      map['verified_fingerprint'] = Variable<String>(verifiedFingerprint);
    }
    map['enabled'] = Variable<bool>(enabled);
    map['is_default'] = Variable<bool>(isDefault);
    map['priority'] = Variable<int>(priority);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<int>(lastSyncedAt);
    }
    if (!nullToAbsent || repoTimestamp != null) {
      map['repo_timestamp'] = Variable<int>(repoTimestamp);
    }
    map['last_sync_status'] = Variable<String>(lastSyncStatus);
    if (!nullToAbsent || lastSyncError != null) {
      map['last_sync_error'] = Variable<String>(lastSyncError);
    }
    if (!nullToAbsent || etag != null) {
      map['etag'] = Variable<String>(etag);
    }
    if (!nullToAbsent || lastModifiedHeader != null) {
      map['last_modified_header'] = Variable<String>(lastModifiedHeader);
    }
    map['app_count'] = Variable<int>(appCount);
    map['index_format'] = Variable<String>(indexFormat);
    return map;
  }

  RepositoriesCompanion toCompanion(bool nullToAbsent) {
    return RepositoriesCompanion(
      id: Value(id),
      name: Value(name),
      url: Value(url),
      description: Value(description),
      fingerprint: fingerprint == null && nullToAbsent
          ? const Value.absent()
          : Value(fingerprint),
      verifiedFingerprint: verifiedFingerprint == null && nullToAbsent
          ? const Value.absent()
          : Value(verifiedFingerprint),
      enabled: Value(enabled),
      isDefault: Value(isDefault),
      priority: Value(priority),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      repoTimestamp: repoTimestamp == null && nullToAbsent
          ? const Value.absent()
          : Value(repoTimestamp),
      lastSyncStatus: Value(lastSyncStatus),
      lastSyncError: lastSyncError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncError),
      etag: etag == null && nullToAbsent ? const Value.absent() : Value(etag),
      lastModifiedHeader: lastModifiedHeader == null && nullToAbsent
          ? const Value.absent()
          : Value(lastModifiedHeader),
      appCount: Value(appCount),
      indexFormat: Value(indexFormat),
    );
  }

  factory Repository.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Repository(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      url: serializer.fromJson<String>(json['url']),
      description: serializer.fromJson<String>(json['description']),
      fingerprint: serializer.fromJson<String?>(json['fingerprint']),
      verifiedFingerprint: serializer.fromJson<String?>(
        json['verifiedFingerprint'],
      ),
      enabled: serializer.fromJson<bool>(json['enabled']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      priority: serializer.fromJson<int>(json['priority']),
      lastSyncedAt: serializer.fromJson<int?>(json['lastSyncedAt']),
      repoTimestamp: serializer.fromJson<int?>(json['repoTimestamp']),
      lastSyncStatus: serializer.fromJson<String>(json['lastSyncStatus']),
      lastSyncError: serializer.fromJson<String?>(json['lastSyncError']),
      etag: serializer.fromJson<String?>(json['etag']),
      lastModifiedHeader: serializer.fromJson<String?>(
        json['lastModifiedHeader'],
      ),
      appCount: serializer.fromJson<int>(json['appCount']),
      indexFormat: serializer.fromJson<String>(json['indexFormat']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'url': serializer.toJson<String>(url),
      'description': serializer.toJson<String>(description),
      'fingerprint': serializer.toJson<String?>(fingerprint),
      'verifiedFingerprint': serializer.toJson<String?>(verifiedFingerprint),
      'enabled': serializer.toJson<bool>(enabled),
      'isDefault': serializer.toJson<bool>(isDefault),
      'priority': serializer.toJson<int>(priority),
      'lastSyncedAt': serializer.toJson<int?>(lastSyncedAt),
      'repoTimestamp': serializer.toJson<int?>(repoTimestamp),
      'lastSyncStatus': serializer.toJson<String>(lastSyncStatus),
      'lastSyncError': serializer.toJson<String?>(lastSyncError),
      'etag': serializer.toJson<String?>(etag),
      'lastModifiedHeader': serializer.toJson<String?>(lastModifiedHeader),
      'appCount': serializer.toJson<int>(appCount),
      'indexFormat': serializer.toJson<String>(indexFormat),
    };
  }

  Repository copyWith({
    String? id,
    String? name,
    String? url,
    String? description,
    Value<String?> fingerprint = const Value.absent(),
    Value<String?> verifiedFingerprint = const Value.absent(),
    bool? enabled,
    bool? isDefault,
    int? priority,
    Value<int?> lastSyncedAt = const Value.absent(),
    Value<int?> repoTimestamp = const Value.absent(),
    String? lastSyncStatus,
    Value<String?> lastSyncError = const Value.absent(),
    Value<String?> etag = const Value.absent(),
    Value<String?> lastModifiedHeader = const Value.absent(),
    int? appCount,
    String? indexFormat,
  }) => Repository(
    id: id ?? this.id,
    name: name ?? this.name,
    url: url ?? this.url,
    description: description ?? this.description,
    fingerprint: fingerprint.present ? fingerprint.value : this.fingerprint,
    verifiedFingerprint: verifiedFingerprint.present
        ? verifiedFingerprint.value
        : this.verifiedFingerprint,
    enabled: enabled ?? this.enabled,
    isDefault: isDefault ?? this.isDefault,
    priority: priority ?? this.priority,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
    repoTimestamp: repoTimestamp.present
        ? repoTimestamp.value
        : this.repoTimestamp,
    lastSyncStatus: lastSyncStatus ?? this.lastSyncStatus,
    lastSyncError: lastSyncError.present
        ? lastSyncError.value
        : this.lastSyncError,
    etag: etag.present ? etag.value : this.etag,
    lastModifiedHeader: lastModifiedHeader.present
        ? lastModifiedHeader.value
        : this.lastModifiedHeader,
    appCount: appCount ?? this.appCount,
    indexFormat: indexFormat ?? this.indexFormat,
  );
  Repository copyWithCompanion(RepositoriesCompanion data) {
    return Repository(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      url: data.url.present ? data.url.value : this.url,
      description: data.description.present
          ? data.description.value
          : this.description,
      fingerprint: data.fingerprint.present
          ? data.fingerprint.value
          : this.fingerprint,
      verifiedFingerprint: data.verifiedFingerprint.present
          ? data.verifiedFingerprint.value
          : this.verifiedFingerprint,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      priority: data.priority.present ? data.priority.value : this.priority,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      repoTimestamp: data.repoTimestamp.present
          ? data.repoTimestamp.value
          : this.repoTimestamp,
      lastSyncStatus: data.lastSyncStatus.present
          ? data.lastSyncStatus.value
          : this.lastSyncStatus,
      lastSyncError: data.lastSyncError.present
          ? data.lastSyncError.value
          : this.lastSyncError,
      etag: data.etag.present ? data.etag.value : this.etag,
      lastModifiedHeader: data.lastModifiedHeader.present
          ? data.lastModifiedHeader.value
          : this.lastModifiedHeader,
      appCount: data.appCount.present ? data.appCount.value : this.appCount,
      indexFormat: data.indexFormat.present
          ? data.indexFormat.value
          : this.indexFormat,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Repository(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('description: $description, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('verifiedFingerprint: $verifiedFingerprint, ')
          ..write('enabled: $enabled, ')
          ..write('isDefault: $isDefault, ')
          ..write('priority: $priority, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('repoTimestamp: $repoTimestamp, ')
          ..write('lastSyncStatus: $lastSyncStatus, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('etag: $etag, ')
          ..write('lastModifiedHeader: $lastModifiedHeader, ')
          ..write('appCount: $appCount, ')
          ..write('indexFormat: $indexFormat')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    url,
    description,
    fingerprint,
    verifiedFingerprint,
    enabled,
    isDefault,
    priority,
    lastSyncedAt,
    repoTimestamp,
    lastSyncStatus,
    lastSyncError,
    etag,
    lastModifiedHeader,
    appCount,
    indexFormat,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Repository &&
          other.id == this.id &&
          other.name == this.name &&
          other.url == this.url &&
          other.description == this.description &&
          other.fingerprint == this.fingerprint &&
          other.verifiedFingerprint == this.verifiedFingerprint &&
          other.enabled == this.enabled &&
          other.isDefault == this.isDefault &&
          other.priority == this.priority &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.repoTimestamp == this.repoTimestamp &&
          other.lastSyncStatus == this.lastSyncStatus &&
          other.lastSyncError == this.lastSyncError &&
          other.etag == this.etag &&
          other.lastModifiedHeader == this.lastModifiedHeader &&
          other.appCount == this.appCount &&
          other.indexFormat == this.indexFormat);
}

class RepositoriesCompanion extends UpdateCompanion<Repository> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> url;
  final Value<String> description;
  final Value<String?> fingerprint;
  final Value<String?> verifiedFingerprint;
  final Value<bool> enabled;
  final Value<bool> isDefault;
  final Value<int> priority;
  final Value<int?> lastSyncedAt;
  final Value<int?> repoTimestamp;
  final Value<String> lastSyncStatus;
  final Value<String?> lastSyncError;
  final Value<String?> etag;
  final Value<String?> lastModifiedHeader;
  final Value<int> appCount;
  final Value<String> indexFormat;
  final Value<int> rowid;
  const RepositoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.url = const Value.absent(),
    this.description = const Value.absent(),
    this.fingerprint = const Value.absent(),
    this.verifiedFingerprint = const Value.absent(),
    this.enabled = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.priority = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.repoTimestamp = const Value.absent(),
    this.lastSyncStatus = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.etag = const Value.absent(),
    this.lastModifiedHeader = const Value.absent(),
    this.appCount = const Value.absent(),
    this.indexFormat = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RepositoriesCompanion.insert({
    required String id,
    required String name,
    required String url,
    this.description = const Value.absent(),
    this.fingerprint = const Value.absent(),
    this.verifiedFingerprint = const Value.absent(),
    this.enabled = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.priority = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.repoTimestamp = const Value.absent(),
    this.lastSyncStatus = const Value.absent(),
    this.lastSyncError = const Value.absent(),
    this.etag = const Value.absent(),
    this.lastModifiedHeader = const Value.absent(),
    this.appCount = const Value.absent(),
    this.indexFormat = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       url = Value(url);
  static Insertable<Repository> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? url,
    Expression<String>? description,
    Expression<String>? fingerprint,
    Expression<String>? verifiedFingerprint,
    Expression<bool>? enabled,
    Expression<bool>? isDefault,
    Expression<int>? priority,
    Expression<int>? lastSyncedAt,
    Expression<int>? repoTimestamp,
    Expression<String>? lastSyncStatus,
    Expression<String>? lastSyncError,
    Expression<String>? etag,
    Expression<String>? lastModifiedHeader,
    Expression<int>? appCount,
    Expression<String>? indexFormat,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (url != null) 'url': url,
      if (description != null) 'description': description,
      if (fingerprint != null) 'fingerprint': fingerprint,
      if (verifiedFingerprint != null)
        'verified_fingerprint': verifiedFingerprint,
      if (enabled != null) 'enabled': enabled,
      if (isDefault != null) 'is_default': isDefault,
      if (priority != null) 'priority': priority,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (repoTimestamp != null) 'repo_timestamp': repoTimestamp,
      if (lastSyncStatus != null) 'last_sync_status': lastSyncStatus,
      if (lastSyncError != null) 'last_sync_error': lastSyncError,
      if (etag != null) 'etag': etag,
      if (lastModifiedHeader != null)
        'last_modified_header': lastModifiedHeader,
      if (appCount != null) 'app_count': appCount,
      if (indexFormat != null) 'index_format': indexFormat,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RepositoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? url,
    Value<String>? description,
    Value<String?>? fingerprint,
    Value<String?>? verifiedFingerprint,
    Value<bool>? enabled,
    Value<bool>? isDefault,
    Value<int>? priority,
    Value<int?>? lastSyncedAt,
    Value<int?>? repoTimestamp,
    Value<String>? lastSyncStatus,
    Value<String?>? lastSyncError,
    Value<String?>? etag,
    Value<String?>? lastModifiedHeader,
    Value<int>? appCount,
    Value<String>? indexFormat,
    Value<int>? rowid,
  }) {
    return RepositoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      url: url ?? this.url,
      description: description ?? this.description,
      fingerprint: fingerprint ?? this.fingerprint,
      verifiedFingerprint: verifiedFingerprint ?? this.verifiedFingerprint,
      enabled: enabled ?? this.enabled,
      isDefault: isDefault ?? this.isDefault,
      priority: priority ?? this.priority,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      repoTimestamp: repoTimestamp ?? this.repoTimestamp,
      lastSyncStatus: lastSyncStatus ?? this.lastSyncStatus,
      lastSyncError: lastSyncError ?? this.lastSyncError,
      etag: etag ?? this.etag,
      lastModifiedHeader: lastModifiedHeader ?? this.lastModifiedHeader,
      appCount: appCount ?? this.appCount,
      indexFormat: indexFormat ?? this.indexFormat,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (fingerprint.present) {
      map['fingerprint'] = Variable<String>(fingerprint.value);
    }
    if (verifiedFingerprint.present) {
      map['verified_fingerprint'] = Variable<String>(verifiedFingerprint.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<int>(lastSyncedAt.value);
    }
    if (repoTimestamp.present) {
      map['repo_timestamp'] = Variable<int>(repoTimestamp.value);
    }
    if (lastSyncStatus.present) {
      map['last_sync_status'] = Variable<String>(lastSyncStatus.value);
    }
    if (lastSyncError.present) {
      map['last_sync_error'] = Variable<String>(lastSyncError.value);
    }
    if (etag.present) {
      map['etag'] = Variable<String>(etag.value);
    }
    if (lastModifiedHeader.present) {
      map['last_modified_header'] = Variable<String>(lastModifiedHeader.value);
    }
    if (appCount.present) {
      map['app_count'] = Variable<int>(appCount.value);
    }
    if (indexFormat.present) {
      map['index_format'] = Variable<String>(indexFormat.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RepositoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('description: $description, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('verifiedFingerprint: $verifiedFingerprint, ')
          ..write('enabled: $enabled, ')
          ..write('isDefault: $isDefault, ')
          ..write('priority: $priority, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('repoTimestamp: $repoTimestamp, ')
          ..write('lastSyncStatus: $lastSyncStatus, ')
          ..write('lastSyncError: $lastSyncError, ')
          ..write('etag: $etag, ')
          ..write('lastModifiedHeader: $lastModifiedHeader, ')
          ..write('appCount: $appCount, ')
          ..write('indexFormat: $indexFormat, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppsTable extends Apps with TableInfo<$AppsTable, App> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _repoIdMeta = const VerificationMeta('repoId');
  @override
  late final GeneratedColumn<String> repoId = GeneratedColumn<String>(
    'repo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES repositories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _repoNameMeta = const VerificationMeta(
    'repoName',
  );
  @override
  late final GeneratedColumn<String> repoName = GeneratedColumn<String>(
    'repo_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _developerMeta = const VerificationMeta(
    'developer',
  );
  @override
  late final GeneratedColumn<String> developer = GeneratedColumn<String>(
    'developer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _categoriesJsonMeta = const VerificationMeta(
    'categoriesJson',
  );
  @override
  late final GeneratedColumn<String> categoriesJson = GeneratedColumn<String>(
    'categories_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _licenseMeta = const VerificationMeta(
    'license',
  );
  @override
  late final GeneratedColumn<String> license = GeneratedColumn<String>(
    'license',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Unknown'),
  );
  static const VerificationMeta _websiteMeta = const VerificationMeta(
    'website',
  );
  @override
  late final GeneratedColumn<String> website = GeneratedColumn<String>(
    'website',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceCodeMeta = const VerificationMeta(
    'sourceCode',
  );
  @override
  late final GeneratedColumn<String> sourceCode = GeneratedColumn<String>(
    'source_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _issueTrackerMeta = const VerificationMeta(
    'issueTracker',
  );
  @override
  late final GeneratedColumn<String> issueTracker = GeneratedColumn<String>(
    'issue_tracker',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changelogMeta = const VerificationMeta(
    'changelog',
  );
  @override
  late final GeneratedColumn<String> changelog = GeneratedColumn<String>(
    'changelog',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _donateUrlMeta = const VerificationMeta(
    'donateUrl',
  );
  @override
  late final GeneratedColumn<String> donateUrl = GeneratedColumn<String>(
    'donate_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconUrlMeta = const VerificationMeta(
    'iconUrl',
  );
  @override
  late final GeneratedColumn<String> iconUrl = GeneratedColumn<String>(
    'icon_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _screenshotsJsonMeta = const VerificationMeta(
    'screenshotsJson',
  );
  @override
  late final GeneratedColumn<String> screenshotsJson = GeneratedColumn<String>(
    'screenshots_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _antiFeaturesJsonMeta = const VerificationMeta(
    'antiFeaturesJson',
  );
  @override
  late final GeneratedColumn<String> antiFeaturesJson = GeneratedColumn<String>(
    'anti_features_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<int> addedAt = GeneratedColumn<int>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastUpdatedAtMeta = const VerificationMeta(
    'lastUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> lastUpdatedAt = GeneratedColumn<int>(
    'last_updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _latestVersionNameMeta = const VerificationMeta(
    'latestVersionName',
  );
  @override
  late final GeneratedColumn<String> latestVersionName =
      GeneratedColumn<String>(
        'latest_version_name',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _latestVersionCodeMeta = const VerificationMeta(
    'latestVersionCode',
  );
  @override
  late final GeneratedColumn<int> latestVersionCode = GeneratedColumn<int>(
    'latest_version_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _latestSizeBytesMeta = const VerificationMeta(
    'latestSizeBytes',
  );
  @override
  late final GeneratedColumn<int> latestSizeBytes = GeneratedColumn<int>(
    'latest_size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _minSdkVersionMeta = const VerificationMeta(
    'minSdkVersion',
  );
  @override
  late final GeneratedColumn<int> minSdkVersion = GeneratedColumn<int>(
    'min_sdk_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _permissionsJsonMeta = const VerificationMeta(
    'permissionsJson',
  );
  @override
  late final GeneratedColumn<String> permissionsJson = GeneratedColumn<String>(
    'permissions_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _suggestedVersionCodeMeta =
      const VerificationMeta('suggestedVersionCode');
  @override
  late final GeneratedColumn<int> suggestedVersionCode = GeneratedColumn<int>(
    'suggested_version_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isFeaturedMeta = const VerificationMeta(
    'isFeatured',
  );
  @override
  late final GeneratedColumn<bool> isFeatured = GeneratedColumn<bool>(
    'is_featured',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_featured" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    repoId,
    repoName,
    packageName,
    name,
    summary,
    description,
    developer,
    categoriesJson,
    license,
    website,
    sourceCode,
    issueTracker,
    changelog,
    donateUrl,
    iconUrl,
    screenshotsJson,
    antiFeaturesJson,
    addedAt,
    lastUpdatedAt,
    latestVersionName,
    latestVersionCode,
    latestSizeBytes,
    minSdkVersion,
    permissionsJson,
    suggestedVersionCode,
    isFeatured,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'apps';
  @override
  VerificationContext validateIntegrity(
    Insertable<App> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('repo_id')) {
      context.handle(
        _repoIdMeta,
        repoId.isAcceptableOrUnknown(data['repo_id']!, _repoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_repoIdMeta);
    }
    if (data.containsKey('repo_name')) {
      context.handle(
        _repoNameMeta,
        repoName.isAcceptableOrUnknown(data['repo_name']!, _repoNameMeta),
      );
    } else if (isInserting) {
      context.missing(_repoNameMeta);
    }
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('developer')) {
      context.handle(
        _developerMeta,
        developer.isAcceptableOrUnknown(data['developer']!, _developerMeta),
      );
    }
    if (data.containsKey('categories_json')) {
      context.handle(
        _categoriesJsonMeta,
        categoriesJson.isAcceptableOrUnknown(
          data['categories_json']!,
          _categoriesJsonMeta,
        ),
      );
    }
    if (data.containsKey('license')) {
      context.handle(
        _licenseMeta,
        license.isAcceptableOrUnknown(data['license']!, _licenseMeta),
      );
    }
    if (data.containsKey('website')) {
      context.handle(
        _websiteMeta,
        website.isAcceptableOrUnknown(data['website']!, _websiteMeta),
      );
    }
    if (data.containsKey('source_code')) {
      context.handle(
        _sourceCodeMeta,
        sourceCode.isAcceptableOrUnknown(data['source_code']!, _sourceCodeMeta),
      );
    }
    if (data.containsKey('issue_tracker')) {
      context.handle(
        _issueTrackerMeta,
        issueTracker.isAcceptableOrUnknown(
          data['issue_tracker']!,
          _issueTrackerMeta,
        ),
      );
    }
    if (data.containsKey('changelog')) {
      context.handle(
        _changelogMeta,
        changelog.isAcceptableOrUnknown(data['changelog']!, _changelogMeta),
      );
    }
    if (data.containsKey('donate_url')) {
      context.handle(
        _donateUrlMeta,
        donateUrl.isAcceptableOrUnknown(data['donate_url']!, _donateUrlMeta),
      );
    }
    if (data.containsKey('icon_url')) {
      context.handle(
        _iconUrlMeta,
        iconUrl.isAcceptableOrUnknown(data['icon_url']!, _iconUrlMeta),
      );
    }
    if (data.containsKey('screenshots_json')) {
      context.handle(
        _screenshotsJsonMeta,
        screenshotsJson.isAcceptableOrUnknown(
          data['screenshots_json']!,
          _screenshotsJsonMeta,
        ),
      );
    }
    if (data.containsKey('anti_features_json')) {
      context.handle(
        _antiFeaturesJsonMeta,
        antiFeaturesJson.isAcceptableOrUnknown(
          data['anti_features_json']!,
          _antiFeaturesJsonMeta,
        ),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    if (data.containsKey('last_updated_at')) {
      context.handle(
        _lastUpdatedAtMeta,
        lastUpdatedAt.isAcceptableOrUnknown(
          data['last_updated_at']!,
          _lastUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('latest_version_name')) {
      context.handle(
        _latestVersionNameMeta,
        latestVersionName.isAcceptableOrUnknown(
          data['latest_version_name']!,
          _latestVersionNameMeta,
        ),
      );
    }
    if (data.containsKey('latest_version_code')) {
      context.handle(
        _latestVersionCodeMeta,
        latestVersionCode.isAcceptableOrUnknown(
          data['latest_version_code']!,
          _latestVersionCodeMeta,
        ),
      );
    }
    if (data.containsKey('latest_size_bytes')) {
      context.handle(
        _latestSizeBytesMeta,
        latestSizeBytes.isAcceptableOrUnknown(
          data['latest_size_bytes']!,
          _latestSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('min_sdk_version')) {
      context.handle(
        _minSdkVersionMeta,
        minSdkVersion.isAcceptableOrUnknown(
          data['min_sdk_version']!,
          _minSdkVersionMeta,
        ),
      );
    }
    if (data.containsKey('permissions_json')) {
      context.handle(
        _permissionsJsonMeta,
        permissionsJson.isAcceptableOrUnknown(
          data['permissions_json']!,
          _permissionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('suggested_version_code')) {
      context.handle(
        _suggestedVersionCodeMeta,
        suggestedVersionCode.isAcceptableOrUnknown(
          data['suggested_version_code']!,
          _suggestedVersionCodeMeta,
        ),
      );
    }
    if (data.containsKey('is_featured')) {
      context.handle(
        _isFeaturedMeta,
        isFeatured.isAcceptableOrUnknown(data['is_featured']!, _isFeaturedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {repoId, packageName};
  @override
  App map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return App(
      repoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repo_id'],
      )!,
      repoName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repo_name'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      developer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}developer'],
      )!,
      categoriesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categories_json'],
      )!,
      license: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license'],
      )!,
      website: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website'],
      ),
      sourceCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_code'],
      ),
      issueTracker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}issue_tracker'],
      ),
      changelog: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}changelog'],
      ),
      donateUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}donate_url'],
      ),
      iconUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_url'],
      ),
      screenshotsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}screenshots_json'],
      )!,
      antiFeaturesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anti_features_json'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}added_at'],
      )!,
      lastUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_updated_at'],
      )!,
      latestVersionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}latest_version_name'],
      )!,
      latestVersionCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}latest_version_code'],
      )!,
      latestSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}latest_size_bytes'],
      )!,
      minSdkVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_sdk_version'],
      )!,
      permissionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}permissions_json'],
      )!,
      suggestedVersionCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}suggested_version_code'],
      )!,
      isFeatured: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_featured'],
      )!,
    );
  }

  @override
  $AppsTable createAlias(String alias) {
    return $AppsTable(attachedDatabase, alias);
  }
}

class App extends DataClass implements Insertable<App> {
  final String repoId;
  final String repoName;
  final String packageName;
  final String name;
  final String summary;
  final String description;
  final String developer;
  final String categoriesJson;
  final String license;
  final String? website;
  final String? sourceCode;
  final String? issueTracker;
  final String? changelog;
  final String? donateUrl;
  final String? iconUrl;
  final String screenshotsJson;
  final String antiFeaturesJson;
  final int addedAt;
  final int lastUpdatedAt;
  final String latestVersionName;
  final int latestVersionCode;
  final int latestSizeBytes;
  final int minSdkVersion;
  final String permissionsJson;
  final int suggestedVersionCode;
  final bool isFeatured;
  const App({
    required this.repoId,
    required this.repoName,
    required this.packageName,
    required this.name,
    required this.summary,
    required this.description,
    required this.developer,
    required this.categoriesJson,
    required this.license,
    this.website,
    this.sourceCode,
    this.issueTracker,
    this.changelog,
    this.donateUrl,
    this.iconUrl,
    required this.screenshotsJson,
    required this.antiFeaturesJson,
    required this.addedAt,
    required this.lastUpdatedAt,
    required this.latestVersionName,
    required this.latestVersionCode,
    required this.latestSizeBytes,
    required this.minSdkVersion,
    required this.permissionsJson,
    required this.suggestedVersionCode,
    required this.isFeatured,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['repo_id'] = Variable<String>(repoId);
    map['repo_name'] = Variable<String>(repoName);
    map['package_name'] = Variable<String>(packageName);
    map['name'] = Variable<String>(name);
    map['summary'] = Variable<String>(summary);
    map['description'] = Variable<String>(description);
    map['developer'] = Variable<String>(developer);
    map['categories_json'] = Variable<String>(categoriesJson);
    map['license'] = Variable<String>(license);
    if (!nullToAbsent || website != null) {
      map['website'] = Variable<String>(website);
    }
    if (!nullToAbsent || sourceCode != null) {
      map['source_code'] = Variable<String>(sourceCode);
    }
    if (!nullToAbsent || issueTracker != null) {
      map['issue_tracker'] = Variable<String>(issueTracker);
    }
    if (!nullToAbsent || changelog != null) {
      map['changelog'] = Variable<String>(changelog);
    }
    if (!nullToAbsent || donateUrl != null) {
      map['donate_url'] = Variable<String>(donateUrl);
    }
    if (!nullToAbsent || iconUrl != null) {
      map['icon_url'] = Variable<String>(iconUrl);
    }
    map['screenshots_json'] = Variable<String>(screenshotsJson);
    map['anti_features_json'] = Variable<String>(antiFeaturesJson);
    map['added_at'] = Variable<int>(addedAt);
    map['last_updated_at'] = Variable<int>(lastUpdatedAt);
    map['latest_version_name'] = Variable<String>(latestVersionName);
    map['latest_version_code'] = Variable<int>(latestVersionCode);
    map['latest_size_bytes'] = Variable<int>(latestSizeBytes);
    map['min_sdk_version'] = Variable<int>(minSdkVersion);
    map['permissions_json'] = Variable<String>(permissionsJson);
    map['suggested_version_code'] = Variable<int>(suggestedVersionCode);
    map['is_featured'] = Variable<bool>(isFeatured);
    return map;
  }

  AppsCompanion toCompanion(bool nullToAbsent) {
    return AppsCompanion(
      repoId: Value(repoId),
      repoName: Value(repoName),
      packageName: Value(packageName),
      name: Value(name),
      summary: Value(summary),
      description: Value(description),
      developer: Value(developer),
      categoriesJson: Value(categoriesJson),
      license: Value(license),
      website: website == null && nullToAbsent
          ? const Value.absent()
          : Value(website),
      sourceCode: sourceCode == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceCode),
      issueTracker: issueTracker == null && nullToAbsent
          ? const Value.absent()
          : Value(issueTracker),
      changelog: changelog == null && nullToAbsent
          ? const Value.absent()
          : Value(changelog),
      donateUrl: donateUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(donateUrl),
      iconUrl: iconUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(iconUrl),
      screenshotsJson: Value(screenshotsJson),
      antiFeaturesJson: Value(antiFeaturesJson),
      addedAt: Value(addedAt),
      lastUpdatedAt: Value(lastUpdatedAt),
      latestVersionName: Value(latestVersionName),
      latestVersionCode: Value(latestVersionCode),
      latestSizeBytes: Value(latestSizeBytes),
      minSdkVersion: Value(minSdkVersion),
      permissionsJson: Value(permissionsJson),
      suggestedVersionCode: Value(suggestedVersionCode),
      isFeatured: Value(isFeatured),
    );
  }

  factory App.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return App(
      repoId: serializer.fromJson<String>(json['repoId']),
      repoName: serializer.fromJson<String>(json['repoName']),
      packageName: serializer.fromJson<String>(json['packageName']),
      name: serializer.fromJson<String>(json['name']),
      summary: serializer.fromJson<String>(json['summary']),
      description: serializer.fromJson<String>(json['description']),
      developer: serializer.fromJson<String>(json['developer']),
      categoriesJson: serializer.fromJson<String>(json['categoriesJson']),
      license: serializer.fromJson<String>(json['license']),
      website: serializer.fromJson<String?>(json['website']),
      sourceCode: serializer.fromJson<String?>(json['sourceCode']),
      issueTracker: serializer.fromJson<String?>(json['issueTracker']),
      changelog: serializer.fromJson<String?>(json['changelog']),
      donateUrl: serializer.fromJson<String?>(json['donateUrl']),
      iconUrl: serializer.fromJson<String?>(json['iconUrl']),
      screenshotsJson: serializer.fromJson<String>(json['screenshotsJson']),
      antiFeaturesJson: serializer.fromJson<String>(json['antiFeaturesJson']),
      addedAt: serializer.fromJson<int>(json['addedAt']),
      lastUpdatedAt: serializer.fromJson<int>(json['lastUpdatedAt']),
      latestVersionName: serializer.fromJson<String>(json['latestVersionName']),
      latestVersionCode: serializer.fromJson<int>(json['latestVersionCode']),
      latestSizeBytes: serializer.fromJson<int>(json['latestSizeBytes']),
      minSdkVersion: serializer.fromJson<int>(json['minSdkVersion']),
      permissionsJson: serializer.fromJson<String>(json['permissionsJson']),
      suggestedVersionCode: serializer.fromJson<int>(
        json['suggestedVersionCode'],
      ),
      isFeatured: serializer.fromJson<bool>(json['isFeatured']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'repoId': serializer.toJson<String>(repoId),
      'repoName': serializer.toJson<String>(repoName),
      'packageName': serializer.toJson<String>(packageName),
      'name': serializer.toJson<String>(name),
      'summary': serializer.toJson<String>(summary),
      'description': serializer.toJson<String>(description),
      'developer': serializer.toJson<String>(developer),
      'categoriesJson': serializer.toJson<String>(categoriesJson),
      'license': serializer.toJson<String>(license),
      'website': serializer.toJson<String?>(website),
      'sourceCode': serializer.toJson<String?>(sourceCode),
      'issueTracker': serializer.toJson<String?>(issueTracker),
      'changelog': serializer.toJson<String?>(changelog),
      'donateUrl': serializer.toJson<String?>(donateUrl),
      'iconUrl': serializer.toJson<String?>(iconUrl),
      'screenshotsJson': serializer.toJson<String>(screenshotsJson),
      'antiFeaturesJson': serializer.toJson<String>(antiFeaturesJson),
      'addedAt': serializer.toJson<int>(addedAt),
      'lastUpdatedAt': serializer.toJson<int>(lastUpdatedAt),
      'latestVersionName': serializer.toJson<String>(latestVersionName),
      'latestVersionCode': serializer.toJson<int>(latestVersionCode),
      'latestSizeBytes': serializer.toJson<int>(latestSizeBytes),
      'minSdkVersion': serializer.toJson<int>(minSdkVersion),
      'permissionsJson': serializer.toJson<String>(permissionsJson),
      'suggestedVersionCode': serializer.toJson<int>(suggestedVersionCode),
      'isFeatured': serializer.toJson<bool>(isFeatured),
    };
  }

  App copyWith({
    String? repoId,
    String? repoName,
    String? packageName,
    String? name,
    String? summary,
    String? description,
    String? developer,
    String? categoriesJson,
    String? license,
    Value<String?> website = const Value.absent(),
    Value<String?> sourceCode = const Value.absent(),
    Value<String?> issueTracker = const Value.absent(),
    Value<String?> changelog = const Value.absent(),
    Value<String?> donateUrl = const Value.absent(),
    Value<String?> iconUrl = const Value.absent(),
    String? screenshotsJson,
    String? antiFeaturesJson,
    int? addedAt,
    int? lastUpdatedAt,
    String? latestVersionName,
    int? latestVersionCode,
    int? latestSizeBytes,
    int? minSdkVersion,
    String? permissionsJson,
    int? suggestedVersionCode,
    bool? isFeatured,
  }) => App(
    repoId: repoId ?? this.repoId,
    repoName: repoName ?? this.repoName,
    packageName: packageName ?? this.packageName,
    name: name ?? this.name,
    summary: summary ?? this.summary,
    description: description ?? this.description,
    developer: developer ?? this.developer,
    categoriesJson: categoriesJson ?? this.categoriesJson,
    license: license ?? this.license,
    website: website.present ? website.value : this.website,
    sourceCode: sourceCode.present ? sourceCode.value : this.sourceCode,
    issueTracker: issueTracker.present ? issueTracker.value : this.issueTracker,
    changelog: changelog.present ? changelog.value : this.changelog,
    donateUrl: donateUrl.present ? donateUrl.value : this.donateUrl,
    iconUrl: iconUrl.present ? iconUrl.value : this.iconUrl,
    screenshotsJson: screenshotsJson ?? this.screenshotsJson,
    antiFeaturesJson: antiFeaturesJson ?? this.antiFeaturesJson,
    addedAt: addedAt ?? this.addedAt,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
    latestVersionName: latestVersionName ?? this.latestVersionName,
    latestVersionCode: latestVersionCode ?? this.latestVersionCode,
    latestSizeBytes: latestSizeBytes ?? this.latestSizeBytes,
    minSdkVersion: minSdkVersion ?? this.minSdkVersion,
    permissionsJson: permissionsJson ?? this.permissionsJson,
    suggestedVersionCode: suggestedVersionCode ?? this.suggestedVersionCode,
    isFeatured: isFeatured ?? this.isFeatured,
  );
  App copyWithCompanion(AppsCompanion data) {
    return App(
      repoId: data.repoId.present ? data.repoId.value : this.repoId,
      repoName: data.repoName.present ? data.repoName.value : this.repoName,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      name: data.name.present ? data.name.value : this.name,
      summary: data.summary.present ? data.summary.value : this.summary,
      description: data.description.present
          ? data.description.value
          : this.description,
      developer: data.developer.present ? data.developer.value : this.developer,
      categoriesJson: data.categoriesJson.present
          ? data.categoriesJson.value
          : this.categoriesJson,
      license: data.license.present ? data.license.value : this.license,
      website: data.website.present ? data.website.value : this.website,
      sourceCode: data.sourceCode.present
          ? data.sourceCode.value
          : this.sourceCode,
      issueTracker: data.issueTracker.present
          ? data.issueTracker.value
          : this.issueTracker,
      changelog: data.changelog.present ? data.changelog.value : this.changelog,
      donateUrl: data.donateUrl.present ? data.donateUrl.value : this.donateUrl,
      iconUrl: data.iconUrl.present ? data.iconUrl.value : this.iconUrl,
      screenshotsJson: data.screenshotsJson.present
          ? data.screenshotsJson.value
          : this.screenshotsJson,
      antiFeaturesJson: data.antiFeaturesJson.present
          ? data.antiFeaturesJson.value
          : this.antiFeaturesJson,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
      latestVersionName: data.latestVersionName.present
          ? data.latestVersionName.value
          : this.latestVersionName,
      latestVersionCode: data.latestVersionCode.present
          ? data.latestVersionCode.value
          : this.latestVersionCode,
      latestSizeBytes: data.latestSizeBytes.present
          ? data.latestSizeBytes.value
          : this.latestSizeBytes,
      minSdkVersion: data.minSdkVersion.present
          ? data.minSdkVersion.value
          : this.minSdkVersion,
      permissionsJson: data.permissionsJson.present
          ? data.permissionsJson.value
          : this.permissionsJson,
      suggestedVersionCode: data.suggestedVersionCode.present
          ? data.suggestedVersionCode.value
          : this.suggestedVersionCode,
      isFeatured: data.isFeatured.present
          ? data.isFeatured.value
          : this.isFeatured,
    );
  }

  @override
  String toString() {
    return (StringBuffer('App(')
          ..write('repoId: $repoId, ')
          ..write('repoName: $repoName, ')
          ..write('packageName: $packageName, ')
          ..write('name: $name, ')
          ..write('summary: $summary, ')
          ..write('description: $description, ')
          ..write('developer: $developer, ')
          ..write('categoriesJson: $categoriesJson, ')
          ..write('license: $license, ')
          ..write('website: $website, ')
          ..write('sourceCode: $sourceCode, ')
          ..write('issueTracker: $issueTracker, ')
          ..write('changelog: $changelog, ')
          ..write('donateUrl: $donateUrl, ')
          ..write('iconUrl: $iconUrl, ')
          ..write('screenshotsJson: $screenshotsJson, ')
          ..write('antiFeaturesJson: $antiFeaturesJson, ')
          ..write('addedAt: $addedAt, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('latestVersionName: $latestVersionName, ')
          ..write('latestVersionCode: $latestVersionCode, ')
          ..write('latestSizeBytes: $latestSizeBytes, ')
          ..write('minSdkVersion: $minSdkVersion, ')
          ..write('permissionsJson: $permissionsJson, ')
          ..write('suggestedVersionCode: $suggestedVersionCode, ')
          ..write('isFeatured: $isFeatured')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    repoId,
    repoName,
    packageName,
    name,
    summary,
    description,
    developer,
    categoriesJson,
    license,
    website,
    sourceCode,
    issueTracker,
    changelog,
    donateUrl,
    iconUrl,
    screenshotsJson,
    antiFeaturesJson,
    addedAt,
    lastUpdatedAt,
    latestVersionName,
    latestVersionCode,
    latestSizeBytes,
    minSdkVersion,
    permissionsJson,
    suggestedVersionCode,
    isFeatured,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is App &&
          other.repoId == this.repoId &&
          other.repoName == this.repoName &&
          other.packageName == this.packageName &&
          other.name == this.name &&
          other.summary == this.summary &&
          other.description == this.description &&
          other.developer == this.developer &&
          other.categoriesJson == this.categoriesJson &&
          other.license == this.license &&
          other.website == this.website &&
          other.sourceCode == this.sourceCode &&
          other.issueTracker == this.issueTracker &&
          other.changelog == this.changelog &&
          other.donateUrl == this.donateUrl &&
          other.iconUrl == this.iconUrl &&
          other.screenshotsJson == this.screenshotsJson &&
          other.antiFeaturesJson == this.antiFeaturesJson &&
          other.addedAt == this.addedAt &&
          other.lastUpdatedAt == this.lastUpdatedAt &&
          other.latestVersionName == this.latestVersionName &&
          other.latestVersionCode == this.latestVersionCode &&
          other.latestSizeBytes == this.latestSizeBytes &&
          other.minSdkVersion == this.minSdkVersion &&
          other.permissionsJson == this.permissionsJson &&
          other.suggestedVersionCode == this.suggestedVersionCode &&
          other.isFeatured == this.isFeatured);
}

class AppsCompanion extends UpdateCompanion<App> {
  final Value<String> repoId;
  final Value<String> repoName;
  final Value<String> packageName;
  final Value<String> name;
  final Value<String> summary;
  final Value<String> description;
  final Value<String> developer;
  final Value<String> categoriesJson;
  final Value<String> license;
  final Value<String?> website;
  final Value<String?> sourceCode;
  final Value<String?> issueTracker;
  final Value<String?> changelog;
  final Value<String?> donateUrl;
  final Value<String?> iconUrl;
  final Value<String> screenshotsJson;
  final Value<String> antiFeaturesJson;
  final Value<int> addedAt;
  final Value<int> lastUpdatedAt;
  final Value<String> latestVersionName;
  final Value<int> latestVersionCode;
  final Value<int> latestSizeBytes;
  final Value<int> minSdkVersion;
  final Value<String> permissionsJson;
  final Value<int> suggestedVersionCode;
  final Value<bool> isFeatured;
  final Value<int> rowid;
  const AppsCompanion({
    this.repoId = const Value.absent(),
    this.repoName = const Value.absent(),
    this.packageName = const Value.absent(),
    this.name = const Value.absent(),
    this.summary = const Value.absent(),
    this.description = const Value.absent(),
    this.developer = const Value.absent(),
    this.categoriesJson = const Value.absent(),
    this.license = const Value.absent(),
    this.website = const Value.absent(),
    this.sourceCode = const Value.absent(),
    this.issueTracker = const Value.absent(),
    this.changelog = const Value.absent(),
    this.donateUrl = const Value.absent(),
    this.iconUrl = const Value.absent(),
    this.screenshotsJson = const Value.absent(),
    this.antiFeaturesJson = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.latestVersionName = const Value.absent(),
    this.latestVersionCode = const Value.absent(),
    this.latestSizeBytes = const Value.absent(),
    this.minSdkVersion = const Value.absent(),
    this.permissionsJson = const Value.absent(),
    this.suggestedVersionCode = const Value.absent(),
    this.isFeatured = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppsCompanion.insert({
    required String repoId,
    required String repoName,
    required String packageName,
    required String name,
    this.summary = const Value.absent(),
    this.description = const Value.absent(),
    this.developer = const Value.absent(),
    this.categoriesJson = const Value.absent(),
    this.license = const Value.absent(),
    this.website = const Value.absent(),
    this.sourceCode = const Value.absent(),
    this.issueTracker = const Value.absent(),
    this.changelog = const Value.absent(),
    this.donateUrl = const Value.absent(),
    this.iconUrl = const Value.absent(),
    this.screenshotsJson = const Value.absent(),
    this.antiFeaturesJson = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.latestVersionName = const Value.absent(),
    this.latestVersionCode = const Value.absent(),
    this.latestSizeBytes = const Value.absent(),
    this.minSdkVersion = const Value.absent(),
    this.permissionsJson = const Value.absent(),
    this.suggestedVersionCode = const Value.absent(),
    this.isFeatured = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : repoId = Value(repoId),
       repoName = Value(repoName),
       packageName = Value(packageName),
       name = Value(name);
  static Insertable<App> custom({
    Expression<String>? repoId,
    Expression<String>? repoName,
    Expression<String>? packageName,
    Expression<String>? name,
    Expression<String>? summary,
    Expression<String>? description,
    Expression<String>? developer,
    Expression<String>? categoriesJson,
    Expression<String>? license,
    Expression<String>? website,
    Expression<String>? sourceCode,
    Expression<String>? issueTracker,
    Expression<String>? changelog,
    Expression<String>? donateUrl,
    Expression<String>? iconUrl,
    Expression<String>? screenshotsJson,
    Expression<String>? antiFeaturesJson,
    Expression<int>? addedAt,
    Expression<int>? lastUpdatedAt,
    Expression<String>? latestVersionName,
    Expression<int>? latestVersionCode,
    Expression<int>? latestSizeBytes,
    Expression<int>? minSdkVersion,
    Expression<String>? permissionsJson,
    Expression<int>? suggestedVersionCode,
    Expression<bool>? isFeatured,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (repoId != null) 'repo_id': repoId,
      if (repoName != null) 'repo_name': repoName,
      if (packageName != null) 'package_name': packageName,
      if (name != null) 'name': name,
      if (summary != null) 'summary': summary,
      if (description != null) 'description': description,
      if (developer != null) 'developer': developer,
      if (categoriesJson != null) 'categories_json': categoriesJson,
      if (license != null) 'license': license,
      if (website != null) 'website': website,
      if (sourceCode != null) 'source_code': sourceCode,
      if (issueTracker != null) 'issue_tracker': issueTracker,
      if (changelog != null) 'changelog': changelog,
      if (donateUrl != null) 'donate_url': donateUrl,
      if (iconUrl != null) 'icon_url': iconUrl,
      if (screenshotsJson != null) 'screenshots_json': screenshotsJson,
      if (antiFeaturesJson != null) 'anti_features_json': antiFeaturesJson,
      if (addedAt != null) 'added_at': addedAt,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (latestVersionName != null) 'latest_version_name': latestVersionName,
      if (latestVersionCode != null) 'latest_version_code': latestVersionCode,
      if (latestSizeBytes != null) 'latest_size_bytes': latestSizeBytes,
      if (minSdkVersion != null) 'min_sdk_version': minSdkVersion,
      if (permissionsJson != null) 'permissions_json': permissionsJson,
      if (suggestedVersionCode != null)
        'suggested_version_code': suggestedVersionCode,
      if (isFeatured != null) 'is_featured': isFeatured,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppsCompanion copyWith({
    Value<String>? repoId,
    Value<String>? repoName,
    Value<String>? packageName,
    Value<String>? name,
    Value<String>? summary,
    Value<String>? description,
    Value<String>? developer,
    Value<String>? categoriesJson,
    Value<String>? license,
    Value<String?>? website,
    Value<String?>? sourceCode,
    Value<String?>? issueTracker,
    Value<String?>? changelog,
    Value<String?>? donateUrl,
    Value<String?>? iconUrl,
    Value<String>? screenshotsJson,
    Value<String>? antiFeaturesJson,
    Value<int>? addedAt,
    Value<int>? lastUpdatedAt,
    Value<String>? latestVersionName,
    Value<int>? latestVersionCode,
    Value<int>? latestSizeBytes,
    Value<int>? minSdkVersion,
    Value<String>? permissionsJson,
    Value<int>? suggestedVersionCode,
    Value<bool>? isFeatured,
    Value<int>? rowid,
  }) {
    return AppsCompanion(
      repoId: repoId ?? this.repoId,
      repoName: repoName ?? this.repoName,
      packageName: packageName ?? this.packageName,
      name: name ?? this.name,
      summary: summary ?? this.summary,
      description: description ?? this.description,
      developer: developer ?? this.developer,
      categoriesJson: categoriesJson ?? this.categoriesJson,
      license: license ?? this.license,
      website: website ?? this.website,
      sourceCode: sourceCode ?? this.sourceCode,
      issueTracker: issueTracker ?? this.issueTracker,
      changelog: changelog ?? this.changelog,
      donateUrl: donateUrl ?? this.donateUrl,
      iconUrl: iconUrl ?? this.iconUrl,
      screenshotsJson: screenshotsJson ?? this.screenshotsJson,
      antiFeaturesJson: antiFeaturesJson ?? this.antiFeaturesJson,
      addedAt: addedAt ?? this.addedAt,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      latestVersionName: latestVersionName ?? this.latestVersionName,
      latestVersionCode: latestVersionCode ?? this.latestVersionCode,
      latestSizeBytes: latestSizeBytes ?? this.latestSizeBytes,
      minSdkVersion: minSdkVersion ?? this.minSdkVersion,
      permissionsJson: permissionsJson ?? this.permissionsJson,
      suggestedVersionCode: suggestedVersionCode ?? this.suggestedVersionCode,
      isFeatured: isFeatured ?? this.isFeatured,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (repoId.present) {
      map['repo_id'] = Variable<String>(repoId.value);
    }
    if (repoName.present) {
      map['repo_name'] = Variable<String>(repoName.value);
    }
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (developer.present) {
      map['developer'] = Variable<String>(developer.value);
    }
    if (categoriesJson.present) {
      map['categories_json'] = Variable<String>(categoriesJson.value);
    }
    if (license.present) {
      map['license'] = Variable<String>(license.value);
    }
    if (website.present) {
      map['website'] = Variable<String>(website.value);
    }
    if (sourceCode.present) {
      map['source_code'] = Variable<String>(sourceCode.value);
    }
    if (issueTracker.present) {
      map['issue_tracker'] = Variable<String>(issueTracker.value);
    }
    if (changelog.present) {
      map['changelog'] = Variable<String>(changelog.value);
    }
    if (donateUrl.present) {
      map['donate_url'] = Variable<String>(donateUrl.value);
    }
    if (iconUrl.present) {
      map['icon_url'] = Variable<String>(iconUrl.value);
    }
    if (screenshotsJson.present) {
      map['screenshots_json'] = Variable<String>(screenshotsJson.value);
    }
    if (antiFeaturesJson.present) {
      map['anti_features_json'] = Variable<String>(antiFeaturesJson.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<int>(addedAt.value);
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<int>(lastUpdatedAt.value);
    }
    if (latestVersionName.present) {
      map['latest_version_name'] = Variable<String>(latestVersionName.value);
    }
    if (latestVersionCode.present) {
      map['latest_version_code'] = Variable<int>(latestVersionCode.value);
    }
    if (latestSizeBytes.present) {
      map['latest_size_bytes'] = Variable<int>(latestSizeBytes.value);
    }
    if (minSdkVersion.present) {
      map['min_sdk_version'] = Variable<int>(minSdkVersion.value);
    }
    if (permissionsJson.present) {
      map['permissions_json'] = Variable<String>(permissionsJson.value);
    }
    if (suggestedVersionCode.present) {
      map['suggested_version_code'] = Variable<int>(suggestedVersionCode.value);
    }
    if (isFeatured.present) {
      map['is_featured'] = Variable<bool>(isFeatured.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppsCompanion(')
          ..write('repoId: $repoId, ')
          ..write('repoName: $repoName, ')
          ..write('packageName: $packageName, ')
          ..write('name: $name, ')
          ..write('summary: $summary, ')
          ..write('description: $description, ')
          ..write('developer: $developer, ')
          ..write('categoriesJson: $categoriesJson, ')
          ..write('license: $license, ')
          ..write('website: $website, ')
          ..write('sourceCode: $sourceCode, ')
          ..write('issueTracker: $issueTracker, ')
          ..write('changelog: $changelog, ')
          ..write('donateUrl: $donateUrl, ')
          ..write('iconUrl: $iconUrl, ')
          ..write('screenshotsJson: $screenshotsJson, ')
          ..write('antiFeaturesJson: $antiFeaturesJson, ')
          ..write('addedAt: $addedAt, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('latestVersionName: $latestVersionName, ')
          ..write('latestVersionCode: $latestVersionCode, ')
          ..write('latestSizeBytes: $latestSizeBytes, ')
          ..write('minSdkVersion: $minSdkVersion, ')
          ..write('permissionsJson: $permissionsJson, ')
          ..write('suggestedVersionCode: $suggestedVersionCode, ')
          ..write('isFeatured: $isFeatured, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppVersionsTable extends AppVersions
    with TableInfo<$AppVersionsTable, AppVersion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppVersionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _repoIdMeta = const VerificationMeta('repoId');
  @override
  late final GeneratedColumn<String> repoId = GeneratedColumn<String>(
    'repo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES repositories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionCodeMeta = const VerificationMeta(
    'versionCode',
  );
  @override
  late final GeneratedColumn<int> versionCode = GeneratedColumn<int>(
    'version_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionNameMeta = const VerificationMeta(
    'versionName',
  );
  @override
  late final GeneratedColumn<String> versionName = GeneratedColumn<String>(
    'version_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _apkNameMeta = const VerificationMeta(
    'apkName',
  );
  @override
  late final GeneratedColumn<String> apkName = GeneratedColumn<String>(
    'apk_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hashMeta = const VerificationMeta('hash');
  @override
  late final GeneratedColumn<String> hash = GeneratedColumn<String>(
    'hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hashTypeMeta = const VerificationMeta(
    'hashType',
  );
  @override
  late final GeneratedColumn<String> hashType = GeneratedColumn<String>(
    'hash_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('sha256'),
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _minSdkVersionMeta = const VerificationMeta(
    'minSdkVersion',
  );
  @override
  late final GeneratedColumn<int> minSdkVersion = GeneratedColumn<int>(
    'min_sdk_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _targetSdkVersionMeta = const VerificationMeta(
    'targetSdkVersion',
  );
  @override
  late final GeneratedColumn<int> targetSdkVersion = GeneratedColumn<int>(
    'target_sdk_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _permissionsJsonMeta = const VerificationMeta(
    'permissionsJson',
  );
  @override
  late final GeneratedColumn<String> permissionsJson = GeneratedColumn<String>(
    'permissions_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _nativeCodesJsonMeta = const VerificationMeta(
    'nativeCodesJson',
  );
  @override
  late final GeneratedColumn<String> nativeCodesJson = GeneratedColumn<String>(
    'native_codes_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<int> addedAt = GeneratedColumn<int>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _signerMeta = const VerificationMeta('signer');
  @override
  late final GeneratedColumn<String> signer = GeneratedColumn<String>(
    'signer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    repoId,
    packageName,
    versionCode,
    versionName,
    apkName,
    hash,
    hashType,
    sizeBytes,
    minSdkVersion,
    targetSdkVersion,
    permissionsJson,
    nativeCodesJson,
    addedAt,
    signer,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_versions';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppVersion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('repo_id')) {
      context.handle(
        _repoIdMeta,
        repoId.isAcceptableOrUnknown(data['repo_id']!, _repoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_repoIdMeta);
    }
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('version_code')) {
      context.handle(
        _versionCodeMeta,
        versionCode.isAcceptableOrUnknown(
          data['version_code']!,
          _versionCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_versionCodeMeta);
    }
    if (data.containsKey('version_name')) {
      context.handle(
        _versionNameMeta,
        versionName.isAcceptableOrUnknown(
          data['version_name']!,
          _versionNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_versionNameMeta);
    }
    if (data.containsKey('apk_name')) {
      context.handle(
        _apkNameMeta,
        apkName.isAcceptableOrUnknown(data['apk_name']!, _apkNameMeta),
      );
    } else if (isInserting) {
      context.missing(_apkNameMeta);
    }
    if (data.containsKey('hash')) {
      context.handle(
        _hashMeta,
        hash.isAcceptableOrUnknown(data['hash']!, _hashMeta),
      );
    } else if (isInserting) {
      context.missing(_hashMeta);
    }
    if (data.containsKey('hash_type')) {
      context.handle(
        _hashTypeMeta,
        hashType.isAcceptableOrUnknown(data['hash_type']!, _hashTypeMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('min_sdk_version')) {
      context.handle(
        _minSdkVersionMeta,
        minSdkVersion.isAcceptableOrUnknown(
          data['min_sdk_version']!,
          _minSdkVersionMeta,
        ),
      );
    }
    if (data.containsKey('target_sdk_version')) {
      context.handle(
        _targetSdkVersionMeta,
        targetSdkVersion.isAcceptableOrUnknown(
          data['target_sdk_version']!,
          _targetSdkVersionMeta,
        ),
      );
    }
    if (data.containsKey('permissions_json')) {
      context.handle(
        _permissionsJsonMeta,
        permissionsJson.isAcceptableOrUnknown(
          data['permissions_json']!,
          _permissionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('native_codes_json')) {
      context.handle(
        _nativeCodesJsonMeta,
        nativeCodesJson.isAcceptableOrUnknown(
          data['native_codes_json']!,
          _nativeCodesJsonMeta,
        ),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    if (data.containsKey('signer')) {
      context.handle(
        _signerMeta,
        signer.isAcceptableOrUnknown(data['signer']!, _signerMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {repoId, packageName, versionCode};
  @override
  AppVersion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppVersion(
      repoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repo_id'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      versionCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version_code'],
      )!,
      versionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version_name'],
      )!,
      apkName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}apk_name'],
      )!,
      hash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hash'],
      )!,
      hashType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hash_type'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      minSdkVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_sdk_version'],
      )!,
      targetSdkVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_sdk_version'],
      )!,
      permissionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}permissions_json'],
      )!,
      nativeCodesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}native_codes_json'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}added_at'],
      )!,
      signer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signer'],
      ),
    );
  }

  @override
  $AppVersionsTable createAlias(String alias) {
    return $AppVersionsTable(attachedDatabase, alias);
  }
}

class AppVersion extends DataClass implements Insertable<AppVersion> {
  final String repoId;
  final String packageName;
  final int versionCode;
  final String versionName;
  final String apkName;
  final String hash;
  final String hashType;
  final int sizeBytes;
  final int minSdkVersion;
  final int targetSdkVersion;
  final String permissionsJson;
  final String nativeCodesJson;
  final int addedAt;
  final String? signer;
  const AppVersion({
    required this.repoId,
    required this.packageName,
    required this.versionCode,
    required this.versionName,
    required this.apkName,
    required this.hash,
    required this.hashType,
    required this.sizeBytes,
    required this.minSdkVersion,
    required this.targetSdkVersion,
    required this.permissionsJson,
    required this.nativeCodesJson,
    required this.addedAt,
    this.signer,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['repo_id'] = Variable<String>(repoId);
    map['package_name'] = Variable<String>(packageName);
    map['version_code'] = Variable<int>(versionCode);
    map['version_name'] = Variable<String>(versionName);
    map['apk_name'] = Variable<String>(apkName);
    map['hash'] = Variable<String>(hash);
    map['hash_type'] = Variable<String>(hashType);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['min_sdk_version'] = Variable<int>(minSdkVersion);
    map['target_sdk_version'] = Variable<int>(targetSdkVersion);
    map['permissions_json'] = Variable<String>(permissionsJson);
    map['native_codes_json'] = Variable<String>(nativeCodesJson);
    map['added_at'] = Variable<int>(addedAt);
    if (!nullToAbsent || signer != null) {
      map['signer'] = Variable<String>(signer);
    }
    return map;
  }

  AppVersionsCompanion toCompanion(bool nullToAbsent) {
    return AppVersionsCompanion(
      repoId: Value(repoId),
      packageName: Value(packageName),
      versionCode: Value(versionCode),
      versionName: Value(versionName),
      apkName: Value(apkName),
      hash: Value(hash),
      hashType: Value(hashType),
      sizeBytes: Value(sizeBytes),
      minSdkVersion: Value(minSdkVersion),
      targetSdkVersion: Value(targetSdkVersion),
      permissionsJson: Value(permissionsJson),
      nativeCodesJson: Value(nativeCodesJson),
      addedAt: Value(addedAt),
      signer: signer == null && nullToAbsent
          ? const Value.absent()
          : Value(signer),
    );
  }

  factory AppVersion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppVersion(
      repoId: serializer.fromJson<String>(json['repoId']),
      packageName: serializer.fromJson<String>(json['packageName']),
      versionCode: serializer.fromJson<int>(json['versionCode']),
      versionName: serializer.fromJson<String>(json['versionName']),
      apkName: serializer.fromJson<String>(json['apkName']),
      hash: serializer.fromJson<String>(json['hash']),
      hashType: serializer.fromJson<String>(json['hashType']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      minSdkVersion: serializer.fromJson<int>(json['minSdkVersion']),
      targetSdkVersion: serializer.fromJson<int>(json['targetSdkVersion']),
      permissionsJson: serializer.fromJson<String>(json['permissionsJson']),
      nativeCodesJson: serializer.fromJson<String>(json['nativeCodesJson']),
      addedAt: serializer.fromJson<int>(json['addedAt']),
      signer: serializer.fromJson<String?>(json['signer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'repoId': serializer.toJson<String>(repoId),
      'packageName': serializer.toJson<String>(packageName),
      'versionCode': serializer.toJson<int>(versionCode),
      'versionName': serializer.toJson<String>(versionName),
      'apkName': serializer.toJson<String>(apkName),
      'hash': serializer.toJson<String>(hash),
      'hashType': serializer.toJson<String>(hashType),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'minSdkVersion': serializer.toJson<int>(minSdkVersion),
      'targetSdkVersion': serializer.toJson<int>(targetSdkVersion),
      'permissionsJson': serializer.toJson<String>(permissionsJson),
      'nativeCodesJson': serializer.toJson<String>(nativeCodesJson),
      'addedAt': serializer.toJson<int>(addedAt),
      'signer': serializer.toJson<String?>(signer),
    };
  }

  AppVersion copyWith({
    String? repoId,
    String? packageName,
    int? versionCode,
    String? versionName,
    String? apkName,
    String? hash,
    String? hashType,
    int? sizeBytes,
    int? minSdkVersion,
    int? targetSdkVersion,
    String? permissionsJson,
    String? nativeCodesJson,
    int? addedAt,
    Value<String?> signer = const Value.absent(),
  }) => AppVersion(
    repoId: repoId ?? this.repoId,
    packageName: packageName ?? this.packageName,
    versionCode: versionCode ?? this.versionCode,
    versionName: versionName ?? this.versionName,
    apkName: apkName ?? this.apkName,
    hash: hash ?? this.hash,
    hashType: hashType ?? this.hashType,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    minSdkVersion: minSdkVersion ?? this.minSdkVersion,
    targetSdkVersion: targetSdkVersion ?? this.targetSdkVersion,
    permissionsJson: permissionsJson ?? this.permissionsJson,
    nativeCodesJson: nativeCodesJson ?? this.nativeCodesJson,
    addedAt: addedAt ?? this.addedAt,
    signer: signer.present ? signer.value : this.signer,
  );
  AppVersion copyWithCompanion(AppVersionsCompanion data) {
    return AppVersion(
      repoId: data.repoId.present ? data.repoId.value : this.repoId,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      versionCode: data.versionCode.present
          ? data.versionCode.value
          : this.versionCode,
      versionName: data.versionName.present
          ? data.versionName.value
          : this.versionName,
      apkName: data.apkName.present ? data.apkName.value : this.apkName,
      hash: data.hash.present ? data.hash.value : this.hash,
      hashType: data.hashType.present ? data.hashType.value : this.hashType,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      minSdkVersion: data.minSdkVersion.present
          ? data.minSdkVersion.value
          : this.minSdkVersion,
      targetSdkVersion: data.targetSdkVersion.present
          ? data.targetSdkVersion.value
          : this.targetSdkVersion,
      permissionsJson: data.permissionsJson.present
          ? data.permissionsJson.value
          : this.permissionsJson,
      nativeCodesJson: data.nativeCodesJson.present
          ? data.nativeCodesJson.value
          : this.nativeCodesJson,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      signer: data.signer.present ? data.signer.value : this.signer,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppVersion(')
          ..write('repoId: $repoId, ')
          ..write('packageName: $packageName, ')
          ..write('versionCode: $versionCode, ')
          ..write('versionName: $versionName, ')
          ..write('apkName: $apkName, ')
          ..write('hash: $hash, ')
          ..write('hashType: $hashType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('minSdkVersion: $minSdkVersion, ')
          ..write('targetSdkVersion: $targetSdkVersion, ')
          ..write('permissionsJson: $permissionsJson, ')
          ..write('nativeCodesJson: $nativeCodesJson, ')
          ..write('addedAt: $addedAt, ')
          ..write('signer: $signer')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    repoId,
    packageName,
    versionCode,
    versionName,
    apkName,
    hash,
    hashType,
    sizeBytes,
    minSdkVersion,
    targetSdkVersion,
    permissionsJson,
    nativeCodesJson,
    addedAt,
    signer,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppVersion &&
          other.repoId == this.repoId &&
          other.packageName == this.packageName &&
          other.versionCode == this.versionCode &&
          other.versionName == this.versionName &&
          other.apkName == this.apkName &&
          other.hash == this.hash &&
          other.hashType == this.hashType &&
          other.sizeBytes == this.sizeBytes &&
          other.minSdkVersion == this.minSdkVersion &&
          other.targetSdkVersion == this.targetSdkVersion &&
          other.permissionsJson == this.permissionsJson &&
          other.nativeCodesJson == this.nativeCodesJson &&
          other.addedAt == this.addedAt &&
          other.signer == this.signer);
}

class AppVersionsCompanion extends UpdateCompanion<AppVersion> {
  final Value<String> repoId;
  final Value<String> packageName;
  final Value<int> versionCode;
  final Value<String> versionName;
  final Value<String> apkName;
  final Value<String> hash;
  final Value<String> hashType;
  final Value<int> sizeBytes;
  final Value<int> minSdkVersion;
  final Value<int> targetSdkVersion;
  final Value<String> permissionsJson;
  final Value<String> nativeCodesJson;
  final Value<int> addedAt;
  final Value<String?> signer;
  final Value<int> rowid;
  const AppVersionsCompanion({
    this.repoId = const Value.absent(),
    this.packageName = const Value.absent(),
    this.versionCode = const Value.absent(),
    this.versionName = const Value.absent(),
    this.apkName = const Value.absent(),
    this.hash = const Value.absent(),
    this.hashType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.minSdkVersion = const Value.absent(),
    this.targetSdkVersion = const Value.absent(),
    this.permissionsJson = const Value.absent(),
    this.nativeCodesJson = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.signer = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppVersionsCompanion.insert({
    required String repoId,
    required String packageName,
    required int versionCode,
    required String versionName,
    required String apkName,
    required String hash,
    this.hashType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.minSdkVersion = const Value.absent(),
    this.targetSdkVersion = const Value.absent(),
    this.permissionsJson = const Value.absent(),
    this.nativeCodesJson = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.signer = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : repoId = Value(repoId),
       packageName = Value(packageName),
       versionCode = Value(versionCode),
       versionName = Value(versionName),
       apkName = Value(apkName),
       hash = Value(hash);
  static Insertable<AppVersion> custom({
    Expression<String>? repoId,
    Expression<String>? packageName,
    Expression<int>? versionCode,
    Expression<String>? versionName,
    Expression<String>? apkName,
    Expression<String>? hash,
    Expression<String>? hashType,
    Expression<int>? sizeBytes,
    Expression<int>? minSdkVersion,
    Expression<int>? targetSdkVersion,
    Expression<String>? permissionsJson,
    Expression<String>? nativeCodesJson,
    Expression<int>? addedAt,
    Expression<String>? signer,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (repoId != null) 'repo_id': repoId,
      if (packageName != null) 'package_name': packageName,
      if (versionCode != null) 'version_code': versionCode,
      if (versionName != null) 'version_name': versionName,
      if (apkName != null) 'apk_name': apkName,
      if (hash != null) 'hash': hash,
      if (hashType != null) 'hash_type': hashType,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (minSdkVersion != null) 'min_sdk_version': minSdkVersion,
      if (targetSdkVersion != null) 'target_sdk_version': targetSdkVersion,
      if (permissionsJson != null) 'permissions_json': permissionsJson,
      if (nativeCodesJson != null) 'native_codes_json': nativeCodesJson,
      if (addedAt != null) 'added_at': addedAt,
      if (signer != null) 'signer': signer,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppVersionsCompanion copyWith({
    Value<String>? repoId,
    Value<String>? packageName,
    Value<int>? versionCode,
    Value<String>? versionName,
    Value<String>? apkName,
    Value<String>? hash,
    Value<String>? hashType,
    Value<int>? sizeBytes,
    Value<int>? minSdkVersion,
    Value<int>? targetSdkVersion,
    Value<String>? permissionsJson,
    Value<String>? nativeCodesJson,
    Value<int>? addedAt,
    Value<String?>? signer,
    Value<int>? rowid,
  }) {
    return AppVersionsCompanion(
      repoId: repoId ?? this.repoId,
      packageName: packageName ?? this.packageName,
      versionCode: versionCode ?? this.versionCode,
      versionName: versionName ?? this.versionName,
      apkName: apkName ?? this.apkName,
      hash: hash ?? this.hash,
      hashType: hashType ?? this.hashType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      minSdkVersion: minSdkVersion ?? this.minSdkVersion,
      targetSdkVersion: targetSdkVersion ?? this.targetSdkVersion,
      permissionsJson: permissionsJson ?? this.permissionsJson,
      nativeCodesJson: nativeCodesJson ?? this.nativeCodesJson,
      addedAt: addedAt ?? this.addedAt,
      signer: signer ?? this.signer,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (repoId.present) {
      map['repo_id'] = Variable<String>(repoId.value);
    }
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (versionCode.present) {
      map['version_code'] = Variable<int>(versionCode.value);
    }
    if (versionName.present) {
      map['version_name'] = Variable<String>(versionName.value);
    }
    if (apkName.present) {
      map['apk_name'] = Variable<String>(apkName.value);
    }
    if (hash.present) {
      map['hash'] = Variable<String>(hash.value);
    }
    if (hashType.present) {
      map['hash_type'] = Variable<String>(hashType.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (minSdkVersion.present) {
      map['min_sdk_version'] = Variable<int>(minSdkVersion.value);
    }
    if (targetSdkVersion.present) {
      map['target_sdk_version'] = Variable<int>(targetSdkVersion.value);
    }
    if (permissionsJson.present) {
      map['permissions_json'] = Variable<String>(permissionsJson.value);
    }
    if (nativeCodesJson.present) {
      map['native_codes_json'] = Variable<String>(nativeCodesJson.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<int>(addedAt.value);
    }
    if (signer.present) {
      map['signer'] = Variable<String>(signer.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppVersionsCompanion(')
          ..write('repoId: $repoId, ')
          ..write('packageName: $packageName, ')
          ..write('versionCode: $versionCode, ')
          ..write('versionName: $versionName, ')
          ..write('apkName: $apkName, ')
          ..write('hash: $hash, ')
          ..write('hashType: $hashType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('minSdkVersion: $minSdkVersion, ')
          ..write('targetSdkVersion: $targetSdkVersion, ')
          ..write('permissionsJson: $permissionsJson, ')
          ..write('nativeCodesJson: $nativeCodesJson, ')
          ..write('addedAt: $addedAt, ')
          ..write('signer: $signer, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DownloadsTable extends Downloads
    with TableInfo<$DownloadsTable, Download> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DownloadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repoIdMeta = const VerificationMeta('repoId');
  @override
  late final GeneratedColumn<String> repoId = GeneratedColumn<String>(
    'repo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appNameMeta = const VerificationMeta(
    'appName',
  );
  @override
  late final GeneratedColumn<String> appName = GeneratedColumn<String>(
    'app_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionNameMeta = const VerificationMeta(
    'versionName',
  );
  @override
  late final GeneratedColumn<String> versionName = GeneratedColumn<String>(
    'version_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionCodeMeta = const VerificationMeta(
    'versionCode',
  );
  @override
  late final GeneratedColumn<int> versionCode = GeneratedColumn<int>(
    'version_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _apkUrlMeta = const VerificationMeta('apkUrl');
  @override
  late final GeneratedColumn<String> apkUrl = GeneratedColumn<String>(
    'apk_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedSha256Meta = const VerificationMeta(
    'expectedSha256',
  );
  @override
  late final GeneratedColumn<String> expectedSha256 = GeneratedColumn<String>(
    'expected_sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedSizeBytesMeta = const VerificationMeta(
    'expectedSizeBytes',
  );
  @override
  late final GeneratedColumn<int> expectedSizeBytes = GeneratedColumn<int>(
    'expected_size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _progressMeta = const VerificationMeta(
    'progress',
  );
  @override
  late final GeneratedColumn<double> progress = GeneratedColumn<double>(
    'progress',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _downloadedBytesMeta = const VerificationMeta(
    'downloadedBytes',
  );
  @override
  late final GeneratedColumn<int> downloadedBytes = GeneratedColumn<int>(
    'downloaded_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _speedBytesPerSecMeta = const VerificationMeta(
    'speedBytesPerSec',
  );
  @override
  late final GeneratedColumn<double> speedBytesPerSec = GeneratedColumn<double>(
    'speed_bytes_per_sec',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _localFilePathMeta = const VerificationMeta(
    'localFilePath',
  );
  @override
  late final GeneratedColumn<String> localFilePath = GeneratedColumn<String>(
    'local_file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorMessageMeta = const VerificationMeta(
    'errorMessage',
  );
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconUrlMeta = const VerificationMeta(
    'iconUrl',
  );
  @override
  late final GeneratedColumn<String> iconUrl = GeneratedColumn<String>(
    'icon_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    repoId,
    packageName,
    appName,
    versionName,
    versionCode,
    apkUrl,
    expectedSha256,
    expectedSizeBytes,
    status,
    progress,
    downloadedBytes,
    speedBytesPerSec,
    localFilePath,
    errorMessage,
    iconUrl,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'downloads';
  @override
  VerificationContext validateIntegrity(
    Insertable<Download> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('repo_id')) {
      context.handle(
        _repoIdMeta,
        repoId.isAcceptableOrUnknown(data['repo_id']!, _repoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_repoIdMeta);
    }
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('app_name')) {
      context.handle(
        _appNameMeta,
        appName.isAcceptableOrUnknown(data['app_name']!, _appNameMeta),
      );
    } else if (isInserting) {
      context.missing(_appNameMeta);
    }
    if (data.containsKey('version_name')) {
      context.handle(
        _versionNameMeta,
        versionName.isAcceptableOrUnknown(
          data['version_name']!,
          _versionNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_versionNameMeta);
    }
    if (data.containsKey('version_code')) {
      context.handle(
        _versionCodeMeta,
        versionCode.isAcceptableOrUnknown(
          data['version_code']!,
          _versionCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_versionCodeMeta);
    }
    if (data.containsKey('apk_url')) {
      context.handle(
        _apkUrlMeta,
        apkUrl.isAcceptableOrUnknown(data['apk_url']!, _apkUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_apkUrlMeta);
    }
    if (data.containsKey('expected_sha256')) {
      context.handle(
        _expectedSha256Meta,
        expectedSha256.isAcceptableOrUnknown(
          data['expected_sha256']!,
          _expectedSha256Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedSha256Meta);
    }
    if (data.containsKey('expected_size_bytes')) {
      context.handle(
        _expectedSizeBytesMeta,
        expectedSizeBytes.isAcceptableOrUnknown(
          data['expected_size_bytes']!,
          _expectedSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('progress')) {
      context.handle(
        _progressMeta,
        progress.isAcceptableOrUnknown(data['progress']!, _progressMeta),
      );
    }
    if (data.containsKey('downloaded_bytes')) {
      context.handle(
        _downloadedBytesMeta,
        downloadedBytes.isAcceptableOrUnknown(
          data['downloaded_bytes']!,
          _downloadedBytesMeta,
        ),
      );
    }
    if (data.containsKey('speed_bytes_per_sec')) {
      context.handle(
        _speedBytesPerSecMeta,
        speedBytesPerSec.isAcceptableOrUnknown(
          data['speed_bytes_per_sec']!,
          _speedBytesPerSecMeta,
        ),
      );
    }
    if (data.containsKey('local_file_path')) {
      context.handle(
        _localFilePathMeta,
        localFilePath.isAcceptableOrUnknown(
          data['local_file_path']!,
          _localFilePathMeta,
        ),
      );
    }
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    if (data.containsKey('icon_url')) {
      context.handle(
        _iconUrlMeta,
        iconUrl.isAcceptableOrUnknown(data['icon_url']!, _iconUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Download map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Download(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      repoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repo_id'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      appName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app_name'],
      )!,
      versionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version_name'],
      )!,
      versionCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version_code'],
      )!,
      apkUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}apk_url'],
      )!,
      expectedSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expected_sha256'],
      )!,
      expectedSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_size_bytes'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      progress: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}progress'],
      )!,
      downloadedBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}downloaded_bytes'],
      )!,
      speedBytesPerSec: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speed_bytes_per_sec'],
      )!,
      localFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_file_path'],
      ),
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      iconUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DownloadsTable createAlias(String alias) {
    return $DownloadsTable(attachedDatabase, alias);
  }
}

class Download extends DataClass implements Insertable<Download> {
  final String id;
  final String repoId;
  final String packageName;
  final String appName;
  final String versionName;
  final int versionCode;
  final String apkUrl;
  final String expectedSha256;
  final int expectedSizeBytes;
  final String status;
  final double progress;
  final int downloadedBytes;
  final double speedBytesPerSec;
  final String? localFilePath;
  final String? errorMessage;
  final String? iconUrl;
  final int createdAt;
  final int updatedAt;
  const Download({
    required this.id,
    required this.repoId,
    required this.packageName,
    required this.appName,
    required this.versionName,
    required this.versionCode,
    required this.apkUrl,
    required this.expectedSha256,
    required this.expectedSizeBytes,
    required this.status,
    required this.progress,
    required this.downloadedBytes,
    required this.speedBytesPerSec,
    this.localFilePath,
    this.errorMessage,
    this.iconUrl,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['repo_id'] = Variable<String>(repoId);
    map['package_name'] = Variable<String>(packageName);
    map['app_name'] = Variable<String>(appName);
    map['version_name'] = Variable<String>(versionName);
    map['version_code'] = Variable<int>(versionCode);
    map['apk_url'] = Variable<String>(apkUrl);
    map['expected_sha256'] = Variable<String>(expectedSha256);
    map['expected_size_bytes'] = Variable<int>(expectedSizeBytes);
    map['status'] = Variable<String>(status);
    map['progress'] = Variable<double>(progress);
    map['downloaded_bytes'] = Variable<int>(downloadedBytes);
    map['speed_bytes_per_sec'] = Variable<double>(speedBytesPerSec);
    if (!nullToAbsent || localFilePath != null) {
      map['local_file_path'] = Variable<String>(localFilePath);
    }
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    if (!nullToAbsent || iconUrl != null) {
      map['icon_url'] = Variable<String>(iconUrl);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  DownloadsCompanion toCompanion(bool nullToAbsent) {
    return DownloadsCompanion(
      id: Value(id),
      repoId: Value(repoId),
      packageName: Value(packageName),
      appName: Value(appName),
      versionName: Value(versionName),
      versionCode: Value(versionCode),
      apkUrl: Value(apkUrl),
      expectedSha256: Value(expectedSha256),
      expectedSizeBytes: Value(expectedSizeBytes),
      status: Value(status),
      progress: Value(progress),
      downloadedBytes: Value(downloadedBytes),
      speedBytesPerSec: Value(speedBytesPerSec),
      localFilePath: localFilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(localFilePath),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      iconUrl: iconUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(iconUrl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Download.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Download(
      id: serializer.fromJson<String>(json['id']),
      repoId: serializer.fromJson<String>(json['repoId']),
      packageName: serializer.fromJson<String>(json['packageName']),
      appName: serializer.fromJson<String>(json['appName']),
      versionName: serializer.fromJson<String>(json['versionName']),
      versionCode: serializer.fromJson<int>(json['versionCode']),
      apkUrl: serializer.fromJson<String>(json['apkUrl']),
      expectedSha256: serializer.fromJson<String>(json['expectedSha256']),
      expectedSizeBytes: serializer.fromJson<int>(json['expectedSizeBytes']),
      status: serializer.fromJson<String>(json['status']),
      progress: serializer.fromJson<double>(json['progress']),
      downloadedBytes: serializer.fromJson<int>(json['downloadedBytes']),
      speedBytesPerSec: serializer.fromJson<double>(json['speedBytesPerSec']),
      localFilePath: serializer.fromJson<String?>(json['localFilePath']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      iconUrl: serializer.fromJson<String?>(json['iconUrl']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'repoId': serializer.toJson<String>(repoId),
      'packageName': serializer.toJson<String>(packageName),
      'appName': serializer.toJson<String>(appName),
      'versionName': serializer.toJson<String>(versionName),
      'versionCode': serializer.toJson<int>(versionCode),
      'apkUrl': serializer.toJson<String>(apkUrl),
      'expectedSha256': serializer.toJson<String>(expectedSha256),
      'expectedSizeBytes': serializer.toJson<int>(expectedSizeBytes),
      'status': serializer.toJson<String>(status),
      'progress': serializer.toJson<double>(progress),
      'downloadedBytes': serializer.toJson<int>(downloadedBytes),
      'speedBytesPerSec': serializer.toJson<double>(speedBytesPerSec),
      'localFilePath': serializer.toJson<String?>(localFilePath),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'iconUrl': serializer.toJson<String?>(iconUrl),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Download copyWith({
    String? id,
    String? repoId,
    String? packageName,
    String? appName,
    String? versionName,
    int? versionCode,
    String? apkUrl,
    String? expectedSha256,
    int? expectedSizeBytes,
    String? status,
    double? progress,
    int? downloadedBytes,
    double? speedBytesPerSec,
    Value<String?> localFilePath = const Value.absent(),
    Value<String?> errorMessage = const Value.absent(),
    Value<String?> iconUrl = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => Download(
    id: id ?? this.id,
    repoId: repoId ?? this.repoId,
    packageName: packageName ?? this.packageName,
    appName: appName ?? this.appName,
    versionName: versionName ?? this.versionName,
    versionCode: versionCode ?? this.versionCode,
    apkUrl: apkUrl ?? this.apkUrl,
    expectedSha256: expectedSha256 ?? this.expectedSha256,
    expectedSizeBytes: expectedSizeBytes ?? this.expectedSizeBytes,
    status: status ?? this.status,
    progress: progress ?? this.progress,
    downloadedBytes: downloadedBytes ?? this.downloadedBytes,
    speedBytesPerSec: speedBytesPerSec ?? this.speedBytesPerSec,
    localFilePath: localFilePath.present
        ? localFilePath.value
        : this.localFilePath,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    iconUrl: iconUrl.present ? iconUrl.value : this.iconUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Download copyWithCompanion(DownloadsCompanion data) {
    return Download(
      id: data.id.present ? data.id.value : this.id,
      repoId: data.repoId.present ? data.repoId.value : this.repoId,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      appName: data.appName.present ? data.appName.value : this.appName,
      versionName: data.versionName.present
          ? data.versionName.value
          : this.versionName,
      versionCode: data.versionCode.present
          ? data.versionCode.value
          : this.versionCode,
      apkUrl: data.apkUrl.present ? data.apkUrl.value : this.apkUrl,
      expectedSha256: data.expectedSha256.present
          ? data.expectedSha256.value
          : this.expectedSha256,
      expectedSizeBytes: data.expectedSizeBytes.present
          ? data.expectedSizeBytes.value
          : this.expectedSizeBytes,
      status: data.status.present ? data.status.value : this.status,
      progress: data.progress.present ? data.progress.value : this.progress,
      downloadedBytes: data.downloadedBytes.present
          ? data.downloadedBytes.value
          : this.downloadedBytes,
      speedBytesPerSec: data.speedBytesPerSec.present
          ? data.speedBytesPerSec.value
          : this.speedBytesPerSec,
      localFilePath: data.localFilePath.present
          ? data.localFilePath.value
          : this.localFilePath,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      iconUrl: data.iconUrl.present ? data.iconUrl.value : this.iconUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Download(')
          ..write('id: $id, ')
          ..write('repoId: $repoId, ')
          ..write('packageName: $packageName, ')
          ..write('appName: $appName, ')
          ..write('versionName: $versionName, ')
          ..write('versionCode: $versionCode, ')
          ..write('apkUrl: $apkUrl, ')
          ..write('expectedSha256: $expectedSha256, ')
          ..write('expectedSizeBytes: $expectedSizeBytes, ')
          ..write('status: $status, ')
          ..write('progress: $progress, ')
          ..write('downloadedBytes: $downloadedBytes, ')
          ..write('speedBytesPerSec: $speedBytesPerSec, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('iconUrl: $iconUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    repoId,
    packageName,
    appName,
    versionName,
    versionCode,
    apkUrl,
    expectedSha256,
    expectedSizeBytes,
    status,
    progress,
    downloadedBytes,
    speedBytesPerSec,
    localFilePath,
    errorMessage,
    iconUrl,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Download &&
          other.id == this.id &&
          other.repoId == this.repoId &&
          other.packageName == this.packageName &&
          other.appName == this.appName &&
          other.versionName == this.versionName &&
          other.versionCode == this.versionCode &&
          other.apkUrl == this.apkUrl &&
          other.expectedSha256 == this.expectedSha256 &&
          other.expectedSizeBytes == this.expectedSizeBytes &&
          other.status == this.status &&
          other.progress == this.progress &&
          other.downloadedBytes == this.downloadedBytes &&
          other.speedBytesPerSec == this.speedBytesPerSec &&
          other.localFilePath == this.localFilePath &&
          other.errorMessage == this.errorMessage &&
          other.iconUrl == this.iconUrl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DownloadsCompanion extends UpdateCompanion<Download> {
  final Value<String> id;
  final Value<String> repoId;
  final Value<String> packageName;
  final Value<String> appName;
  final Value<String> versionName;
  final Value<int> versionCode;
  final Value<String> apkUrl;
  final Value<String> expectedSha256;
  final Value<int> expectedSizeBytes;
  final Value<String> status;
  final Value<double> progress;
  final Value<int> downloadedBytes;
  final Value<double> speedBytesPerSec;
  final Value<String?> localFilePath;
  final Value<String?> errorMessage;
  final Value<String?> iconUrl;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const DownloadsCompanion({
    this.id = const Value.absent(),
    this.repoId = const Value.absent(),
    this.packageName = const Value.absent(),
    this.appName = const Value.absent(),
    this.versionName = const Value.absent(),
    this.versionCode = const Value.absent(),
    this.apkUrl = const Value.absent(),
    this.expectedSha256 = const Value.absent(),
    this.expectedSizeBytes = const Value.absent(),
    this.status = const Value.absent(),
    this.progress = const Value.absent(),
    this.downloadedBytes = const Value.absent(),
    this.speedBytesPerSec = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.iconUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DownloadsCompanion.insert({
    required String id,
    required String repoId,
    required String packageName,
    required String appName,
    required String versionName,
    required int versionCode,
    required String apkUrl,
    required String expectedSha256,
    this.expectedSizeBytes = const Value.absent(),
    required String status,
    this.progress = const Value.absent(),
    this.downloadedBytes = const Value.absent(),
    this.speedBytesPerSec = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.iconUrl = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       repoId = Value(repoId),
       packageName = Value(packageName),
       appName = Value(appName),
       versionName = Value(versionName),
       versionCode = Value(versionCode),
       apkUrl = Value(apkUrl),
       expectedSha256 = Value(expectedSha256),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Download> custom({
    Expression<String>? id,
    Expression<String>? repoId,
    Expression<String>? packageName,
    Expression<String>? appName,
    Expression<String>? versionName,
    Expression<int>? versionCode,
    Expression<String>? apkUrl,
    Expression<String>? expectedSha256,
    Expression<int>? expectedSizeBytes,
    Expression<String>? status,
    Expression<double>? progress,
    Expression<int>? downloadedBytes,
    Expression<double>? speedBytesPerSec,
    Expression<String>? localFilePath,
    Expression<String>? errorMessage,
    Expression<String>? iconUrl,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (repoId != null) 'repo_id': repoId,
      if (packageName != null) 'package_name': packageName,
      if (appName != null) 'app_name': appName,
      if (versionName != null) 'version_name': versionName,
      if (versionCode != null) 'version_code': versionCode,
      if (apkUrl != null) 'apk_url': apkUrl,
      if (expectedSha256 != null) 'expected_sha256': expectedSha256,
      if (expectedSizeBytes != null) 'expected_size_bytes': expectedSizeBytes,
      if (status != null) 'status': status,
      if (progress != null) 'progress': progress,
      if (downloadedBytes != null) 'downloaded_bytes': downloadedBytes,
      if (speedBytesPerSec != null) 'speed_bytes_per_sec': speedBytesPerSec,
      if (localFilePath != null) 'local_file_path': localFilePath,
      if (errorMessage != null) 'error_message': errorMessage,
      if (iconUrl != null) 'icon_url': iconUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DownloadsCompanion copyWith({
    Value<String>? id,
    Value<String>? repoId,
    Value<String>? packageName,
    Value<String>? appName,
    Value<String>? versionName,
    Value<int>? versionCode,
    Value<String>? apkUrl,
    Value<String>? expectedSha256,
    Value<int>? expectedSizeBytes,
    Value<String>? status,
    Value<double>? progress,
    Value<int>? downloadedBytes,
    Value<double>? speedBytesPerSec,
    Value<String?>? localFilePath,
    Value<String?>? errorMessage,
    Value<String?>? iconUrl,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return DownloadsCompanion(
      id: id ?? this.id,
      repoId: repoId ?? this.repoId,
      packageName: packageName ?? this.packageName,
      appName: appName ?? this.appName,
      versionName: versionName ?? this.versionName,
      versionCode: versionCode ?? this.versionCode,
      apkUrl: apkUrl ?? this.apkUrl,
      expectedSha256: expectedSha256 ?? this.expectedSha256,
      expectedSizeBytes: expectedSizeBytes ?? this.expectedSizeBytes,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      downloadedBytes: downloadedBytes ?? this.downloadedBytes,
      speedBytesPerSec: speedBytesPerSec ?? this.speedBytesPerSec,
      localFilePath: localFilePath ?? this.localFilePath,
      errorMessage: errorMessage ?? this.errorMessage,
      iconUrl: iconUrl ?? this.iconUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (repoId.present) {
      map['repo_id'] = Variable<String>(repoId.value);
    }
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (appName.present) {
      map['app_name'] = Variable<String>(appName.value);
    }
    if (versionName.present) {
      map['version_name'] = Variable<String>(versionName.value);
    }
    if (versionCode.present) {
      map['version_code'] = Variable<int>(versionCode.value);
    }
    if (apkUrl.present) {
      map['apk_url'] = Variable<String>(apkUrl.value);
    }
    if (expectedSha256.present) {
      map['expected_sha256'] = Variable<String>(expectedSha256.value);
    }
    if (expectedSizeBytes.present) {
      map['expected_size_bytes'] = Variable<int>(expectedSizeBytes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (progress.present) {
      map['progress'] = Variable<double>(progress.value);
    }
    if (downloadedBytes.present) {
      map['downloaded_bytes'] = Variable<int>(downloadedBytes.value);
    }
    if (speedBytesPerSec.present) {
      map['speed_bytes_per_sec'] = Variable<double>(speedBytesPerSec.value);
    }
    if (localFilePath.present) {
      map['local_file_path'] = Variable<String>(localFilePath.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (iconUrl.present) {
      map['icon_url'] = Variable<String>(iconUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DownloadsCompanion(')
          ..write('id: $id, ')
          ..write('repoId: $repoId, ')
          ..write('packageName: $packageName, ')
          ..write('appName: $appName, ')
          ..write('versionName: $versionName, ')
          ..write('versionCode: $versionCode, ')
          ..write('apkUrl: $apkUrl, ')
          ..write('expectedSha256: $expectedSha256, ')
          ..write('expectedSizeBytes: $expectedSizeBytes, ')
          ..write('status: $status, ')
          ..write('progress: $progress, ')
          ..write('downloadedBytes: $downloadedBytes, ')
          ..write('speedBytesPerSec: $speedBytesPerSec, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('iconUrl: $iconUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, Favorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<int> addedAt = GeneratedColumn<int>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [packageName, addedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<Favorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {packageName};
  @override
  Favorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Favorite(
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class Favorite extends DataClass implements Insertable<Favorite> {
  final String packageName;
  final int addedAt;
  const Favorite({required this.packageName, required this.addedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['package_name'] = Variable<String>(packageName);
    map['added_at'] = Variable<int>(addedAt);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      packageName: Value(packageName),
      addedAt: Value(addedAt),
    );
  }

  factory Favorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Favorite(
      packageName: serializer.fromJson<String>(json['packageName']),
      addedAt: serializer.fromJson<int>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'packageName': serializer.toJson<String>(packageName),
      'addedAt': serializer.toJson<int>(addedAt),
    };
  }

  Favorite copyWith({String? packageName, int? addedAt}) => Favorite(
    packageName: packageName ?? this.packageName,
    addedAt: addedAt ?? this.addedAt,
  );
  Favorite copyWithCompanion(FavoritesCompanion data) {
    return Favorite(
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Favorite(')
          ..write('packageName: $packageName, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(packageName, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Favorite &&
          other.packageName == this.packageName &&
          other.addedAt == this.addedAt);
}

class FavoritesCompanion extends UpdateCompanion<Favorite> {
  final Value<String> packageName;
  final Value<int> addedAt;
  final Value<int> rowid;
  const FavoritesCompanion({
    this.packageName = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoritesCompanion.insert({
    required String packageName,
    required int addedAt,
    this.rowid = const Value.absent(),
  }) : packageName = Value(packageName),
       addedAt = Value(addedAt);
  static Insertable<Favorite> custom({
    Expression<String>? packageName,
    Expression<int>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (packageName != null) 'package_name': packageName,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoritesCompanion copyWith({
    Value<String>? packageName,
    Value<int>? addedAt,
    Value<int>? rowid,
  }) {
    return FavoritesCompanion(
      packageName: packageName ?? this.packageName,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<int>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('packageName: $packageName, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IgnoredUpdatesTable extends IgnoredUpdates
    with TableInfo<$IgnoredUpdatesTable, IgnoredUpdate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IgnoredUpdatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ignoredVersionCodeMeta =
      const VerificationMeta('ignoredVersionCode');
  @override
  late final GeneratedColumn<int> ignoredVersionCode = GeneratedColumn<int>(
    'ignored_version_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ignoredAtMeta = const VerificationMeta(
    'ignoredAt',
  );
  @override
  late final GeneratedColumn<int> ignoredAt = GeneratedColumn<int>(
    'ignored_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    packageName,
    ignoredVersionCode,
    ignoredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ignored_updates';
  @override
  VerificationContext validateIntegrity(
    Insertable<IgnoredUpdate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('ignored_version_code')) {
      context.handle(
        _ignoredVersionCodeMeta,
        ignoredVersionCode.isAcceptableOrUnknown(
          data['ignored_version_code']!,
          _ignoredVersionCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ignoredVersionCodeMeta);
    }
    if (data.containsKey('ignored_at')) {
      context.handle(
        _ignoredAtMeta,
        ignoredAt.isAcceptableOrUnknown(data['ignored_at']!, _ignoredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_ignoredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {packageName};
  @override
  IgnoredUpdate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IgnoredUpdate(
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      ignoredVersionCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ignored_version_code'],
      )!,
      ignoredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ignored_at'],
      )!,
    );
  }

  @override
  $IgnoredUpdatesTable createAlias(String alias) {
    return $IgnoredUpdatesTable(attachedDatabase, alias);
  }
}

class IgnoredUpdate extends DataClass implements Insertable<IgnoredUpdate> {
  final String packageName;
  final int ignoredVersionCode;
  final int ignoredAt;
  const IgnoredUpdate({
    required this.packageName,
    required this.ignoredVersionCode,
    required this.ignoredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['package_name'] = Variable<String>(packageName);
    map['ignored_version_code'] = Variable<int>(ignoredVersionCode);
    map['ignored_at'] = Variable<int>(ignoredAt);
    return map;
  }

  IgnoredUpdatesCompanion toCompanion(bool nullToAbsent) {
    return IgnoredUpdatesCompanion(
      packageName: Value(packageName),
      ignoredVersionCode: Value(ignoredVersionCode),
      ignoredAt: Value(ignoredAt),
    );
  }

  factory IgnoredUpdate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IgnoredUpdate(
      packageName: serializer.fromJson<String>(json['packageName']),
      ignoredVersionCode: serializer.fromJson<int>(json['ignoredVersionCode']),
      ignoredAt: serializer.fromJson<int>(json['ignoredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'packageName': serializer.toJson<String>(packageName),
      'ignoredVersionCode': serializer.toJson<int>(ignoredVersionCode),
      'ignoredAt': serializer.toJson<int>(ignoredAt),
    };
  }

  IgnoredUpdate copyWith({
    String? packageName,
    int? ignoredVersionCode,
    int? ignoredAt,
  }) => IgnoredUpdate(
    packageName: packageName ?? this.packageName,
    ignoredVersionCode: ignoredVersionCode ?? this.ignoredVersionCode,
    ignoredAt: ignoredAt ?? this.ignoredAt,
  );
  IgnoredUpdate copyWithCompanion(IgnoredUpdatesCompanion data) {
    return IgnoredUpdate(
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      ignoredVersionCode: data.ignoredVersionCode.present
          ? data.ignoredVersionCode.value
          : this.ignoredVersionCode,
      ignoredAt: data.ignoredAt.present ? data.ignoredAt.value : this.ignoredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IgnoredUpdate(')
          ..write('packageName: $packageName, ')
          ..write('ignoredVersionCode: $ignoredVersionCode, ')
          ..write('ignoredAt: $ignoredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(packageName, ignoredVersionCode, ignoredAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IgnoredUpdate &&
          other.packageName == this.packageName &&
          other.ignoredVersionCode == this.ignoredVersionCode &&
          other.ignoredAt == this.ignoredAt);
}

class IgnoredUpdatesCompanion extends UpdateCompanion<IgnoredUpdate> {
  final Value<String> packageName;
  final Value<int> ignoredVersionCode;
  final Value<int> ignoredAt;
  final Value<int> rowid;
  const IgnoredUpdatesCompanion({
    this.packageName = const Value.absent(),
    this.ignoredVersionCode = const Value.absent(),
    this.ignoredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IgnoredUpdatesCompanion.insert({
    required String packageName,
    required int ignoredVersionCode,
    required int ignoredAt,
    this.rowid = const Value.absent(),
  }) : packageName = Value(packageName),
       ignoredVersionCode = Value(ignoredVersionCode),
       ignoredAt = Value(ignoredAt);
  static Insertable<IgnoredUpdate> custom({
    Expression<String>? packageName,
    Expression<int>? ignoredVersionCode,
    Expression<int>? ignoredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (packageName != null) 'package_name': packageName,
      if (ignoredVersionCode != null)
        'ignored_version_code': ignoredVersionCode,
      if (ignoredAt != null) 'ignored_at': ignoredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IgnoredUpdatesCompanion copyWith({
    Value<String>? packageName,
    Value<int>? ignoredVersionCode,
    Value<int>? ignoredAt,
    Value<int>? rowid,
  }) {
    return IgnoredUpdatesCompanion(
      packageName: packageName ?? this.packageName,
      ignoredVersionCode: ignoredVersionCode ?? this.ignoredVersionCode,
      ignoredAt: ignoredAt ?? this.ignoredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (ignoredVersionCode.present) {
      map['ignored_version_code'] = Variable<int>(ignoredVersionCode.value);
    }
    if (ignoredAt.present) {
      map['ignored_at'] = Variable<int>(ignoredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IgnoredUpdatesCompanion(')
          ..write('packageName: $packageName, ')
          ..write('ignoredVersionCode: $ignoredVersionCode, ')
          ..write('ignoredAt: $ignoredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SearchHistoryTable extends SearchHistory
    with TableInfo<$SearchHistoryTable, SearchHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SearchHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _queryMeta = const VerificationMeta('query');
  @override
  late final GeneratedColumn<String> query = GeneratedColumn<String>(
    'query',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _searchedAtMeta = const VerificationMeta(
    'searchedAt',
  );
  @override
  late final GeneratedColumn<int> searchedAt = GeneratedColumn<int>(
    'searched_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [query, searchedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'search_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<SearchHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('query')) {
      context.handle(
        _queryMeta,
        query.isAcceptableOrUnknown(data['query']!, _queryMeta),
      );
    } else if (isInserting) {
      context.missing(_queryMeta);
    }
    if (data.containsKey('searched_at')) {
      context.handle(
        _searchedAtMeta,
        searchedAt.isAcceptableOrUnknown(data['searched_at']!, _searchedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_searchedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {query};
  @override
  SearchHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SearchHistoryData(
      query: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query'],
      )!,
      searchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}searched_at'],
      )!,
    );
  }

  @override
  $SearchHistoryTable createAlias(String alias) {
    return $SearchHistoryTable(attachedDatabase, alias);
  }
}

class SearchHistoryData extends DataClass
    implements Insertable<SearchHistoryData> {
  final String query;
  final int searchedAt;
  const SearchHistoryData({required this.query, required this.searchedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['query'] = Variable<String>(query);
    map['searched_at'] = Variable<int>(searchedAt);
    return map;
  }

  SearchHistoryCompanion toCompanion(bool nullToAbsent) {
    return SearchHistoryCompanion(
      query: Value(query),
      searchedAt: Value(searchedAt),
    );
  }

  factory SearchHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SearchHistoryData(
      query: serializer.fromJson<String>(json['query']),
      searchedAt: serializer.fromJson<int>(json['searchedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'query': serializer.toJson<String>(query),
      'searchedAt': serializer.toJson<int>(searchedAt),
    };
  }

  SearchHistoryData copyWith({String? query, int? searchedAt}) =>
      SearchHistoryData(
        query: query ?? this.query,
        searchedAt: searchedAt ?? this.searchedAt,
      );
  SearchHistoryData copyWithCompanion(SearchHistoryCompanion data) {
    return SearchHistoryData(
      query: data.query.present ? data.query.value : this.query,
      searchedAt: data.searchedAt.present
          ? data.searchedAt.value
          : this.searchedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SearchHistoryData(')
          ..write('query: $query, ')
          ..write('searchedAt: $searchedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(query, searchedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SearchHistoryData &&
          other.query == this.query &&
          other.searchedAt == this.searchedAt);
}

class SearchHistoryCompanion extends UpdateCompanion<SearchHistoryData> {
  final Value<String> query;
  final Value<int> searchedAt;
  final Value<int> rowid;
  const SearchHistoryCompanion({
    this.query = const Value.absent(),
    this.searchedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SearchHistoryCompanion.insert({
    required String query,
    required int searchedAt,
    this.rowid = const Value.absent(),
  }) : query = Value(query),
       searchedAt = Value(searchedAt);
  static Insertable<SearchHistoryData> custom({
    Expression<String>? query,
    Expression<int>? searchedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (query != null) 'query': query,
      if (searchedAt != null) 'searched_at': searchedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SearchHistoryCompanion copyWith({
    Value<String>? query,
    Value<int>? searchedAt,
    Value<int>? rowid,
  }) {
    return SearchHistoryCompanion(
      query: query ?? this.query,
      searchedAt: searchedAt ?? this.searchedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (query.present) {
      map['query'] = Variable<String>(query.value);
    }
    if (searchedAt.present) {
      map['searched_at'] = Variable<int>(searchedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SearchHistoryCompanion(')
          ..write('query: $query, ')
          ..write('searchedAt: $searchedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RepositoriesTable repositories = $RepositoriesTable(this);
  late final $AppsTable apps = $AppsTable(this);
  late final $AppVersionsTable appVersions = $AppVersionsTable(this);
  late final $DownloadsTable downloads = $DownloadsTable(this);
  late final $FavoritesTable favorites = $FavoritesTable(this);
  late final $IgnoredUpdatesTable ignoredUpdates = $IgnoredUpdatesTable(this);
  late final $SearchHistoryTable searchHistory = $SearchHistoryTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    repositories,
    apps,
    appVersions,
    downloads,
    favorites,
    ignoredUpdates,
    searchHistory,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'repositories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('apps', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'repositories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('app_versions', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$RepositoriesTableCreateCompanionBuilder =
    RepositoriesCompanion Function({
      required String id,
      required String name,
      required String url,
      Value<String> description,
      Value<String?> fingerprint,
      Value<String?> verifiedFingerprint,
      Value<bool> enabled,
      Value<bool> isDefault,
      Value<int> priority,
      Value<int?> lastSyncedAt,
      Value<int?> repoTimestamp,
      Value<String> lastSyncStatus,
      Value<String?> lastSyncError,
      Value<String?> etag,
      Value<String?> lastModifiedHeader,
      Value<int> appCount,
      Value<String> indexFormat,
      Value<int> rowid,
    });
typedef $$RepositoriesTableUpdateCompanionBuilder =
    RepositoriesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> url,
      Value<String> description,
      Value<String?> fingerprint,
      Value<String?> verifiedFingerprint,
      Value<bool> enabled,
      Value<bool> isDefault,
      Value<int> priority,
      Value<int?> lastSyncedAt,
      Value<int?> repoTimestamp,
      Value<String> lastSyncStatus,
      Value<String?> lastSyncError,
      Value<String?> etag,
      Value<String?> lastModifiedHeader,
      Value<int> appCount,
      Value<String> indexFormat,
      Value<int> rowid,
    });

final class $$RepositoriesTableReferences
    extends BaseReferences<_$AppDatabase, $RepositoriesTable, Repository> {
  $$RepositoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AppsTable, List<App>> _appsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.apps,
    aliasName: 'repositories__id__apps__repo_id',
  );

  $$AppsTableProcessedTableManager get appsRefs {
    final manager = $$AppsTableTableManager(
      $_db,
      $_db.apps,
    ).filter((f) => f.repoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_appsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AppVersionsTable, List<AppVersion>>
  _appVersionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.appVersions,
    aliasName: 'repositories__id__app_versions__repo_id',
  );

  $$AppVersionsTableProcessedTableManager get appVersionsRefs {
    final manager = $$AppVersionsTableTableManager(
      $_db,
      $_db.appVersions,
    ).filter((f) => f.repoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_appVersionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RepositoriesTableFilterComposer
    extends Composer<_$AppDatabase, $RepositoriesTable> {
  $$RepositoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verifiedFingerprint => $composableBuilder(
    column: $table.verifiedFingerprint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repoTimestamp => $composableBuilder(
    column: $table.repoTimestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastSyncStatus => $composableBuilder(
    column: $table.lastSyncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastSyncError => $composableBuilder(
    column: $table.lastSyncError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastModifiedHeader => $composableBuilder(
    column: $table.lastModifiedHeader,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get appCount => $composableBuilder(
    column: $table.appCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get indexFormat => $composableBuilder(
    column: $table.indexFormat,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> appsRefs(
    Expression<bool> Function($$AppsTableFilterComposer f) f,
  ) {
    final $$AppsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.apps,
      getReferencedColumn: (t) => t.repoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppsTableFilterComposer(
            $db: $db,
            $table: $db.apps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> appVersionsRefs(
    Expression<bool> Function($$AppVersionsTableFilterComposer f) f,
  ) {
    final $$AppVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.appVersions,
      getReferencedColumn: (t) => t.repoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppVersionsTableFilterComposer(
            $db: $db,
            $table: $db.appVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RepositoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $RepositoriesTable> {
  $$RepositoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verifiedFingerprint => $composableBuilder(
    column: $table.verifiedFingerprint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repoTimestamp => $composableBuilder(
    column: $table.repoTimestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastSyncStatus => $composableBuilder(
    column: $table.lastSyncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastSyncError => $composableBuilder(
    column: $table.lastSyncError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastModifiedHeader => $composableBuilder(
    column: $table.lastModifiedHeader,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get appCount => $composableBuilder(
    column: $table.appCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get indexFormat => $composableBuilder(
    column: $table.indexFormat,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RepositoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RepositoriesTable> {
  $$RepositoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verifiedFingerprint => $composableBuilder(
    column: $table.verifiedFingerprint,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<int> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repoTimestamp => $composableBuilder(
    column: $table.repoTimestamp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastSyncStatus => $composableBuilder(
    column: $table.lastSyncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastSyncError => $composableBuilder(
    column: $table.lastSyncError,
    builder: (column) => column,
  );

  GeneratedColumn<String> get etag =>
      $composableBuilder(column: $table.etag, builder: (column) => column);

  GeneratedColumn<String> get lastModifiedHeader => $composableBuilder(
    column: $table.lastModifiedHeader,
    builder: (column) => column,
  );

  GeneratedColumn<int> get appCount =>
      $composableBuilder(column: $table.appCount, builder: (column) => column);

  GeneratedColumn<String> get indexFormat => $composableBuilder(
    column: $table.indexFormat,
    builder: (column) => column,
  );

  Expression<T> appsRefs<T extends Object>(
    Expression<T> Function($$AppsTableAnnotationComposer a) f,
  ) {
    final $$AppsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.apps,
      getReferencedColumn: (t) => t.repoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppsTableAnnotationComposer(
            $db: $db,
            $table: $db.apps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> appVersionsRefs<T extends Object>(
    Expression<T> Function($$AppVersionsTableAnnotationComposer a) f,
  ) {
    final $$AppVersionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.appVersions,
      getReferencedColumn: (t) => t.repoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppVersionsTableAnnotationComposer(
            $db: $db,
            $table: $db.appVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RepositoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RepositoriesTable,
          Repository,
          $$RepositoriesTableFilterComposer,
          $$RepositoriesTableOrderingComposer,
          $$RepositoriesTableAnnotationComposer,
          $$RepositoriesTableCreateCompanionBuilder,
          $$RepositoriesTableUpdateCompanionBuilder,
          (Repository, $$RepositoriesTableReferences),
          Repository,
          PrefetchHooks Function({bool appsRefs, bool appVersionsRefs})
        > {
  $$RepositoriesTableTableManager(_$AppDatabase db, $RepositoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RepositoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RepositoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RepositoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> fingerprint = const Value.absent(),
                Value<String?> verifiedFingerprint = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<int?> lastSyncedAt = const Value.absent(),
                Value<int?> repoTimestamp = const Value.absent(),
                Value<String> lastSyncStatus = const Value.absent(),
                Value<String?> lastSyncError = const Value.absent(),
                Value<String?> etag = const Value.absent(),
                Value<String?> lastModifiedHeader = const Value.absent(),
                Value<int> appCount = const Value.absent(),
                Value<String> indexFormat = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RepositoriesCompanion(
                id: id,
                name: name,
                url: url,
                description: description,
                fingerprint: fingerprint,
                verifiedFingerprint: verifiedFingerprint,
                enabled: enabled,
                isDefault: isDefault,
                priority: priority,
                lastSyncedAt: lastSyncedAt,
                repoTimestamp: repoTimestamp,
                lastSyncStatus: lastSyncStatus,
                lastSyncError: lastSyncError,
                etag: etag,
                lastModifiedHeader: lastModifiedHeader,
                appCount: appCount,
                indexFormat: indexFormat,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String url,
                Value<String> description = const Value.absent(),
                Value<String?> fingerprint = const Value.absent(),
                Value<String?> verifiedFingerprint = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<int?> lastSyncedAt = const Value.absent(),
                Value<int?> repoTimestamp = const Value.absent(),
                Value<String> lastSyncStatus = const Value.absent(),
                Value<String?> lastSyncError = const Value.absent(),
                Value<String?> etag = const Value.absent(),
                Value<String?> lastModifiedHeader = const Value.absent(),
                Value<int> appCount = const Value.absent(),
                Value<String> indexFormat = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RepositoriesCompanion.insert(
                id: id,
                name: name,
                url: url,
                description: description,
                fingerprint: fingerprint,
                verifiedFingerprint: verifiedFingerprint,
                enabled: enabled,
                isDefault: isDefault,
                priority: priority,
                lastSyncedAt: lastSyncedAt,
                repoTimestamp: repoTimestamp,
                lastSyncStatus: lastSyncStatus,
                lastSyncError: lastSyncError,
                etag: etag,
                lastModifiedHeader: lastModifiedHeader,
                appCount: appCount,
                indexFormat: indexFormat,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RepositoriesTable, Repository>(table),
                  $$RepositoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({appsRefs = false, appVersionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (appsRefs) db.apps,
                if (appVersionsRefs) db.appVersions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (appsRefs)
                    await $_getPrefetchedDataByColumns<
                      Repository,
                      $RepositoriesTable,
                      App,
                      $AppsTable
                    >(
                      currentTable: table,
                      referencedTable: $$RepositoriesTableReferences
                          ._appsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$RepositoriesTableReferences(db, table, p0).appsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'repo_id',
                      typedResults: items,
                    ),
                  if (appVersionsRefs)
                    await $_getPrefetchedDataByColumns<
                      Repository,
                      $RepositoriesTable,
                      AppVersion,
                      $AppVersionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$RepositoriesTableReferences
                          ._appVersionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$RepositoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).appVersionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'repo_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RepositoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RepositoriesTable,
      Repository,
      $$RepositoriesTableFilterComposer,
      $$RepositoriesTableOrderingComposer,
      $$RepositoriesTableAnnotationComposer,
      $$RepositoriesTableCreateCompanionBuilder,
      $$RepositoriesTableUpdateCompanionBuilder,
      (Repository, $$RepositoriesTableReferences),
      Repository,
      PrefetchHooks Function({bool appsRefs, bool appVersionsRefs})
    >;
typedef $$AppsTableCreateCompanionBuilder = AppsCompanion Function({
  required String repoId,
  required String repoName,
  required String packageName,
  required String name,
  Value<String> summary,
  Value<String> description,
  Value<String> developer,
  Value<String> categoriesJson,
  Value<String> license,
  Value<String?> website,
  Value<String?> sourceCode,
  Value<String?> issueTracker,
  Value<String?> changelog,
  Value<String?> donateUrl,
  Value<String?> iconUrl,
  Value<String> screenshotsJson,
  Value<String> antiFeaturesJson,
  Value<int> addedAt,
  Value<int> lastUpdatedAt,
  Value<String> latestVersionName,
  Value<int> latestVersionCode,
  Value<int> latestSizeBytes,
  Value<int> minSdkVersion,
  Value<String> permissionsJson,
  Value<int> suggestedVersionCode,
  Value<bool> isFeatured,
  Value<int> rowid,
});
typedef $$AppsTableUpdateCompanionBuilder = AppsCompanion Function({
  Value<String> repoId,
  Value<String> repoName,
  Value<String> packageName,
  Value<String> name,
  Value<String> summary,
  Value<String> description,
  Value<String> developer,
  Value<String> categoriesJson,
  Value<String> license,
  Value<String?> website,
  Value<String?> sourceCode,
  Value<String?> issueTracker,
  Value<String?> changelog,
  Value<String?> donateUrl,
  Value<String?> iconUrl,
  Value<String> screenshotsJson,
  Value<String> antiFeaturesJson,
  Value<int> addedAt,
  Value<int> lastUpdatedAt,
  Value<String> latestVersionName,
  Value<int> latestVersionCode,
  Value<int> latestSizeBytes,
  Value<int> minSdkVersion,
  Value<String> permissionsJson,
  Value<int> suggestedVersionCode,
  Value<bool> isFeatured,
  Value<int> rowid,
});

final class $$AppsTableReferences
    extends BaseReferences<_$AppDatabase, $AppsTable, App> {
  $$AppsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RepositoriesTable _repoIdTable(_$AppDatabase db) =>
      db.repositories.createAlias('apps__repo_id__repositories__id');

  $$RepositoriesTableProcessedTableManager get repoId {
    final $_column = $_itemColumn<String>('repo_id')!;

    final manager = $$RepositoriesTableTableManager(
      $_db,
      $_db.repositories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_repoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AppsTableFilterComposer extends Composer<_$AppDatabase, $AppsTable> {
  $$AppsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get repoName => $composableBuilder(
    column: $table.repoName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get developer => $composableBuilder(
    column: $table.developer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoriesJson => $composableBuilder(
    column: $table.categoriesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get license => $composableBuilder(
    column: $table.license,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceCode => $composableBuilder(
    column: $table.sourceCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get issueTracker => $composableBuilder(
    column: $table.issueTracker,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changelog => $composableBuilder(
    column: $table.changelog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get donateUrl => $composableBuilder(
    column: $table.donateUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconUrl => $composableBuilder(
    column: $table.iconUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get screenshotsJson => $composableBuilder(
    column: $table.screenshotsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get antiFeaturesJson => $composableBuilder(
    column: $table.antiFeaturesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get latestVersionName => $composableBuilder(
    column: $table.latestVersionName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latestVersionCode => $composableBuilder(
    column: $table.latestVersionCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latestSizeBytes => $composableBuilder(
    column: $table.latestSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minSdkVersion => $composableBuilder(
    column: $table.minSdkVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get permissionsJson => $composableBuilder(
    column: $table.permissionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get suggestedVersionCode => $composableBuilder(
    column: $table.suggestedVersionCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => ColumnFilters(column),
  );

  $$RepositoriesTableFilterComposer get repoId {
    final $$RepositoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.repoId,
      referencedTable: $db.repositories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RepositoriesTableFilterComposer(
            $db: $db,
            $table: $db.repositories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppsTableOrderingComposer extends Composer<_$AppDatabase, $AppsTable> {
  $$AppsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get repoName => $composableBuilder(
    column: $table.repoName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get developer => $composableBuilder(
    column: $table.developer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoriesJson => $composableBuilder(
    column: $table.categoriesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get license => $composableBuilder(
    column: $table.license,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceCode => $composableBuilder(
    column: $table.sourceCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get issueTracker => $composableBuilder(
    column: $table.issueTracker,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changelog => $composableBuilder(
    column: $table.changelog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get donateUrl => $composableBuilder(
    column: $table.donateUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconUrl => $composableBuilder(
    column: $table.iconUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get screenshotsJson => $composableBuilder(
    column: $table.screenshotsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get antiFeaturesJson => $composableBuilder(
    column: $table.antiFeaturesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get latestVersionName => $composableBuilder(
    column: $table.latestVersionName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latestVersionCode => $composableBuilder(
    column: $table.latestVersionCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latestSizeBytes => $composableBuilder(
    column: $table.latestSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minSdkVersion => $composableBuilder(
    column: $table.minSdkVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get permissionsJson => $composableBuilder(
    column: $table.permissionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get suggestedVersionCode => $composableBuilder(
    column: $table.suggestedVersionCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => ColumnOrderings(column),
  );

  $$RepositoriesTableOrderingComposer get repoId {
    final $$RepositoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.repoId,
      referencedTable: $db.repositories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RepositoriesTableOrderingComposer(
            $db: $db,
            $table: $db.repositories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppsTable> {
  $$AppsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get repoName =>
      $composableBuilder(column: $table.repoName, builder: (column) => column);

  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get developer =>
      $composableBuilder(column: $table.developer, builder: (column) => column);

  GeneratedColumn<String> get categoriesJson => $composableBuilder(
    column: $table.categoriesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get license =>
      $composableBuilder(column: $table.license, builder: (column) => column);

  GeneratedColumn<String> get website =>
      $composableBuilder(column: $table.website, builder: (column) => column);

  GeneratedColumn<String> get sourceCode => $composableBuilder(
    column: $table.sourceCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get issueTracker => $composableBuilder(
    column: $table.issueTracker,
    builder: (column) => column,
  );

  GeneratedColumn<String> get changelog =>
      $composableBuilder(column: $table.changelog, builder: (column) => column);

  GeneratedColumn<String> get donateUrl =>
      $composableBuilder(column: $table.donateUrl, builder: (column) => column);

  GeneratedColumn<String> get iconUrl =>
      $composableBuilder(column: $table.iconUrl, builder: (column) => column);

  GeneratedColumn<String> get screenshotsJson => $composableBuilder(
    column: $table.screenshotsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get antiFeaturesJson => $composableBuilder(
    column: $table.antiFeaturesJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<int> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get latestVersionName => $composableBuilder(
    column: $table.latestVersionName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get latestVersionCode => $composableBuilder(
    column: $table.latestVersionCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get latestSizeBytes => $composableBuilder(
    column: $table.latestSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minSdkVersion => $composableBuilder(
    column: $table.minSdkVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get permissionsJson => $composableBuilder(
    column: $table.permissionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get suggestedVersionCode => $composableBuilder(
    column: $table.suggestedVersionCode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => column,
  );

  $$RepositoriesTableAnnotationComposer get repoId {
    final $$RepositoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.repoId,
      referencedTable: $db.repositories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RepositoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.repositories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppsTable,
          App,
          $$AppsTableFilterComposer,
          $$AppsTableOrderingComposer,
          $$AppsTableAnnotationComposer,
          $$AppsTableCreateCompanionBuilder,
          $$AppsTableUpdateCompanionBuilder,
          (App, $$AppsTableReferences),
          App,
          PrefetchHooks Function({bool repoId})
        > {
  $$AppsTableTableManager(_$AppDatabase db, $AppsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> repoId = const Value.absent(),
                Value<String> repoName = const Value.absent(),
                Value<String> packageName = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> developer = const Value.absent(),
                Value<String> categoriesJson = const Value.absent(),
                Value<String> license = const Value.absent(),
                Value<String?> website = const Value.absent(),
                Value<String?> sourceCode = const Value.absent(),
                Value<String?> issueTracker = const Value.absent(),
                Value<String?> changelog = const Value.absent(),
                Value<String?> donateUrl = const Value.absent(),
                Value<String?> iconUrl = const Value.absent(),
                Value<String> screenshotsJson = const Value.absent(),
                Value<String> antiFeaturesJson = const Value.absent(),
                Value<int> addedAt = const Value.absent(),
                Value<int> lastUpdatedAt = const Value.absent(),
                Value<String> latestVersionName = const Value.absent(),
                Value<int> latestVersionCode = const Value.absent(),
                Value<int> latestSizeBytes = const Value.absent(),
                Value<int> minSdkVersion = const Value.absent(),
                Value<String> permissionsJson = const Value.absent(),
                Value<int> suggestedVersionCode = const Value.absent(),
                Value<bool> isFeatured = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppsCompanion(
                repoId: repoId,
                repoName: repoName,
                packageName: packageName,
                name: name,
                summary: summary,
                description: description,
                developer: developer,
                categoriesJson: categoriesJson,
                license: license,
                website: website,
                sourceCode: sourceCode,
                issueTracker: issueTracker,
                changelog: changelog,
                donateUrl: donateUrl,
                iconUrl: iconUrl,
                screenshotsJson: screenshotsJson,
                antiFeaturesJson: antiFeaturesJson,
                addedAt: addedAt,
                lastUpdatedAt: lastUpdatedAt,
                latestVersionName: latestVersionName,
                latestVersionCode: latestVersionCode,
                latestSizeBytes: latestSizeBytes,
                minSdkVersion: minSdkVersion,
                permissionsJson: permissionsJson,
                suggestedVersionCode: suggestedVersionCode,
                isFeatured: isFeatured,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String repoId,
                required String repoName,
                required String packageName,
                required String name,
                Value<String> summary = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> developer = const Value.absent(),
                Value<String> categoriesJson = const Value.absent(),
                Value<String> license = const Value.absent(),
                Value<String?> website = const Value.absent(),
                Value<String?> sourceCode = const Value.absent(),
                Value<String?> issueTracker = const Value.absent(),
                Value<String?> changelog = const Value.absent(),
                Value<String?> donateUrl = const Value.absent(),
                Value<String?> iconUrl = const Value.absent(),
                Value<String> screenshotsJson = const Value.absent(),
                Value<String> antiFeaturesJson = const Value.absent(),
                Value<int> addedAt = const Value.absent(),
                Value<int> lastUpdatedAt = const Value.absent(),
                Value<String> latestVersionName = const Value.absent(),
                Value<int> latestVersionCode = const Value.absent(),
                Value<int> latestSizeBytes = const Value.absent(),
                Value<int> minSdkVersion = const Value.absent(),
                Value<String> permissionsJson = const Value.absent(),
                Value<int> suggestedVersionCode = const Value.absent(),
                Value<bool> isFeatured = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppsCompanion.insert(
                repoId: repoId,
                repoName: repoName,
                packageName: packageName,
                name: name,
                summary: summary,
                description: description,
                developer: developer,
                categoriesJson: categoriesJson,
                license: license,
                website: website,
                sourceCode: sourceCode,
                issueTracker: issueTracker,
                changelog: changelog,
                donateUrl: donateUrl,
                iconUrl: iconUrl,
                screenshotsJson: screenshotsJson,
                antiFeaturesJson: antiFeaturesJson,
                addedAt: addedAt,
                lastUpdatedAt: lastUpdatedAt,
                latestVersionName: latestVersionName,
                latestVersionCode: latestVersionCode,
                latestSizeBytes: latestSizeBytes,
                minSdkVersion: minSdkVersion,
                permissionsJson: permissionsJson,
                suggestedVersionCode: suggestedVersionCode,
                isFeatured: isFeatured,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppsTable, App>(table),
                  $$AppsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({repoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (repoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.repoId,
                        referencedTable: $$AppsTableReferences._repoIdTable(db),
                        referencedColumn: $$AppsTableReferences
                            ._repoIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AppsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppsTable,
      App,
      $$AppsTableFilterComposer,
      $$AppsTableOrderingComposer,
      $$AppsTableAnnotationComposer,
      $$AppsTableCreateCompanionBuilder,
      $$AppsTableUpdateCompanionBuilder,
      (App, $$AppsTableReferences),
      App,
      PrefetchHooks Function({bool repoId})
    >;
typedef $$AppVersionsTableCreateCompanionBuilder =
    AppVersionsCompanion Function({
      required String repoId,
      required String packageName,
      required int versionCode,
      required String versionName,
      required String apkName,
      required String hash,
      Value<String> hashType,
      Value<int> sizeBytes,
      Value<int> minSdkVersion,
      Value<int> targetSdkVersion,
      Value<String> permissionsJson,
      Value<String> nativeCodesJson,
      Value<int> addedAt,
      Value<String?> signer,
      Value<int> rowid,
    });
typedef $$AppVersionsTableUpdateCompanionBuilder =
    AppVersionsCompanion Function({
      Value<String> repoId,
      Value<String> packageName,
      Value<int> versionCode,
      Value<String> versionName,
      Value<String> apkName,
      Value<String> hash,
      Value<String> hashType,
      Value<int> sizeBytes,
      Value<int> minSdkVersion,
      Value<int> targetSdkVersion,
      Value<String> permissionsJson,
      Value<String> nativeCodesJson,
      Value<int> addedAt,
      Value<String?> signer,
      Value<int> rowid,
    });

final class $$AppVersionsTableReferences
    extends BaseReferences<_$AppDatabase, $AppVersionsTable, AppVersion> {
  $$AppVersionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RepositoriesTable _repoIdTable(_$AppDatabase db) =>
      db.repositories.createAlias('app_versions__repo_id__repositories__id');

  $$RepositoriesTableProcessedTableManager get repoId {
    final $_column = $_itemColumn<String>('repo_id')!;

    final manager = $$RepositoriesTableTableManager(
      $_db,
      $_db.repositories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_repoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AppVersionsTableFilterComposer
    extends Composer<_$AppDatabase, $AppVersionsTable> {
  $$AppVersionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versionCode => $composableBuilder(
    column: $table.versionCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get versionName => $composableBuilder(
    column: $table.versionName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get apkName => $composableBuilder(
    column: $table.apkName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hashType => $composableBuilder(
    column: $table.hashType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minSdkVersion => $composableBuilder(
    column: $table.minSdkVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetSdkVersion => $composableBuilder(
    column: $table.targetSdkVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get permissionsJson => $composableBuilder(
    column: $table.permissionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nativeCodesJson => $composableBuilder(
    column: $table.nativeCodesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signer => $composableBuilder(
    column: $table.signer,
    builder: (column) => ColumnFilters(column),
  );

  $$RepositoriesTableFilterComposer get repoId {
    final $$RepositoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.repoId,
      referencedTable: $db.repositories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RepositoriesTableFilterComposer(
            $db: $db,
            $table: $db.repositories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppVersionsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppVersionsTable> {
  $$AppVersionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versionCode => $composableBuilder(
    column: $table.versionCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get versionName => $composableBuilder(
    column: $table.versionName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get apkName => $composableBuilder(
    column: $table.apkName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hashType => $composableBuilder(
    column: $table.hashType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minSdkVersion => $composableBuilder(
    column: $table.minSdkVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetSdkVersion => $composableBuilder(
    column: $table.targetSdkVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get permissionsJson => $composableBuilder(
    column: $table.permissionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nativeCodesJson => $composableBuilder(
    column: $table.nativeCodesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signer => $composableBuilder(
    column: $table.signer,
    builder: (column) => ColumnOrderings(column),
  );

  $$RepositoriesTableOrderingComposer get repoId {
    final $$RepositoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.repoId,
      referencedTable: $db.repositories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RepositoriesTableOrderingComposer(
            $db: $db,
            $table: $db.repositories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppVersionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppVersionsTable> {
  $$AppVersionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versionCode => $composableBuilder(
    column: $table.versionCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get versionName => $composableBuilder(
    column: $table.versionName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get apkName =>
      $composableBuilder(column: $table.apkName, builder: (column) => column);

  GeneratedColumn<String> get hash =>
      $composableBuilder(column: $table.hash, builder: (column) => column);

  GeneratedColumn<String> get hashType =>
      $composableBuilder(column: $table.hashType, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<int> get minSdkVersion => $composableBuilder(
    column: $table.minSdkVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetSdkVersion => $composableBuilder(
    column: $table.targetSdkVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get permissionsJson => $composableBuilder(
    column: $table.permissionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nativeCodesJson => $composableBuilder(
    column: $table.nativeCodesJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<String> get signer =>
      $composableBuilder(column: $table.signer, builder: (column) => column);

  $$RepositoriesTableAnnotationComposer get repoId {
    final $$RepositoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.repoId,
      referencedTable: $db.repositories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RepositoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.repositories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppVersionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppVersionsTable,
          AppVersion,
          $$AppVersionsTableFilterComposer,
          $$AppVersionsTableOrderingComposer,
          $$AppVersionsTableAnnotationComposer,
          $$AppVersionsTableCreateCompanionBuilder,
          $$AppVersionsTableUpdateCompanionBuilder,
          (AppVersion, $$AppVersionsTableReferences),
          AppVersion,
          PrefetchHooks Function({bool repoId})
        > {
  $$AppVersionsTableTableManager(_$AppDatabase db, $AppVersionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppVersionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppVersionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppVersionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> repoId = const Value.absent(),
                Value<String> packageName = const Value.absent(),
                Value<int> versionCode = const Value.absent(),
                Value<String> versionName = const Value.absent(),
                Value<String> apkName = const Value.absent(),
                Value<String> hash = const Value.absent(),
                Value<String> hashType = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<int> minSdkVersion = const Value.absent(),
                Value<int> targetSdkVersion = const Value.absent(),
                Value<String> permissionsJson = const Value.absent(),
                Value<String> nativeCodesJson = const Value.absent(),
                Value<int> addedAt = const Value.absent(),
                Value<String?> signer = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppVersionsCompanion(
                repoId: repoId,
                packageName: packageName,
                versionCode: versionCode,
                versionName: versionName,
                apkName: apkName,
                hash: hash,
                hashType: hashType,
                sizeBytes: sizeBytes,
                minSdkVersion: minSdkVersion,
                targetSdkVersion: targetSdkVersion,
                permissionsJson: permissionsJson,
                nativeCodesJson: nativeCodesJson,
                addedAt: addedAt,
                signer: signer,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String repoId,
                required String packageName,
                required int versionCode,
                required String versionName,
                required String apkName,
                required String hash,
                Value<String> hashType = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<int> minSdkVersion = const Value.absent(),
                Value<int> targetSdkVersion = const Value.absent(),
                Value<String> permissionsJson = const Value.absent(),
                Value<String> nativeCodesJson = const Value.absent(),
                Value<int> addedAt = const Value.absent(),
                Value<String?> signer = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppVersionsCompanion.insert(
                repoId: repoId,
                packageName: packageName,
                versionCode: versionCode,
                versionName: versionName,
                apkName: apkName,
                hash: hash,
                hashType: hashType,
                sizeBytes: sizeBytes,
                minSdkVersion: minSdkVersion,
                targetSdkVersion: targetSdkVersion,
                permissionsJson: permissionsJson,
                nativeCodesJson: nativeCodesJson,
                addedAt: addedAt,
                signer: signer,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppVersionsTable, AppVersion>(table),
                  $$AppVersionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({repoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (repoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.repoId,
                        referencedTable: $$AppVersionsTableReferences
                            ._repoIdTable(db),
                        referencedColumn: $$AppVersionsTableReferences
                            ._repoIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AppVersionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppVersionsTable,
      AppVersion,
      $$AppVersionsTableFilterComposer,
      $$AppVersionsTableOrderingComposer,
      $$AppVersionsTableAnnotationComposer,
      $$AppVersionsTableCreateCompanionBuilder,
      $$AppVersionsTableUpdateCompanionBuilder,
      (AppVersion, $$AppVersionsTableReferences),
      AppVersion,
      PrefetchHooks Function({bool repoId})
    >;
typedef $$DownloadsTableCreateCompanionBuilder = DownloadsCompanion Function({
  required String id,
  required String repoId,
  required String packageName,
  required String appName,
  required String versionName,
  required int versionCode,
  required String apkUrl,
  required String expectedSha256,
  Value<int> expectedSizeBytes,
  required String status,
  Value<double> progress,
  Value<int> downloadedBytes,
  Value<double> speedBytesPerSec,
  Value<String?> localFilePath,
  Value<String?> errorMessage,
  Value<String?> iconUrl,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$DownloadsTableUpdateCompanionBuilder = DownloadsCompanion Function({
  Value<String> id,
  Value<String> repoId,
  Value<String> packageName,
  Value<String> appName,
  Value<String> versionName,
  Value<int> versionCode,
  Value<String> apkUrl,
  Value<String> expectedSha256,
  Value<int> expectedSizeBytes,
  Value<String> status,
  Value<double> progress,
  Value<int> downloadedBytes,
  Value<double> speedBytesPerSec,
  Value<String?> localFilePath,
  Value<String?> errorMessage,
  Value<String?> iconUrl,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

class $$DownloadsTableFilterComposer
    extends Composer<_$AppDatabase, $DownloadsTable> {
  $$DownloadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repoId => $composableBuilder(
    column: $table.repoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appName => $composableBuilder(
    column: $table.appName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get versionName => $composableBuilder(
    column: $table.versionName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versionCode => $composableBuilder(
    column: $table.versionCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get apkUrl => $composableBuilder(
    column: $table.apkUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expectedSha256 => $composableBuilder(
    column: $table.expectedSha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedSizeBytes => $composableBuilder(
    column: $table.expectedSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get downloadedBytes => $composableBuilder(
    column: $table.downloadedBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speedBytesPerSec => $composableBuilder(
    column: $table.speedBytesPerSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconUrl => $composableBuilder(
    column: $table.iconUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DownloadsTableOrderingComposer
    extends Composer<_$AppDatabase, $DownloadsTable> {
  $$DownloadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repoId => $composableBuilder(
    column: $table.repoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appName => $composableBuilder(
    column: $table.appName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get versionName => $composableBuilder(
    column: $table.versionName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versionCode => $composableBuilder(
    column: $table.versionCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get apkUrl => $composableBuilder(
    column: $table.apkUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expectedSha256 => $composableBuilder(
    column: $table.expectedSha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedSizeBytes => $composableBuilder(
    column: $table.expectedSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get downloadedBytes => $composableBuilder(
    column: $table.downloadedBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speedBytesPerSec => $composableBuilder(
    column: $table.speedBytesPerSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconUrl => $composableBuilder(
    column: $table.iconUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DownloadsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DownloadsTable> {
  $$DownloadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get repoId =>
      $composableBuilder(column: $table.repoId, builder: (column) => column);

  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get appName =>
      $composableBuilder(column: $table.appName, builder: (column) => column);

  GeneratedColumn<String> get versionName => $composableBuilder(
    column: $table.versionName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versionCode => $composableBuilder(
    column: $table.versionCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get apkUrl =>
      $composableBuilder(column: $table.apkUrl, builder: (column) => column);

  GeneratedColumn<String> get expectedSha256 => $composableBuilder(
    column: $table.expectedSha256,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedSizeBytes => $composableBuilder(
    column: $table.expectedSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<int> get downloadedBytes => $composableBuilder(
    column: $table.downloadedBytes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get speedBytesPerSec => $composableBuilder(
    column: $table.speedBytesPerSec,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconUrl =>
      $composableBuilder(column: $table.iconUrl, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DownloadsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DownloadsTable,
          Download,
          $$DownloadsTableFilterComposer,
          $$DownloadsTableOrderingComposer,
          $$DownloadsTableAnnotationComposer,
          $$DownloadsTableCreateCompanionBuilder,
          $$DownloadsTableUpdateCompanionBuilder,
          (Download, BaseReferences<_$AppDatabase, $DownloadsTable, Download>),
          Download,
          PrefetchHooks Function()
        > {
  $$DownloadsTableTableManager(_$AppDatabase db, $DownloadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DownloadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DownloadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DownloadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> repoId = const Value.absent(),
                Value<String> packageName = const Value.absent(),
                Value<String> appName = const Value.absent(),
                Value<String> versionName = const Value.absent(),
                Value<int> versionCode = const Value.absent(),
                Value<String> apkUrl = const Value.absent(),
                Value<String> expectedSha256 = const Value.absent(),
                Value<int> expectedSizeBytes = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double> progress = const Value.absent(),
                Value<int> downloadedBytes = const Value.absent(),
                Value<double> speedBytesPerSec = const Value.absent(),
                Value<String?> localFilePath = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<String?> iconUrl = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DownloadsCompanion(
                id: id,
                repoId: repoId,
                packageName: packageName,
                appName: appName,
                versionName: versionName,
                versionCode: versionCode,
                apkUrl: apkUrl,
                expectedSha256: expectedSha256,
                expectedSizeBytes: expectedSizeBytes,
                status: status,
                progress: progress,
                downloadedBytes: downloadedBytes,
                speedBytesPerSec: speedBytesPerSec,
                localFilePath: localFilePath,
                errorMessage: errorMessage,
                iconUrl: iconUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String repoId,
                required String packageName,
                required String appName,
                required String versionName,
                required int versionCode,
                required String apkUrl,
                required String expectedSha256,
                Value<int> expectedSizeBytes = const Value.absent(),
                required String status,
                Value<double> progress = const Value.absent(),
                Value<int> downloadedBytes = const Value.absent(),
                Value<double> speedBytesPerSec = const Value.absent(),
                Value<String?> localFilePath = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<String?> iconUrl = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DownloadsCompanion.insert(
                id: id,
                repoId: repoId,
                packageName: packageName,
                appName: appName,
                versionName: versionName,
                versionCode: versionCode,
                apkUrl: apkUrl,
                expectedSha256: expectedSha256,
                expectedSizeBytes: expectedSizeBytes,
                status: status,
                progress: progress,
                downloadedBytes: downloadedBytes,
                speedBytesPerSec: speedBytesPerSec,
                localFilePath: localFilePath,
                errorMessage: errorMessage,
                iconUrl: iconUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DownloadsTable, Download>(table),
                  BaseReferences<_$AppDatabase, $DownloadsTable, Download>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DownloadsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DownloadsTable,
      Download,
      $$DownloadsTableFilterComposer,
      $$DownloadsTableOrderingComposer,
      $$DownloadsTableAnnotationComposer,
      $$DownloadsTableCreateCompanionBuilder,
      $$DownloadsTableUpdateCompanionBuilder,
      (Download, BaseReferences<_$AppDatabase, $DownloadsTable, Download>),
      Download,
      PrefetchHooks Function()
    >;
typedef $$FavoritesTableCreateCompanionBuilder = FavoritesCompanion Function({
  required String packageName,
  required int addedAt,
  Value<int> rowid,
});
typedef $$FavoritesTableUpdateCompanionBuilder = FavoritesCompanion Function({
  Value<String> packageName,
  Value<int> addedAt,
  Value<int> rowid,
});

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$FavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoritesTable,
          Favorite,
          $$FavoritesTableFilterComposer,
          $$FavoritesTableOrderingComposer,
          $$FavoritesTableAnnotationComposer,
          $$FavoritesTableCreateCompanionBuilder,
          $$FavoritesTableUpdateCompanionBuilder,
          (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
          Favorite,
          PrefetchHooks Function()
        > {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> packageName = const Value.absent(),
                Value<int> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion(
                packageName: packageName,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String packageName,
                required int addedAt,
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion.insert(
                packageName: packageName,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoritesTable, Favorite>(table),
                  BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoritesTable,
      Favorite,
      $$FavoritesTableFilterComposer,
      $$FavoritesTableOrderingComposer,
      $$FavoritesTableAnnotationComposer,
      $$FavoritesTableCreateCompanionBuilder,
      $$FavoritesTableUpdateCompanionBuilder,
      (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
      Favorite,
      PrefetchHooks Function()
    >;
typedef $$IgnoredUpdatesTableCreateCompanionBuilder =
    IgnoredUpdatesCompanion Function({
      required String packageName,
      required int ignoredVersionCode,
      required int ignoredAt,
      Value<int> rowid,
    });
typedef $$IgnoredUpdatesTableUpdateCompanionBuilder =
    IgnoredUpdatesCompanion Function({
      Value<String> packageName,
      Value<int> ignoredVersionCode,
      Value<int> ignoredAt,
      Value<int> rowid,
    });

class $$IgnoredUpdatesTableFilterComposer
    extends Composer<_$AppDatabase, $IgnoredUpdatesTable> {
  $$IgnoredUpdatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ignoredVersionCode => $composableBuilder(
    column: $table.ignoredVersionCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ignoredAt => $composableBuilder(
    column: $table.ignoredAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$IgnoredUpdatesTableOrderingComposer
    extends Composer<_$AppDatabase, $IgnoredUpdatesTable> {
  $$IgnoredUpdatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ignoredVersionCode => $composableBuilder(
    column: $table.ignoredVersionCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ignoredAt => $composableBuilder(
    column: $table.ignoredAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IgnoredUpdatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $IgnoredUpdatesTable> {
  $$IgnoredUpdatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ignoredVersionCode => $composableBuilder(
    column: $table.ignoredVersionCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ignoredAt =>
      $composableBuilder(column: $table.ignoredAt, builder: (column) => column);
}

class $$IgnoredUpdatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IgnoredUpdatesTable,
          IgnoredUpdate,
          $$IgnoredUpdatesTableFilterComposer,
          $$IgnoredUpdatesTableOrderingComposer,
          $$IgnoredUpdatesTableAnnotationComposer,
          $$IgnoredUpdatesTableCreateCompanionBuilder,
          $$IgnoredUpdatesTableUpdateCompanionBuilder,
          (
            IgnoredUpdate,
            BaseReferences<_$AppDatabase, $IgnoredUpdatesTable, IgnoredUpdate>,
          ),
          IgnoredUpdate,
          PrefetchHooks Function()
        > {
  $$IgnoredUpdatesTableTableManager(
    _$AppDatabase db,
    $IgnoredUpdatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IgnoredUpdatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IgnoredUpdatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IgnoredUpdatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> packageName = const Value.absent(),
                Value<int> ignoredVersionCode = const Value.absent(),
                Value<int> ignoredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IgnoredUpdatesCompanion(
                packageName: packageName,
                ignoredVersionCode: ignoredVersionCode,
                ignoredAt: ignoredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String packageName,
                required int ignoredVersionCode,
                required int ignoredAt,
                Value<int> rowid = const Value.absent(),
              }) => IgnoredUpdatesCompanion.insert(
                packageName: packageName,
                ignoredVersionCode: ignoredVersionCode,
                ignoredAt: ignoredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$IgnoredUpdatesTable, IgnoredUpdate>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $IgnoredUpdatesTable,
                    IgnoredUpdate
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$IgnoredUpdatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IgnoredUpdatesTable,
      IgnoredUpdate,
      $$IgnoredUpdatesTableFilterComposer,
      $$IgnoredUpdatesTableOrderingComposer,
      $$IgnoredUpdatesTableAnnotationComposer,
      $$IgnoredUpdatesTableCreateCompanionBuilder,
      $$IgnoredUpdatesTableUpdateCompanionBuilder,
      (
        IgnoredUpdate,
        BaseReferences<_$AppDatabase, $IgnoredUpdatesTable, IgnoredUpdate>,
      ),
      IgnoredUpdate,
      PrefetchHooks Function()
    >;
typedef $$SearchHistoryTableCreateCompanionBuilder =
    SearchHistoryCompanion Function({
      required String query,
      required int searchedAt,
      Value<int> rowid,
    });
typedef $$SearchHistoryTableUpdateCompanionBuilder =
    SearchHistoryCompanion Function({
      Value<String> query,
      Value<int> searchedAt,
      Value<int> rowid,
    });

class $$SearchHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $SearchHistoryTable> {
  $$SearchHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get searchedAt => $composableBuilder(
    column: $table.searchedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SearchHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $SearchHistoryTable> {
  $$SearchHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get searchedAt => $composableBuilder(
    column: $table.searchedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SearchHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $SearchHistoryTable> {
  $$SearchHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get query =>
      $composableBuilder(column: $table.query, builder: (column) => column);

  GeneratedColumn<int> get searchedAt => $composableBuilder(
    column: $table.searchedAt,
    builder: (column) => column,
  );
}

class $$SearchHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SearchHistoryTable,
          SearchHistoryData,
          $$SearchHistoryTableFilterComposer,
          $$SearchHistoryTableOrderingComposer,
          $$SearchHistoryTableAnnotationComposer,
          $$SearchHistoryTableCreateCompanionBuilder,
          $$SearchHistoryTableUpdateCompanionBuilder,
          (
            SearchHistoryData,
            BaseReferences<
              _$AppDatabase,
              $SearchHistoryTable,
              SearchHistoryData
            >,
          ),
          SearchHistoryData,
          PrefetchHooks Function()
        > {
  $$SearchHistoryTableTableManager(_$AppDatabase db, $SearchHistoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SearchHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SearchHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SearchHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> query = const Value.absent(),
                Value<int> searchedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SearchHistoryCompanion(
                query: query,
                searchedAt: searchedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String query,
                required int searchedAt,
                Value<int> rowid = const Value.absent(),
              }) => SearchHistoryCompanion.insert(
                query: query,
                searchedAt: searchedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SearchHistoryTable, SearchHistoryData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SearchHistoryTable,
                    SearchHistoryData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SearchHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SearchHistoryTable,
      SearchHistoryData,
      $$SearchHistoryTableFilterComposer,
      $$SearchHistoryTableOrderingComposer,
      $$SearchHistoryTableAnnotationComposer,
      $$SearchHistoryTableCreateCompanionBuilder,
      $$SearchHistoryTableUpdateCompanionBuilder,
      (
        SearchHistoryData,
        BaseReferences<_$AppDatabase, $SearchHistoryTable, SearchHistoryData>,
      ),
      SearchHistoryData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RepositoriesTableTableManager get repositories =>
      $$RepositoriesTableTableManager(_db, _db.repositories);
  $$AppsTableTableManager get apps => $$AppsTableTableManager(_db, _db.apps);
  $$AppVersionsTableTableManager get appVersions =>
      $$AppVersionsTableTableManager(_db, _db.appVersions);
  $$DownloadsTableTableManager get downloads =>
      $$DownloadsTableTableManager(_db, _db.downloads);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
  $$IgnoredUpdatesTableTableManager get ignoredUpdates =>
      $$IgnoredUpdatesTableTableManager(_db, _db.ignoredUpdates);
  $$SearchHistoryTableTableManager get searchHistory =>
      $$SearchHistoryTableTableManager(_db, _db.searchHistory);
}
