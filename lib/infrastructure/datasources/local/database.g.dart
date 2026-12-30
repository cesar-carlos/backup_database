// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SqlServerConfigsTableTable extends SqlServerConfigsTable
    with TableInfo<$SqlServerConfigsTableTable, SqlServerConfigsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SqlServerConfigsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _serverMeta = const VerificationMeta('server');
  @override
  late final GeneratedColumn<String> server = GeneratedColumn<String>(
    'server',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _databaseMeta = const VerificationMeta(
    'database',
  );
  @override
  late final GeneratedColumn<String> database = GeneratedColumn<String>(
    'database',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portMeta = const VerificationMeta('port');
  @override
  late final GeneratedColumn<int> port = GeneratedColumn<int>(
    'port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1433),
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
  static const VerificationMeta _useWindowsAuthMeta = const VerificationMeta(
    'useWindowsAuth',
  );
  @override
  late final GeneratedColumn<bool> useWindowsAuth = GeneratedColumn<bool>(
    'use_windows_auth',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("use_windows_auth" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    server,
    database,
    username,
    password,
    port,
    enabled,
    useWindowsAuth,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sql_server_configs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SqlServerConfigsTableData> instance, {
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
    if (data.containsKey('server')) {
      context.handle(
        _serverMeta,
        server.isAcceptableOrUnknown(data['server']!, _serverMeta),
      );
    } else if (isInserting) {
      context.missing(_serverMeta);
    }
    if (data.containsKey('database')) {
      context.handle(
        _databaseMeta,
        database.isAcceptableOrUnknown(data['database']!, _databaseMeta),
      );
    } else if (isInserting) {
      context.missing(_databaseMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('port')) {
      context.handle(
        _portMeta,
        port.isAcceptableOrUnknown(data['port']!, _portMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('use_windows_auth')) {
      context.handle(
        _useWindowsAuthMeta,
        useWindowsAuth.isAcceptableOrUnknown(
          data['use_windows_auth']!,
          _useWindowsAuthMeta,
        ),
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
  SqlServerConfigsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SqlServerConfigsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      server: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server'],
      )!,
      database: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      )!,
      port: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}port'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      useWindowsAuth: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}use_windows_auth'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SqlServerConfigsTableTable createAlias(String alias) {
    return $SqlServerConfigsTableTable(attachedDatabase, alias);
  }
}

class SqlServerConfigsTableData extends DataClass
    implements Insertable<SqlServerConfigsTableData> {
  final String id;
  final String name;
  final String server;
  final String database;
  final String username;
  final String password;
  final int port;
  final bool enabled;
  final bool useWindowsAuth;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SqlServerConfigsTableData({
    required this.id,
    required this.name,
    required this.server,
    required this.database,
    required this.username,
    required this.password,
    required this.port,
    required this.enabled,
    required this.useWindowsAuth,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['server'] = Variable<String>(server);
    map['database'] = Variable<String>(database);
    map['username'] = Variable<String>(username);
    map['password'] = Variable<String>(password);
    map['port'] = Variable<int>(port);
    map['enabled'] = Variable<bool>(enabled);
    map['use_windows_auth'] = Variable<bool>(useWindowsAuth);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SqlServerConfigsTableCompanion toCompanion(bool nullToAbsent) {
    return SqlServerConfigsTableCompanion(
      id: Value(id),
      name: Value(name),
      server: Value(server),
      database: Value(database),
      username: Value(username),
      password: Value(password),
      port: Value(port),
      enabled: Value(enabled),
      useWindowsAuth: Value(useWindowsAuth),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SqlServerConfigsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SqlServerConfigsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      server: serializer.fromJson<String>(json['server']),
      database: serializer.fromJson<String>(json['database']),
      username: serializer.fromJson<String>(json['username']),
      password: serializer.fromJson<String>(json['password']),
      port: serializer.fromJson<int>(json['port']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      useWindowsAuth: serializer.fromJson<bool>(json['useWindowsAuth']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'server': serializer.toJson<String>(server),
      'database': serializer.toJson<String>(database),
      'username': serializer.toJson<String>(username),
      'password': serializer.toJson<String>(password),
      'port': serializer.toJson<int>(port),
      'enabled': serializer.toJson<bool>(enabled),
      'useWindowsAuth': serializer.toJson<bool>(useWindowsAuth),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SqlServerConfigsTableData copyWith({
    String? id,
    String? name,
    String? server,
    String? database,
    String? username,
    String? password,
    int? port,
    bool? enabled,
    bool? useWindowsAuth,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SqlServerConfigsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    server: server ?? this.server,
    database: database ?? this.database,
    username: username ?? this.username,
    password: password ?? this.password,
    port: port ?? this.port,
    enabled: enabled ?? this.enabled,
    useWindowsAuth: useWindowsAuth ?? this.useWindowsAuth,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SqlServerConfigsTableData copyWithCompanion(
    SqlServerConfigsTableCompanion data,
  ) {
    return SqlServerConfigsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      server: data.server.present ? data.server.value : this.server,
      database: data.database.present ? data.database.value : this.database,
      username: data.username.present ? data.username.value : this.username,
      password: data.password.present ? data.password.value : this.password,
      port: data.port.present ? data.port.value : this.port,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      useWindowsAuth: data.useWindowsAuth.present
          ? data.useWindowsAuth.value
          : this.useWindowsAuth,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SqlServerConfigsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('server: $server, ')
          ..write('database: $database, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('port: $port, ')
          ..write('enabled: $enabled, ')
          ..write('useWindowsAuth: $useWindowsAuth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    server,
    database,
    username,
    password,
    port,
    enabled,
    useWindowsAuth,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SqlServerConfigsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.server == this.server &&
          other.database == this.database &&
          other.username == this.username &&
          other.password == this.password &&
          other.port == this.port &&
          other.enabled == this.enabled &&
          other.useWindowsAuth == this.useWindowsAuth &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SqlServerConfigsTableCompanion
    extends UpdateCompanion<SqlServerConfigsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> server;
  final Value<String> database;
  final Value<String> username;
  final Value<String> password;
  final Value<int> port;
  final Value<bool> enabled;
  final Value<bool> useWindowsAuth;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SqlServerConfigsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.server = const Value.absent(),
    this.database = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.port = const Value.absent(),
    this.enabled = const Value.absent(),
    this.useWindowsAuth = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SqlServerConfigsTableCompanion.insert({
    required String id,
    required String name,
    required String server,
    required String database,
    required String username,
    required String password,
    this.port = const Value.absent(),
    this.enabled = const Value.absent(),
    this.useWindowsAuth = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       server = Value(server),
       database = Value(database),
       username = Value(username),
       password = Value(password),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SqlServerConfigsTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? server,
    Expression<String>? database,
    Expression<String>? username,
    Expression<String>? password,
    Expression<int>? port,
    Expression<bool>? enabled,
    Expression<bool>? useWindowsAuth,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (server != null) 'server': server,
      if (database != null) 'database': database,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (port != null) 'port': port,
      if (enabled != null) 'enabled': enabled,
      if (useWindowsAuth != null) 'use_windows_auth': useWindowsAuth,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SqlServerConfigsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? server,
    Value<String>? database,
    Value<String>? username,
    Value<String>? password,
    Value<int>? port,
    Value<bool>? enabled,
    Value<bool>? useWindowsAuth,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SqlServerConfigsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      server: server ?? this.server,
      database: database ?? this.database,
      username: username ?? this.username,
      password: password ?? this.password,
      port: port ?? this.port,
      enabled: enabled ?? this.enabled,
      useWindowsAuth: useWindowsAuth ?? this.useWindowsAuth,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (server.present) {
      map['server'] = Variable<String>(server.value);
    }
    if (database.present) {
      map['database'] = Variable<String>(database.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (port.present) {
      map['port'] = Variable<int>(port.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (useWindowsAuth.present) {
      map['use_windows_auth'] = Variable<bool>(useWindowsAuth.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SqlServerConfigsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('server: $server, ')
          ..write('database: $database, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('port: $port, ')
          ..write('enabled: $enabled, ')
          ..write('useWindowsAuth: $useWindowsAuth, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SybaseConfigsTableTable extends SybaseConfigsTable
    with TableInfo<$SybaseConfigsTableTable, SybaseConfigsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SybaseConfigsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _serverNameMeta = const VerificationMeta(
    'serverName',
  );
  @override
  late final GeneratedColumn<String> serverName = GeneratedColumn<String>(
    'server_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _databaseNameMeta = const VerificationMeta(
    'databaseName',
  );
  @override
  late final GeneratedColumn<String> databaseName = GeneratedColumn<String>(
    'database_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _databaseFileMeta = const VerificationMeta(
    'databaseFile',
  );
  @override
  late final GeneratedColumn<String> databaseFile = GeneratedColumn<String>(
    'database_file',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portMeta = const VerificationMeta('port');
  @override
  late final GeneratedColumn<int> port = GeneratedColumn<int>(
    'port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2638),
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _isReplicationEnvironmentMeta =
      const VerificationMeta('isReplicationEnvironment');
  @override
  late final GeneratedColumn<bool> isReplicationEnvironment =
      GeneratedColumn<bool>(
        'is_replication_environment',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_replication_environment" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    serverName,
    databaseName,
    databaseFile,
    port,
    username,
    password,
    enabled,
    isReplicationEnvironment,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sybase_configs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SybaseConfigsTableData> instance, {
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
    if (data.containsKey('server_name')) {
      context.handle(
        _serverNameMeta,
        serverName.isAcceptableOrUnknown(data['server_name']!, _serverNameMeta),
      );
    } else if (isInserting) {
      context.missing(_serverNameMeta);
    }
    if (data.containsKey('database_name')) {
      context.handle(
        _databaseNameMeta,
        databaseName.isAcceptableOrUnknown(
          data['database_name']!,
          _databaseNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_databaseNameMeta);
    }
    if (data.containsKey('database_file')) {
      context.handle(
        _databaseFileMeta,
        databaseFile.isAcceptableOrUnknown(
          data['database_file']!,
          _databaseFileMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_databaseFileMeta);
    }
    if (data.containsKey('port')) {
      context.handle(
        _portMeta,
        port.isAcceptableOrUnknown(data['port']!, _portMeta),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('is_replication_environment')) {
      context.handle(
        _isReplicationEnvironmentMeta,
        isReplicationEnvironment.isAcceptableOrUnknown(
          data['is_replication_environment']!,
          _isReplicationEnvironmentMeta,
        ),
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
  SybaseConfigsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SybaseConfigsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      serverName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_name'],
      )!,
      databaseName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database_name'],
      )!,
      databaseFile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database_file'],
      )!,
      port: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}port'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      isReplicationEnvironment: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_replication_environment'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SybaseConfigsTableTable createAlias(String alias) {
    return $SybaseConfigsTableTable(attachedDatabase, alias);
  }
}

class SybaseConfigsTableData extends DataClass
    implements Insertable<SybaseConfigsTableData> {
  final String id;
  final String name;
  final String serverName;
  final String databaseName;
  final String databaseFile;
  final int port;
  final String username;
  final String password;
  final bool enabled;
  final bool isReplicationEnvironment;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SybaseConfigsTableData({
    required this.id,
    required this.name,
    required this.serverName,
    required this.databaseName,
    required this.databaseFile,
    required this.port,
    required this.username,
    required this.password,
    required this.enabled,
    required this.isReplicationEnvironment,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['server_name'] = Variable<String>(serverName);
    map['database_name'] = Variable<String>(databaseName);
    map['database_file'] = Variable<String>(databaseFile);
    map['port'] = Variable<int>(port);
    map['username'] = Variable<String>(username);
    map['password'] = Variable<String>(password);
    map['enabled'] = Variable<bool>(enabled);
    map['is_replication_environment'] = Variable<bool>(
      isReplicationEnvironment,
    );
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SybaseConfigsTableCompanion toCompanion(bool nullToAbsent) {
    return SybaseConfigsTableCompanion(
      id: Value(id),
      name: Value(name),
      serverName: Value(serverName),
      databaseName: Value(databaseName),
      databaseFile: Value(databaseFile),
      port: Value(port),
      username: Value(username),
      password: Value(password),
      enabled: Value(enabled),
      isReplicationEnvironment: Value(isReplicationEnvironment),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SybaseConfigsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SybaseConfigsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      serverName: serializer.fromJson<String>(json['serverName']),
      databaseName: serializer.fromJson<String>(json['databaseName']),
      databaseFile: serializer.fromJson<String>(json['databaseFile']),
      port: serializer.fromJson<int>(json['port']),
      username: serializer.fromJson<String>(json['username']),
      password: serializer.fromJson<String>(json['password']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      isReplicationEnvironment: serializer.fromJson<bool>(
        json['isReplicationEnvironment'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'serverName': serializer.toJson<String>(serverName),
      'databaseName': serializer.toJson<String>(databaseName),
      'databaseFile': serializer.toJson<String>(databaseFile),
      'port': serializer.toJson<int>(port),
      'username': serializer.toJson<String>(username),
      'password': serializer.toJson<String>(password),
      'enabled': serializer.toJson<bool>(enabled),
      'isReplicationEnvironment': serializer.toJson<bool>(
        isReplicationEnvironment,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SybaseConfigsTableData copyWith({
    String? id,
    String? name,
    String? serverName,
    String? databaseName,
    String? databaseFile,
    int? port,
    String? username,
    String? password,
    bool? enabled,
    bool? isReplicationEnvironment,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SybaseConfigsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    serverName: serverName ?? this.serverName,
    databaseName: databaseName ?? this.databaseName,
    databaseFile: databaseFile ?? this.databaseFile,
    port: port ?? this.port,
    username: username ?? this.username,
    password: password ?? this.password,
    enabled: enabled ?? this.enabled,
    isReplicationEnvironment:
        isReplicationEnvironment ?? this.isReplicationEnvironment,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SybaseConfigsTableData copyWithCompanion(SybaseConfigsTableCompanion data) {
    return SybaseConfigsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      serverName: data.serverName.present
          ? data.serverName.value
          : this.serverName,
      databaseName: data.databaseName.present
          ? data.databaseName.value
          : this.databaseName,
      databaseFile: data.databaseFile.present
          ? data.databaseFile.value
          : this.databaseFile,
      port: data.port.present ? data.port.value : this.port,
      username: data.username.present ? data.username.value : this.username,
      password: data.password.present ? data.password.value : this.password,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      isReplicationEnvironment: data.isReplicationEnvironment.present
          ? data.isReplicationEnvironment.value
          : this.isReplicationEnvironment,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SybaseConfigsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('serverName: $serverName, ')
          ..write('databaseName: $databaseName, ')
          ..write('databaseFile: $databaseFile, ')
          ..write('port: $port, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('enabled: $enabled, ')
          ..write('isReplicationEnvironment: $isReplicationEnvironment, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    serverName,
    databaseName,
    databaseFile,
    port,
    username,
    password,
    enabled,
    isReplicationEnvironment,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SybaseConfigsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.serverName == this.serverName &&
          other.databaseName == this.databaseName &&
          other.databaseFile == this.databaseFile &&
          other.port == this.port &&
          other.username == this.username &&
          other.password == this.password &&
          other.enabled == this.enabled &&
          other.isReplicationEnvironment == this.isReplicationEnvironment &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SybaseConfigsTableCompanion
    extends UpdateCompanion<SybaseConfigsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> serverName;
  final Value<String> databaseName;
  final Value<String> databaseFile;
  final Value<int> port;
  final Value<String> username;
  final Value<String> password;
  final Value<bool> enabled;
  final Value<bool> isReplicationEnvironment;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SybaseConfigsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.serverName = const Value.absent(),
    this.databaseName = const Value.absent(),
    this.databaseFile = const Value.absent(),
    this.port = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.enabled = const Value.absent(),
    this.isReplicationEnvironment = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SybaseConfigsTableCompanion.insert({
    required String id,
    required String name,
    required String serverName,
    required String databaseName,
    required String databaseFile,
    this.port = const Value.absent(),
    required String username,
    required String password,
    this.enabled = const Value.absent(),
    this.isReplicationEnvironment = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       serverName = Value(serverName),
       databaseName = Value(databaseName),
       databaseFile = Value(databaseFile),
       username = Value(username),
       password = Value(password),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SybaseConfigsTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? serverName,
    Expression<String>? databaseName,
    Expression<String>? databaseFile,
    Expression<int>? port,
    Expression<String>? username,
    Expression<String>? password,
    Expression<bool>? enabled,
    Expression<bool>? isReplicationEnvironment,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (serverName != null) 'server_name': serverName,
      if (databaseName != null) 'database_name': databaseName,
      if (databaseFile != null) 'database_file': databaseFile,
      if (port != null) 'port': port,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (enabled != null) 'enabled': enabled,
      if (isReplicationEnvironment != null)
        'is_replication_environment': isReplicationEnvironment,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SybaseConfigsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? serverName,
    Value<String>? databaseName,
    Value<String>? databaseFile,
    Value<int>? port,
    Value<String>? username,
    Value<String>? password,
    Value<bool>? enabled,
    Value<bool>? isReplicationEnvironment,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SybaseConfigsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      serverName: serverName ?? this.serverName,
      databaseName: databaseName ?? this.databaseName,
      databaseFile: databaseFile ?? this.databaseFile,
      port: port ?? this.port,
      username: username ?? this.username,
      password: password ?? this.password,
      enabled: enabled ?? this.enabled,
      isReplicationEnvironment:
          isReplicationEnvironment ?? this.isReplicationEnvironment,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (serverName.present) {
      map['server_name'] = Variable<String>(serverName.value);
    }
    if (databaseName.present) {
      map['database_name'] = Variable<String>(databaseName.value);
    }
    if (databaseFile.present) {
      map['database_file'] = Variable<String>(databaseFile.value);
    }
    if (port.present) {
      map['port'] = Variable<int>(port.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (isReplicationEnvironment.present) {
      map['is_replication_environment'] = Variable<bool>(
        isReplicationEnvironment.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SybaseConfigsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('serverName: $serverName, ')
          ..write('databaseName: $databaseName, ')
          ..write('databaseFile: $databaseFile, ')
          ..write('port: $port, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('enabled: $enabled, ')
          ..write('isReplicationEnvironment: $isReplicationEnvironment, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PostgresConfigsTableTable extends PostgresConfigsTable
    with TableInfo<$PostgresConfigsTableTable, PostgresConfigsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PostgresConfigsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _hostMeta = const VerificationMeta('host');
  @override
  late final GeneratedColumn<String> host = GeneratedColumn<String>(
    'host',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _databaseMeta = const VerificationMeta(
    'database',
  );
  @override
  late final GeneratedColumn<String> database = GeneratedColumn<String>(
    'database',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portMeta = const VerificationMeta('port');
  @override
  late final GeneratedColumn<int> port = GeneratedColumn<int>(
    'port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5432),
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    host,
    database,
    username,
    password,
    port,
    enabled,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'postgres_configs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PostgresConfigsTableData> instance, {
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
    if (data.containsKey('host')) {
      context.handle(
        _hostMeta,
        host.isAcceptableOrUnknown(data['host']!, _hostMeta),
      );
    } else if (isInserting) {
      context.missing(_hostMeta);
    }
    if (data.containsKey('database')) {
      context.handle(
        _databaseMeta,
        database.isAcceptableOrUnknown(data['database']!, _databaseMeta),
      );
    } else if (isInserting) {
      context.missing(_databaseMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('port')) {
      context.handle(
        _portMeta,
        port.isAcceptableOrUnknown(data['port']!, _portMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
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
  PostgresConfigsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PostgresConfigsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      host: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}host'],
      )!,
      database: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      )!,
      port: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}port'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PostgresConfigsTableTable createAlias(String alias) {
    return $PostgresConfigsTableTable(attachedDatabase, alias);
  }
}

class PostgresConfigsTableData extends DataClass
    implements Insertable<PostgresConfigsTableData> {
  final String id;
  final String name;
  final String host;
  final String database;
  final String username;
  final String password;
  final int port;
  final bool enabled;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PostgresConfigsTableData({
    required this.id,
    required this.name,
    required this.host,
    required this.database,
    required this.username,
    required this.password,
    required this.port,
    required this.enabled,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['host'] = Variable<String>(host);
    map['database'] = Variable<String>(database);
    map['username'] = Variable<String>(username);
    map['password'] = Variable<String>(password);
    map['port'] = Variable<int>(port);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PostgresConfigsTableCompanion toCompanion(bool nullToAbsent) {
    return PostgresConfigsTableCompanion(
      id: Value(id),
      name: Value(name),
      host: Value(host),
      database: Value(database),
      username: Value(username),
      password: Value(password),
      port: Value(port),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PostgresConfigsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PostgresConfigsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      host: serializer.fromJson<String>(json['host']),
      database: serializer.fromJson<String>(json['database']),
      username: serializer.fromJson<String>(json['username']),
      password: serializer.fromJson<String>(json['password']),
      port: serializer.fromJson<int>(json['port']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'host': serializer.toJson<String>(host),
      'database': serializer.toJson<String>(database),
      'username': serializer.toJson<String>(username),
      'password': serializer.toJson<String>(password),
      'port': serializer.toJson<int>(port),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PostgresConfigsTableData copyWith({
    String? id,
    String? name,
    String? host,
    String? database,
    String? username,
    String? password,
    int? port,
    bool? enabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PostgresConfigsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    host: host ?? this.host,
    database: database ?? this.database,
    username: username ?? this.username,
    password: password ?? this.password,
    port: port ?? this.port,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PostgresConfigsTableData copyWithCompanion(
    PostgresConfigsTableCompanion data,
  ) {
    return PostgresConfigsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      host: data.host.present ? data.host.value : this.host,
      database: data.database.present ? data.database.value : this.database,
      username: data.username.present ? data.username.value : this.username,
      password: data.password.present ? data.password.value : this.password,
      port: data.port.present ? data.port.value : this.port,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PostgresConfigsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('host: $host, ')
          ..write('database: $database, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('port: $port, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    host,
    database,
    username,
    password,
    port,
    enabled,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PostgresConfigsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.host == this.host &&
          other.database == this.database &&
          other.username == this.username &&
          other.password == this.password &&
          other.port == this.port &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PostgresConfigsTableCompanion
    extends UpdateCompanion<PostgresConfigsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> host;
  final Value<String> database;
  final Value<String> username;
  final Value<String> password;
  final Value<int> port;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PostgresConfigsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.host = const Value.absent(),
    this.database = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.port = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PostgresConfigsTableCompanion.insert({
    required String id,
    required String name,
    required String host,
    required String database,
    required String username,
    required String password,
    this.port = const Value.absent(),
    this.enabled = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       host = Value(host),
       database = Value(database),
       username = Value(username),
       password = Value(password),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PostgresConfigsTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? host,
    Expression<String>? database,
    Expression<String>? username,
    Expression<String>? password,
    Expression<int>? port,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (host != null) 'host': host,
      if (database != null) 'database': database,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (port != null) 'port': port,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PostgresConfigsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? host,
    Value<String>? database,
    Value<String>? username,
    Value<String>? password,
    Value<int>? port,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PostgresConfigsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      host: host ?? this.host,
      database: database ?? this.database,
      username: username ?? this.username,
      password: password ?? this.password,
      port: port ?? this.port,
      enabled: enabled ?? this.enabled,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (host.present) {
      map['host'] = Variable<String>(host.value);
    }
    if (database.present) {
      map['database'] = Variable<String>(database.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (port.present) {
      map['port'] = Variable<int>(port.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PostgresConfigsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('host: $host, ')
          ..write('database: $database, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('port: $port, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FirebirdConfigsTableTable extends FirebirdConfigsTable
    with TableInfo<$FirebirdConfigsTableTable, FirebirdConfigsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FirebirdConfigsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _hostMeta = const VerificationMeta('host');
  @override
  late final GeneratedColumn<String> host = GeneratedColumn<String>(
    'host',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portMeta = const VerificationMeta('port');
  @override
  late final GeneratedColumn<int> port = GeneratedColumn<int>(
    'port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3050),
  );
  static const VerificationMeta _databaseFileMeta = const VerificationMeta(
    'databaseFile',
  );
  @override
  late final GeneratedColumn<String> databaseFile = GeneratedColumn<String>(
    'database_file',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aliasNameMeta = const VerificationMeta(
    'aliasName',
  );
  @override
  late final GeneratedColumn<String> aliasName = GeneratedColumn<String>(
    'alias_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _useEmbeddedMeta = const VerificationMeta(
    'useEmbedded',
  );
  @override
  late final GeneratedColumn<bool> useEmbedded = GeneratedColumn<bool>(
    'use_embedded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("use_embedded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _clientLibraryPathMeta = const VerificationMeta(
    'clientLibraryPath',
  );
  @override
  late final GeneratedColumn<String> clientLibraryPath =
      GeneratedColumn<String>(
        'client_library_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _serverVersionHintMeta = const VerificationMeta(
    'serverVersionHint',
  );
  @override
  late final GeneratedColumn<String> serverVersionHint =
      GeneratedColumn<String>(
        'server_version_hint',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('auto'),
      );
  static const VerificationMeta _serviceManagerModeMeta =
      const VerificationMeta('serviceManagerMode');
  @override
  late final GeneratedColumn<String> serviceManagerMode =
      GeneratedColumn<String>(
        'service_manager_mode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('auto'),
      );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cryptKeyMeta = const VerificationMeta(
    'cryptKey',
  );
  @override
  late final GeneratedColumn<String> cryptKey = GeneratedColumn<String>(
    'crypt_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    host,
    port,
    databaseFile,
    aliasName,
    useEmbedded,
    clientLibraryPath,
    serverVersionHint,
    serviceManagerMode,
    username,
    password,
    cryptKey,
    enabled,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'firebird_configs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FirebirdConfigsTableData> instance, {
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
    if (data.containsKey('host')) {
      context.handle(
        _hostMeta,
        host.isAcceptableOrUnknown(data['host']!, _hostMeta),
      );
    } else if (isInserting) {
      context.missing(_hostMeta);
    }
    if (data.containsKey('port')) {
      context.handle(
        _portMeta,
        port.isAcceptableOrUnknown(data['port']!, _portMeta),
      );
    }
    if (data.containsKey('database_file')) {
      context.handle(
        _databaseFileMeta,
        databaseFile.isAcceptableOrUnknown(
          data['database_file']!,
          _databaseFileMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_databaseFileMeta);
    }
    if (data.containsKey('alias_name')) {
      context.handle(
        _aliasNameMeta,
        aliasName.isAcceptableOrUnknown(data['alias_name']!, _aliasNameMeta),
      );
    }
    if (data.containsKey('use_embedded')) {
      context.handle(
        _useEmbeddedMeta,
        useEmbedded.isAcceptableOrUnknown(
          data['use_embedded']!,
          _useEmbeddedMeta,
        ),
      );
    }
    if (data.containsKey('client_library_path')) {
      context.handle(
        _clientLibraryPathMeta,
        clientLibraryPath.isAcceptableOrUnknown(
          data['client_library_path']!,
          _clientLibraryPathMeta,
        ),
      );
    }
    if (data.containsKey('server_version_hint')) {
      context.handle(
        _serverVersionHintMeta,
        serverVersionHint.isAcceptableOrUnknown(
          data['server_version_hint']!,
          _serverVersionHintMeta,
        ),
      );
    }
    if (data.containsKey('service_manager_mode')) {
      context.handle(
        _serviceManagerModeMeta,
        serviceManagerMode.isAcceptableOrUnknown(
          data['service_manager_mode']!,
          _serviceManagerModeMeta,
        ),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('crypt_key')) {
      context.handle(
        _cryptKeyMeta,
        cryptKey.isAcceptableOrUnknown(data['crypt_key']!, _cryptKeyMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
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
  FirebirdConfigsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FirebirdConfigsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      host: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}host'],
      )!,
      port: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}port'],
      )!,
      databaseFile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database_file'],
      )!,
      aliasName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alias_name'],
      ),
      useEmbedded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}use_embedded'],
      )!,
      clientLibraryPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_library_path'],
      ),
      serverVersionHint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_version_hint'],
      )!,
      serviceManagerMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_manager_mode'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      )!,
      cryptKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crypt_key'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FirebirdConfigsTableTable createAlias(String alias) {
    return $FirebirdConfigsTableTable(attachedDatabase, alias);
  }
}

class FirebirdConfigsTableData extends DataClass
    implements Insertable<FirebirdConfigsTableData> {
  final String id;
  final String name;
  final String host;
  final int port;
  final String databaseFile;
  final String? aliasName;
  final bool useEmbedded;
  final String? clientLibraryPath;
  final String serverVersionHint;
  final String serviceManagerMode;
  final String username;
  final String password;
  final String cryptKey;
  final bool enabled;
  final DateTime createdAt;
  final DateTime updatedAt;
  const FirebirdConfigsTableData({
    required this.id,
    required this.name,
    required this.host,
    required this.port,
    required this.databaseFile,
    this.aliasName,
    required this.useEmbedded,
    this.clientLibraryPath,
    required this.serverVersionHint,
    required this.serviceManagerMode,
    required this.username,
    required this.password,
    required this.cryptKey,
    required this.enabled,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['host'] = Variable<String>(host);
    map['port'] = Variable<int>(port);
    map['database_file'] = Variable<String>(databaseFile);
    if (!nullToAbsent || aliasName != null) {
      map['alias_name'] = Variable<String>(aliasName);
    }
    map['use_embedded'] = Variable<bool>(useEmbedded);
    if (!nullToAbsent || clientLibraryPath != null) {
      map['client_library_path'] = Variable<String>(clientLibraryPath);
    }
    map['server_version_hint'] = Variable<String>(serverVersionHint);
    map['service_manager_mode'] = Variable<String>(serviceManagerMode);
    map['username'] = Variable<String>(username);
    map['password'] = Variable<String>(password);
    map['crypt_key'] = Variable<String>(cryptKey);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FirebirdConfigsTableCompanion toCompanion(bool nullToAbsent) {
    return FirebirdConfigsTableCompanion(
      id: Value(id),
      name: Value(name),
      host: Value(host),
      port: Value(port),
      databaseFile: Value(databaseFile),
      aliasName: aliasName == null && nullToAbsent
          ? const Value.absent()
          : Value(aliasName),
      useEmbedded: Value(useEmbedded),
      clientLibraryPath: clientLibraryPath == null && nullToAbsent
          ? const Value.absent()
          : Value(clientLibraryPath),
      serverVersionHint: Value(serverVersionHint),
      serviceManagerMode: Value(serviceManagerMode),
      username: Value(username),
      password: Value(password),
      cryptKey: Value(cryptKey),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FirebirdConfigsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FirebirdConfigsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      host: serializer.fromJson<String>(json['host']),
      port: serializer.fromJson<int>(json['port']),
      databaseFile: serializer.fromJson<String>(json['databaseFile']),
      aliasName: serializer.fromJson<String?>(json['aliasName']),
      useEmbedded: serializer.fromJson<bool>(json['useEmbedded']),
      clientLibraryPath: serializer.fromJson<String?>(
        json['clientLibraryPath'],
      ),
      serverVersionHint: serializer.fromJson<String>(json['serverVersionHint']),
      serviceManagerMode: serializer.fromJson<String>(
        json['serviceManagerMode'],
      ),
      username: serializer.fromJson<String>(json['username']),
      password: serializer.fromJson<String>(json['password']),
      cryptKey: serializer.fromJson<String>(json['cryptKey']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'host': serializer.toJson<String>(host),
      'port': serializer.toJson<int>(port),
      'databaseFile': serializer.toJson<String>(databaseFile),
      'aliasName': serializer.toJson<String?>(aliasName),
      'useEmbedded': serializer.toJson<bool>(useEmbedded),
      'clientLibraryPath': serializer.toJson<String?>(clientLibraryPath),
      'serverVersionHint': serializer.toJson<String>(serverVersionHint),
      'serviceManagerMode': serializer.toJson<String>(serviceManagerMode),
      'username': serializer.toJson<String>(username),
      'password': serializer.toJson<String>(password),
      'cryptKey': serializer.toJson<String>(cryptKey),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FirebirdConfigsTableData copyWith({
    String? id,
    String? name,
    String? host,
    int? port,
    String? databaseFile,
    Value<String?> aliasName = const Value.absent(),
    bool? useEmbedded,
    Value<String?> clientLibraryPath = const Value.absent(),
    String? serverVersionHint,
    String? serviceManagerMode,
    String? username,
    String? password,
    String? cryptKey,
    bool? enabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => FirebirdConfigsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    host: host ?? this.host,
    port: port ?? this.port,
    databaseFile: databaseFile ?? this.databaseFile,
    aliasName: aliasName.present ? aliasName.value : this.aliasName,
    useEmbedded: useEmbedded ?? this.useEmbedded,
    clientLibraryPath: clientLibraryPath.present
        ? clientLibraryPath.value
        : this.clientLibraryPath,
    serverVersionHint: serverVersionHint ?? this.serverVersionHint,
    serviceManagerMode: serviceManagerMode ?? this.serviceManagerMode,
    username: username ?? this.username,
    password: password ?? this.password,
    cryptKey: cryptKey ?? this.cryptKey,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FirebirdConfigsTableData copyWithCompanion(
    FirebirdConfigsTableCompanion data,
  ) {
    return FirebirdConfigsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      host: data.host.present ? data.host.value : this.host,
      port: data.port.present ? data.port.value : this.port,
      databaseFile: data.databaseFile.present
          ? data.databaseFile.value
          : this.databaseFile,
      aliasName: data.aliasName.present ? data.aliasName.value : this.aliasName,
      useEmbedded: data.useEmbedded.present
          ? data.useEmbedded.value
          : this.useEmbedded,
      clientLibraryPath: data.clientLibraryPath.present
          ? data.clientLibraryPath.value
          : this.clientLibraryPath,
      serverVersionHint: data.serverVersionHint.present
          ? data.serverVersionHint.value
          : this.serverVersionHint,
      serviceManagerMode: data.serviceManagerMode.present
          ? data.serviceManagerMode.value
          : this.serviceManagerMode,
      username: data.username.present ? data.username.value : this.username,
      password: data.password.present ? data.password.value : this.password,
      cryptKey: data.cryptKey.present ? data.cryptKey.value : this.cryptKey,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FirebirdConfigsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('databaseFile: $databaseFile, ')
          ..write('aliasName: $aliasName, ')
          ..write('useEmbedded: $useEmbedded, ')
          ..write('clientLibraryPath: $clientLibraryPath, ')
          ..write('serverVersionHint: $serverVersionHint, ')
          ..write('serviceManagerMode: $serviceManagerMode, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('cryptKey: $cryptKey, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    host,
    port,
    databaseFile,
    aliasName,
    useEmbedded,
    clientLibraryPath,
    serverVersionHint,
    serviceManagerMode,
    username,
    password,
    cryptKey,
    enabled,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FirebirdConfigsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.host == this.host &&
          other.port == this.port &&
          other.databaseFile == this.databaseFile &&
          other.aliasName == this.aliasName &&
          other.useEmbedded == this.useEmbedded &&
          other.clientLibraryPath == this.clientLibraryPath &&
          other.serverVersionHint == this.serverVersionHint &&
          other.serviceManagerMode == this.serviceManagerMode &&
          other.username == this.username &&
          other.password == this.password &&
          other.cryptKey == this.cryptKey &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FirebirdConfigsTableCompanion
    extends UpdateCompanion<FirebirdConfigsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> host;
  final Value<int> port;
  final Value<String> databaseFile;
  final Value<String?> aliasName;
  final Value<bool> useEmbedded;
  final Value<String?> clientLibraryPath;
  final Value<String> serverVersionHint;
  final Value<String> serviceManagerMode;
  final Value<String> username;
  final Value<String> password;
  final Value<String> cryptKey;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const FirebirdConfigsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.host = const Value.absent(),
    this.port = const Value.absent(),
    this.databaseFile = const Value.absent(),
    this.aliasName = const Value.absent(),
    this.useEmbedded = const Value.absent(),
    this.clientLibraryPath = const Value.absent(),
    this.serverVersionHint = const Value.absent(),
    this.serviceManagerMode = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.cryptKey = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FirebirdConfigsTableCompanion.insert({
    required String id,
    required String name,
    required String host,
    this.port = const Value.absent(),
    required String databaseFile,
    this.aliasName = const Value.absent(),
    this.useEmbedded = const Value.absent(),
    this.clientLibraryPath = const Value.absent(),
    this.serverVersionHint = const Value.absent(),
    this.serviceManagerMode = const Value.absent(),
    required String username,
    required String password,
    this.cryptKey = const Value.absent(),
    this.enabled = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       host = Value(host),
       databaseFile = Value(databaseFile),
       username = Value(username),
       password = Value(password),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<FirebirdConfigsTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? host,
    Expression<int>? port,
    Expression<String>? databaseFile,
    Expression<String>? aliasName,
    Expression<bool>? useEmbedded,
    Expression<String>? clientLibraryPath,
    Expression<String>? serverVersionHint,
    Expression<String>? serviceManagerMode,
    Expression<String>? username,
    Expression<String>? password,
    Expression<String>? cryptKey,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (host != null) 'host': host,
      if (port != null) 'port': port,
      if (databaseFile != null) 'database_file': databaseFile,
      if (aliasName != null) 'alias_name': aliasName,
      if (useEmbedded != null) 'use_embedded': useEmbedded,
      if (clientLibraryPath != null) 'client_library_path': clientLibraryPath,
      if (serverVersionHint != null) 'server_version_hint': serverVersionHint,
      if (serviceManagerMode != null)
        'service_manager_mode': serviceManagerMode,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (cryptKey != null) 'crypt_key': cryptKey,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FirebirdConfigsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? host,
    Value<int>? port,
    Value<String>? databaseFile,
    Value<String?>? aliasName,
    Value<bool>? useEmbedded,
    Value<String?>? clientLibraryPath,
    Value<String>? serverVersionHint,
    Value<String>? serviceManagerMode,
    Value<String>? username,
    Value<String>? password,
    Value<String>? cryptKey,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return FirebirdConfigsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      host: host ?? this.host,
      port: port ?? this.port,
      databaseFile: databaseFile ?? this.databaseFile,
      aliasName: aliasName ?? this.aliasName,
      useEmbedded: useEmbedded ?? this.useEmbedded,
      clientLibraryPath: clientLibraryPath ?? this.clientLibraryPath,
      serverVersionHint: serverVersionHint ?? this.serverVersionHint,
      serviceManagerMode: serviceManagerMode ?? this.serviceManagerMode,
      username: username ?? this.username,
      password: password ?? this.password,
      cryptKey: cryptKey ?? this.cryptKey,
      enabled: enabled ?? this.enabled,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (host.present) {
      map['host'] = Variable<String>(host.value);
    }
    if (port.present) {
      map['port'] = Variable<int>(port.value);
    }
    if (databaseFile.present) {
      map['database_file'] = Variable<String>(databaseFile.value);
    }
    if (aliasName.present) {
      map['alias_name'] = Variable<String>(aliasName.value);
    }
    if (useEmbedded.present) {
      map['use_embedded'] = Variable<bool>(useEmbedded.value);
    }
    if (clientLibraryPath.present) {
      map['client_library_path'] = Variable<String>(clientLibraryPath.value);
    }
    if (serverVersionHint.present) {
      map['server_version_hint'] = Variable<String>(serverVersionHint.value);
    }
    if (serviceManagerMode.present) {
      map['service_manager_mode'] = Variable<String>(serviceManagerMode.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (cryptKey.present) {
      map['crypt_key'] = Variable<String>(cryptKey.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FirebirdConfigsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('databaseFile: $databaseFile, ')
          ..write('aliasName: $aliasName, ')
          ..write('useEmbedded: $useEmbedded, ')
          ..write('clientLibraryPath: $clientLibraryPath, ')
          ..write('serverVersionHint: $serverVersionHint, ')
          ..write('serviceManagerMode: $serviceManagerMode, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('cryptKey: $cryptKey, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BackupDestinationsTableTable extends BackupDestinationsTable
    with TableInfo<$BackupDestinationsTableTable, BackupDestinationsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupDestinationsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _configMeta = const VerificationMeta('config');
  @override
  late final GeneratedColumn<String> config = GeneratedColumn<String>(
    'config',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    config,
    enabled,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_destinations_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupDestinationsTableData> instance, {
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
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('config')) {
      context.handle(
        _configMeta,
        config.isAcceptableOrUnknown(data['config']!, _configMeta),
      );
    } else if (isInserting) {
      context.missing(_configMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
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
  BackupDestinationsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupDestinationsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      config: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}config'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BackupDestinationsTableTable createAlias(String alias) {
    return $BackupDestinationsTableTable(attachedDatabase, alias);
  }
}

class BackupDestinationsTableData extends DataClass
    implements Insertable<BackupDestinationsTableData> {
  final String id;
  final String name;
  final String type;
  final String config;
  final bool enabled;
  final DateTime createdAt;
  final DateTime updatedAt;
  const BackupDestinationsTableData({
    required this.id,
    required this.name,
    required this.type,
    required this.config,
    required this.enabled,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['config'] = Variable<String>(config);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BackupDestinationsTableCompanion toCompanion(bool nullToAbsent) {
    return BackupDestinationsTableCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      config: Value(config),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BackupDestinationsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupDestinationsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      config: serializer.fromJson<String>(json['config']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'config': serializer.toJson<String>(config),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  BackupDestinationsTableData copyWith({
    String? id,
    String? name,
    String? type,
    String? config,
    bool? enabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => BackupDestinationsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    config: config ?? this.config,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BackupDestinationsTableData copyWithCompanion(
    BackupDestinationsTableCompanion data,
  ) {
    return BackupDestinationsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      config: data.config.present ? data.config.value : this.config,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupDestinationsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('config: $config, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, type, config, enabled, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupDestinationsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.config == this.config &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BackupDestinationsTableCompanion
    extends UpdateCompanion<BackupDestinationsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> config;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const BackupDestinationsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.config = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BackupDestinationsTableCompanion.insert({
    required String id,
    required String name,
    required String type,
    required String config,
    this.enabled = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type),
       config = Value(config),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BackupDestinationsTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? config,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (config != null) 'config': config,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BackupDestinationsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String>? config,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return BackupDestinationsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      config: config ?? this.config,
      enabled: enabled ?? this.enabled,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (config.present) {
      map['config'] = Variable<String>(config.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupDestinationsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('config: $config, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SchedulesTableTable extends SchedulesTable
    with TableInfo<$SchedulesTableTable, SchedulesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SchedulesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _databaseConfigIdMeta = const VerificationMeta(
    'databaseConfigId',
  );
  @override
  late final GeneratedColumn<String> databaseConfigId = GeneratedColumn<String>(
    'database_config_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _databaseTypeMeta = const VerificationMeta(
    'databaseType',
  );
  @override
  late final GeneratedColumn<String> databaseType = GeneratedColumn<String>(
    'database_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleTypeMeta = const VerificationMeta(
    'scheduleType',
  );
  @override
  late final GeneratedColumn<String> scheduleType = GeneratedColumn<String>(
    'schedule_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleConfigMeta = const VerificationMeta(
    'scheduleConfig',
  );
  @override
  late final GeneratedColumn<String> scheduleConfig = GeneratedColumn<String>(
    'schedule_config',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _destinationIdsMeta = const VerificationMeta(
    'destinationIds',
  );
  @override
  late final GeneratedColumn<String> destinationIds = GeneratedColumn<String>(
    'destination_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backupFolderMeta = const VerificationMeta(
    'backupFolder',
  );
  @override
  late final GeneratedColumn<String> backupFolder = GeneratedColumn<String>(
    'backup_folder',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _backupTypeMeta = const VerificationMeta(
    'backupType',
  );
  @override
  late final GeneratedColumn<String> backupType = GeneratedColumn<String>(
    'backup_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('full'),
  );
  static const VerificationMeta _truncateLogMeta = const VerificationMeta(
    'truncateLog',
  );
  @override
  late final GeneratedColumn<bool> truncateLog = GeneratedColumn<bool>(
    'truncate_log',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("truncate_log" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _compressBackupMeta = const VerificationMeta(
    'compressBackup',
  );
  @override
  late final GeneratedColumn<bool> compressBackup = GeneratedColumn<bool>(
    'compress_backup',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("compress_backup" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _compressionFormatMeta = const VerificationMeta(
    'compressionFormat',
  );
  @override
  late final GeneratedColumn<String> compressionFormat =
      GeneratedColumn<String>(
        'compression_format',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('zip'),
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
  static const VerificationMeta _enableChecksumMeta = const VerificationMeta(
    'enableChecksum',
  );
  @override
  late final GeneratedColumn<bool> enableChecksum = GeneratedColumn<bool>(
    'enable_checksum',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enable_checksum" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _verifyAfterBackupMeta = const VerificationMeta(
    'verifyAfterBackup',
  );
  @override
  late final GeneratedColumn<bool> verifyAfterBackup = GeneratedColumn<bool>(
    'verify_after_backup',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("verify_after_backup" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _postBackupScriptMeta = const VerificationMeta(
    'postBackupScript',
  );
  @override
  late final GeneratedColumn<String> postBackupScript = GeneratedColumn<String>(
    'post_backup_script',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastRunAtMeta = const VerificationMeta(
    'lastRunAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastRunAt = GeneratedColumn<DateTime>(
    'last_run_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextRunAtMeta = const VerificationMeta(
    'nextRunAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextRunAt = GeneratedColumn<DateTime>(
    'next_run_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backupTimeoutSecondsMeta =
      const VerificationMeta('backupTimeoutSeconds');
  @override
  late final GeneratedColumn<int> backupTimeoutSeconds = GeneratedColumn<int>(
    'backup_timeout_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7200),
  );
  static const VerificationMeta _verifyTimeoutSecondsMeta =
      const VerificationMeta('verifyTimeoutSeconds');
  @override
  late final GeneratedColumn<int> verifyTimeoutSeconds = GeneratedColumn<int>(
    'verify_timeout_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1800),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    databaseConfigId,
    databaseType,
    scheduleType,
    scheduleConfig,
    destinationIds,
    backupFolder,
    backupType,
    truncateLog,
    compressBackup,
    compressionFormat,
    enabled,
    enableChecksum,
    verifyAfterBackup,
    postBackupScript,
    lastRunAt,
    nextRunAt,
    backupTimeoutSeconds,
    verifyTimeoutSeconds,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schedules_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SchedulesTableData> instance, {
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
    if (data.containsKey('database_config_id')) {
      context.handle(
        _databaseConfigIdMeta,
        databaseConfigId.isAcceptableOrUnknown(
          data['database_config_id']!,
          _databaseConfigIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_databaseConfigIdMeta);
    }
    if (data.containsKey('database_type')) {
      context.handle(
        _databaseTypeMeta,
        databaseType.isAcceptableOrUnknown(
          data['database_type']!,
          _databaseTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_databaseTypeMeta);
    }
    if (data.containsKey('schedule_type')) {
      context.handle(
        _scheduleTypeMeta,
        scheduleType.isAcceptableOrUnknown(
          data['schedule_type']!,
          _scheduleTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduleTypeMeta);
    }
    if (data.containsKey('schedule_config')) {
      context.handle(
        _scheduleConfigMeta,
        scheduleConfig.isAcceptableOrUnknown(
          data['schedule_config']!,
          _scheduleConfigMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduleConfigMeta);
    }
    if (data.containsKey('destination_ids')) {
      context.handle(
        _destinationIdsMeta,
        destinationIds.isAcceptableOrUnknown(
          data['destination_ids']!,
          _destinationIdsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destinationIdsMeta);
    }
    if (data.containsKey('backup_folder')) {
      context.handle(
        _backupFolderMeta,
        backupFolder.isAcceptableOrUnknown(
          data['backup_folder']!,
          _backupFolderMeta,
        ),
      );
    }
    if (data.containsKey('backup_type')) {
      context.handle(
        _backupTypeMeta,
        backupType.isAcceptableOrUnknown(data['backup_type']!, _backupTypeMeta),
      );
    }
    if (data.containsKey('truncate_log')) {
      context.handle(
        _truncateLogMeta,
        truncateLog.isAcceptableOrUnknown(
          data['truncate_log']!,
          _truncateLogMeta,
        ),
      );
    }
    if (data.containsKey('compress_backup')) {
      context.handle(
        _compressBackupMeta,
        compressBackup.isAcceptableOrUnknown(
          data['compress_backup']!,
          _compressBackupMeta,
        ),
      );
    }
    if (data.containsKey('compression_format')) {
      context.handle(
        _compressionFormatMeta,
        compressionFormat.isAcceptableOrUnknown(
          data['compression_format']!,
          _compressionFormatMeta,
        ),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('enable_checksum')) {
      context.handle(
        _enableChecksumMeta,
        enableChecksum.isAcceptableOrUnknown(
          data['enable_checksum']!,
          _enableChecksumMeta,
        ),
      );
    }
    if (data.containsKey('verify_after_backup')) {
      context.handle(
        _verifyAfterBackupMeta,
        verifyAfterBackup.isAcceptableOrUnknown(
          data['verify_after_backup']!,
          _verifyAfterBackupMeta,
        ),
      );
    }
    if (data.containsKey('post_backup_script')) {
      context.handle(
        _postBackupScriptMeta,
        postBackupScript.isAcceptableOrUnknown(
          data['post_backup_script']!,
          _postBackupScriptMeta,
        ),
      );
    }
    if (data.containsKey('last_run_at')) {
      context.handle(
        _lastRunAtMeta,
        lastRunAt.isAcceptableOrUnknown(data['last_run_at']!, _lastRunAtMeta),
      );
    }
    if (data.containsKey('next_run_at')) {
      context.handle(
        _nextRunAtMeta,
        nextRunAt.isAcceptableOrUnknown(data['next_run_at']!, _nextRunAtMeta),
      );
    }
    if (data.containsKey('backup_timeout_seconds')) {
      context.handle(
        _backupTimeoutSecondsMeta,
        backupTimeoutSeconds.isAcceptableOrUnknown(
          data['backup_timeout_seconds']!,
          _backupTimeoutSecondsMeta,
        ),
      );
    }
    if (data.containsKey('verify_timeout_seconds')) {
      context.handle(
        _verifyTimeoutSecondsMeta,
        verifyTimeoutSeconds.isAcceptableOrUnknown(
          data['verify_timeout_seconds']!,
          _verifyTimeoutSecondsMeta,
        ),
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
  SchedulesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SchedulesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      databaseConfigId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database_config_id'],
      )!,
      databaseType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database_type'],
      )!,
      scheduleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_type'],
      )!,
      scheduleConfig: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_config'],
      )!,
      destinationIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_ids'],
      )!,
      backupFolder: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_folder'],
      )!,
      backupType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_type'],
      )!,
      truncateLog: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}truncate_log'],
      )!,
      compressBackup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}compress_backup'],
      )!,
      compressionFormat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}compression_format'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      enableChecksum: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enable_checksum'],
      )!,
      verifyAfterBackup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}verify_after_backup'],
      )!,
      postBackupScript: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}post_backup_script'],
      ),
      lastRunAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_run_at'],
      ),
      nextRunAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_run_at'],
      ),
      backupTimeoutSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}backup_timeout_seconds'],
      )!,
      verifyTimeoutSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}verify_timeout_seconds'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SchedulesTableTable createAlias(String alias) {
    return $SchedulesTableTable(attachedDatabase, alias);
  }
}

class SchedulesTableData extends DataClass
    implements Insertable<SchedulesTableData> {
  final String id;
  final String name;
  final String databaseConfigId;
  final String databaseType;
  final String scheduleType;
  final String scheduleConfig;
  final String destinationIds;
  final String backupFolder;
  final String backupType;
  final bool truncateLog;
  final bool compressBackup;
  final String compressionFormat;
  final bool enabled;
  final bool enableChecksum;
  final bool verifyAfterBackup;
  final String? postBackupScript;
  final DateTime? lastRunAt;
  final DateTime? nextRunAt;
  final int backupTimeoutSeconds;
  final int verifyTimeoutSeconds;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SchedulesTableData({
    required this.id,
    required this.name,
    required this.databaseConfigId,
    required this.databaseType,
    required this.scheduleType,
    required this.scheduleConfig,
    required this.destinationIds,
    required this.backupFolder,
    required this.backupType,
    required this.truncateLog,
    required this.compressBackup,
    required this.compressionFormat,
    required this.enabled,
    required this.enableChecksum,
    required this.verifyAfterBackup,
    this.postBackupScript,
    this.lastRunAt,
    this.nextRunAt,
    required this.backupTimeoutSeconds,
    required this.verifyTimeoutSeconds,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['database_config_id'] = Variable<String>(databaseConfigId);
    map['database_type'] = Variable<String>(databaseType);
    map['schedule_type'] = Variable<String>(scheduleType);
    map['schedule_config'] = Variable<String>(scheduleConfig);
    map['destination_ids'] = Variable<String>(destinationIds);
    map['backup_folder'] = Variable<String>(backupFolder);
    map['backup_type'] = Variable<String>(backupType);
    map['truncate_log'] = Variable<bool>(truncateLog);
    map['compress_backup'] = Variable<bool>(compressBackup);
    map['compression_format'] = Variable<String>(compressionFormat);
    map['enabled'] = Variable<bool>(enabled);
    map['enable_checksum'] = Variable<bool>(enableChecksum);
    map['verify_after_backup'] = Variable<bool>(verifyAfterBackup);
    if (!nullToAbsent || postBackupScript != null) {
      map['post_backup_script'] = Variable<String>(postBackupScript);
    }
    if (!nullToAbsent || lastRunAt != null) {
      map['last_run_at'] = Variable<DateTime>(lastRunAt);
    }
    if (!nullToAbsent || nextRunAt != null) {
      map['next_run_at'] = Variable<DateTime>(nextRunAt);
    }
    map['backup_timeout_seconds'] = Variable<int>(backupTimeoutSeconds);
    map['verify_timeout_seconds'] = Variable<int>(verifyTimeoutSeconds);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SchedulesTableCompanion toCompanion(bool nullToAbsent) {
    return SchedulesTableCompanion(
      id: Value(id),
      name: Value(name),
      databaseConfigId: Value(databaseConfigId),
      databaseType: Value(databaseType),
      scheduleType: Value(scheduleType),
      scheduleConfig: Value(scheduleConfig),
      destinationIds: Value(destinationIds),
      backupFolder: Value(backupFolder),
      backupType: Value(backupType),
      truncateLog: Value(truncateLog),
      compressBackup: Value(compressBackup),
      compressionFormat: Value(compressionFormat),
      enabled: Value(enabled),
      enableChecksum: Value(enableChecksum),
      verifyAfterBackup: Value(verifyAfterBackup),
      postBackupScript: postBackupScript == null && nullToAbsent
          ? const Value.absent()
          : Value(postBackupScript),
      lastRunAt: lastRunAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastRunAt),
      nextRunAt: nextRunAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRunAt),
      backupTimeoutSeconds: Value(backupTimeoutSeconds),
      verifyTimeoutSeconds: Value(verifyTimeoutSeconds),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SchedulesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SchedulesTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      databaseConfigId: serializer.fromJson<String>(json['databaseConfigId']),
      databaseType: serializer.fromJson<String>(json['databaseType']),
      scheduleType: serializer.fromJson<String>(json['scheduleType']),
      scheduleConfig: serializer.fromJson<String>(json['scheduleConfig']),
      destinationIds: serializer.fromJson<String>(json['destinationIds']),
      backupFolder: serializer.fromJson<String>(json['backupFolder']),
      backupType: serializer.fromJson<String>(json['backupType']),
      truncateLog: serializer.fromJson<bool>(json['truncateLog']),
      compressBackup: serializer.fromJson<bool>(json['compressBackup']),
      compressionFormat: serializer.fromJson<String>(json['compressionFormat']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      enableChecksum: serializer.fromJson<bool>(json['enableChecksum']),
      verifyAfterBackup: serializer.fromJson<bool>(json['verifyAfterBackup']),
      postBackupScript: serializer.fromJson<String?>(json['postBackupScript']),
      lastRunAt: serializer.fromJson<DateTime?>(json['lastRunAt']),
      nextRunAt: serializer.fromJson<DateTime?>(json['nextRunAt']),
      backupTimeoutSeconds: serializer.fromJson<int>(
        json['backupTimeoutSeconds'],
      ),
      verifyTimeoutSeconds: serializer.fromJson<int>(
        json['verifyTimeoutSeconds'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'databaseConfigId': serializer.toJson<String>(databaseConfigId),
      'databaseType': serializer.toJson<String>(databaseType),
      'scheduleType': serializer.toJson<String>(scheduleType),
      'scheduleConfig': serializer.toJson<String>(scheduleConfig),
      'destinationIds': serializer.toJson<String>(destinationIds),
      'backupFolder': serializer.toJson<String>(backupFolder),
      'backupType': serializer.toJson<String>(backupType),
      'truncateLog': serializer.toJson<bool>(truncateLog),
      'compressBackup': serializer.toJson<bool>(compressBackup),
      'compressionFormat': serializer.toJson<String>(compressionFormat),
      'enabled': serializer.toJson<bool>(enabled),
      'enableChecksum': serializer.toJson<bool>(enableChecksum),
      'verifyAfterBackup': serializer.toJson<bool>(verifyAfterBackup),
      'postBackupScript': serializer.toJson<String?>(postBackupScript),
      'lastRunAt': serializer.toJson<DateTime?>(lastRunAt),
      'nextRunAt': serializer.toJson<DateTime?>(nextRunAt),
      'backupTimeoutSeconds': serializer.toJson<int>(backupTimeoutSeconds),
      'verifyTimeoutSeconds': serializer.toJson<int>(verifyTimeoutSeconds),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SchedulesTableData copyWith({
    String? id,
    String? name,
    String? databaseConfigId,
    String? databaseType,
    String? scheduleType,
    String? scheduleConfig,
    String? destinationIds,
    String? backupFolder,
    String? backupType,
    bool? truncateLog,
    bool? compressBackup,
    String? compressionFormat,
    bool? enabled,
    bool? enableChecksum,
    bool? verifyAfterBackup,
    Value<String?> postBackupScript = const Value.absent(),
    Value<DateTime?> lastRunAt = const Value.absent(),
    Value<DateTime?> nextRunAt = const Value.absent(),
    int? backupTimeoutSeconds,
    int? verifyTimeoutSeconds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SchedulesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    databaseConfigId: databaseConfigId ?? this.databaseConfigId,
    databaseType: databaseType ?? this.databaseType,
    scheduleType: scheduleType ?? this.scheduleType,
    scheduleConfig: scheduleConfig ?? this.scheduleConfig,
    destinationIds: destinationIds ?? this.destinationIds,
    backupFolder: backupFolder ?? this.backupFolder,
    backupType: backupType ?? this.backupType,
    truncateLog: truncateLog ?? this.truncateLog,
    compressBackup: compressBackup ?? this.compressBackup,
    compressionFormat: compressionFormat ?? this.compressionFormat,
    enabled: enabled ?? this.enabled,
    enableChecksum: enableChecksum ?? this.enableChecksum,
    verifyAfterBackup: verifyAfterBackup ?? this.verifyAfterBackup,
    postBackupScript: postBackupScript.present
        ? postBackupScript.value
        : this.postBackupScript,
    lastRunAt: lastRunAt.present ? lastRunAt.value : this.lastRunAt,
    nextRunAt: nextRunAt.present ? nextRunAt.value : this.nextRunAt,
    backupTimeoutSeconds: backupTimeoutSeconds ?? this.backupTimeoutSeconds,
    verifyTimeoutSeconds: verifyTimeoutSeconds ?? this.verifyTimeoutSeconds,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SchedulesTableData copyWithCompanion(SchedulesTableCompanion data) {
    return SchedulesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      databaseConfigId: data.databaseConfigId.present
          ? data.databaseConfigId.value
          : this.databaseConfigId,
      databaseType: data.databaseType.present
          ? data.databaseType.value
          : this.databaseType,
      scheduleType: data.scheduleType.present
          ? data.scheduleType.value
          : this.scheduleType,
      scheduleConfig: data.scheduleConfig.present
          ? data.scheduleConfig.value
          : this.scheduleConfig,
      destinationIds: data.destinationIds.present
          ? data.destinationIds.value
          : this.destinationIds,
      backupFolder: data.backupFolder.present
          ? data.backupFolder.value
          : this.backupFolder,
      backupType: data.backupType.present
          ? data.backupType.value
          : this.backupType,
      truncateLog: data.truncateLog.present
          ? data.truncateLog.value
          : this.truncateLog,
      compressBackup: data.compressBackup.present
          ? data.compressBackup.value
          : this.compressBackup,
      compressionFormat: data.compressionFormat.present
          ? data.compressionFormat.value
          : this.compressionFormat,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      enableChecksum: data.enableChecksum.present
          ? data.enableChecksum.value
          : this.enableChecksum,
      verifyAfterBackup: data.verifyAfterBackup.present
          ? data.verifyAfterBackup.value
          : this.verifyAfterBackup,
      postBackupScript: data.postBackupScript.present
          ? data.postBackupScript.value
          : this.postBackupScript,
      lastRunAt: data.lastRunAt.present ? data.lastRunAt.value : this.lastRunAt,
      nextRunAt: data.nextRunAt.present ? data.nextRunAt.value : this.nextRunAt,
      backupTimeoutSeconds: data.backupTimeoutSeconds.present
          ? data.backupTimeoutSeconds.value
          : this.backupTimeoutSeconds,
      verifyTimeoutSeconds: data.verifyTimeoutSeconds.present
          ? data.verifyTimeoutSeconds.value
          : this.verifyTimeoutSeconds,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SchedulesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('databaseConfigId: $databaseConfigId, ')
          ..write('databaseType: $databaseType, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('scheduleConfig: $scheduleConfig, ')
          ..write('destinationIds: $destinationIds, ')
          ..write('backupFolder: $backupFolder, ')
          ..write('backupType: $backupType, ')
          ..write('truncateLog: $truncateLog, ')
          ..write('compressBackup: $compressBackup, ')
          ..write('compressionFormat: $compressionFormat, ')
          ..write('enabled: $enabled, ')
          ..write('enableChecksum: $enableChecksum, ')
          ..write('verifyAfterBackup: $verifyAfterBackup, ')
          ..write('postBackupScript: $postBackupScript, ')
          ..write('lastRunAt: $lastRunAt, ')
          ..write('nextRunAt: $nextRunAt, ')
          ..write('backupTimeoutSeconds: $backupTimeoutSeconds, ')
          ..write('verifyTimeoutSeconds: $verifyTimeoutSeconds, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    databaseConfigId,
    databaseType,
    scheduleType,
    scheduleConfig,
    destinationIds,
    backupFolder,
    backupType,
    truncateLog,
    compressBackup,
    compressionFormat,
    enabled,
    enableChecksum,
    verifyAfterBackup,
    postBackupScript,
    lastRunAt,
    nextRunAt,
    backupTimeoutSeconds,
    verifyTimeoutSeconds,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SchedulesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.databaseConfigId == this.databaseConfigId &&
          other.databaseType == this.databaseType &&
          other.scheduleType == this.scheduleType &&
          other.scheduleConfig == this.scheduleConfig &&
          other.destinationIds == this.destinationIds &&
          other.backupFolder == this.backupFolder &&
          other.backupType == this.backupType &&
          other.truncateLog == this.truncateLog &&
          other.compressBackup == this.compressBackup &&
          other.compressionFormat == this.compressionFormat &&
          other.enabled == this.enabled &&
          other.enableChecksum == this.enableChecksum &&
          other.verifyAfterBackup == this.verifyAfterBackup &&
          other.postBackupScript == this.postBackupScript &&
          other.lastRunAt == this.lastRunAt &&
          other.nextRunAt == this.nextRunAt &&
          other.backupTimeoutSeconds == this.backupTimeoutSeconds &&
          other.verifyTimeoutSeconds == this.verifyTimeoutSeconds &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SchedulesTableCompanion extends UpdateCompanion<SchedulesTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> databaseConfigId;
  final Value<String> databaseType;
  final Value<String> scheduleType;
  final Value<String> scheduleConfig;
  final Value<String> destinationIds;
  final Value<String> backupFolder;
  final Value<String> backupType;
  final Value<bool> truncateLog;
  final Value<bool> compressBackup;
  final Value<String> compressionFormat;
  final Value<bool> enabled;
  final Value<bool> enableChecksum;
  final Value<bool> verifyAfterBackup;
  final Value<String?> postBackupScript;
  final Value<DateTime?> lastRunAt;
  final Value<DateTime?> nextRunAt;
  final Value<int> backupTimeoutSeconds;
  final Value<int> verifyTimeoutSeconds;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SchedulesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.databaseConfigId = const Value.absent(),
    this.databaseType = const Value.absent(),
    this.scheduleType = const Value.absent(),
    this.scheduleConfig = const Value.absent(),
    this.destinationIds = const Value.absent(),
    this.backupFolder = const Value.absent(),
    this.backupType = const Value.absent(),
    this.truncateLog = const Value.absent(),
    this.compressBackup = const Value.absent(),
    this.compressionFormat = const Value.absent(),
    this.enabled = const Value.absent(),
    this.enableChecksum = const Value.absent(),
    this.verifyAfterBackup = const Value.absent(),
    this.postBackupScript = const Value.absent(),
    this.lastRunAt = const Value.absent(),
    this.nextRunAt = const Value.absent(),
    this.backupTimeoutSeconds = const Value.absent(),
    this.verifyTimeoutSeconds = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SchedulesTableCompanion.insert({
    required String id,
    required String name,
    required String databaseConfigId,
    required String databaseType,
    required String scheduleType,
    required String scheduleConfig,
    required String destinationIds,
    this.backupFolder = const Value.absent(),
    this.backupType = const Value.absent(),
    this.truncateLog = const Value.absent(),
    this.compressBackup = const Value.absent(),
    this.compressionFormat = const Value.absent(),
    this.enabled = const Value.absent(),
    this.enableChecksum = const Value.absent(),
    this.verifyAfterBackup = const Value.absent(),
    this.postBackupScript = const Value.absent(),
    this.lastRunAt = const Value.absent(),
    this.nextRunAt = const Value.absent(),
    this.backupTimeoutSeconds = const Value.absent(),
    this.verifyTimeoutSeconds = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       databaseConfigId = Value(databaseConfigId),
       databaseType = Value(databaseType),
       scheduleType = Value(scheduleType),
       scheduleConfig = Value(scheduleConfig),
       destinationIds = Value(destinationIds),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SchedulesTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? databaseConfigId,
    Expression<String>? databaseType,
    Expression<String>? scheduleType,
    Expression<String>? scheduleConfig,
    Expression<String>? destinationIds,
    Expression<String>? backupFolder,
    Expression<String>? backupType,
    Expression<bool>? truncateLog,
    Expression<bool>? compressBackup,
    Expression<String>? compressionFormat,
    Expression<bool>? enabled,
    Expression<bool>? enableChecksum,
    Expression<bool>? verifyAfterBackup,
    Expression<String>? postBackupScript,
    Expression<DateTime>? lastRunAt,
    Expression<DateTime>? nextRunAt,
    Expression<int>? backupTimeoutSeconds,
    Expression<int>? verifyTimeoutSeconds,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (databaseConfigId != null) 'database_config_id': databaseConfigId,
      if (databaseType != null) 'database_type': databaseType,
      if (scheduleType != null) 'schedule_type': scheduleType,
      if (scheduleConfig != null) 'schedule_config': scheduleConfig,
      if (destinationIds != null) 'destination_ids': destinationIds,
      if (backupFolder != null) 'backup_folder': backupFolder,
      if (backupType != null) 'backup_type': backupType,
      if (truncateLog != null) 'truncate_log': truncateLog,
      if (compressBackup != null) 'compress_backup': compressBackup,
      if (compressionFormat != null) 'compression_format': compressionFormat,
      if (enabled != null) 'enabled': enabled,
      if (enableChecksum != null) 'enable_checksum': enableChecksum,
      if (verifyAfterBackup != null) 'verify_after_backup': verifyAfterBackup,
      if (postBackupScript != null) 'post_backup_script': postBackupScript,
      if (lastRunAt != null) 'last_run_at': lastRunAt,
      if (nextRunAt != null) 'next_run_at': nextRunAt,
      if (backupTimeoutSeconds != null)
        'backup_timeout_seconds': backupTimeoutSeconds,
      if (verifyTimeoutSeconds != null)
        'verify_timeout_seconds': verifyTimeoutSeconds,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SchedulesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? databaseConfigId,
    Value<String>? databaseType,
    Value<String>? scheduleType,
    Value<String>? scheduleConfig,
    Value<String>? destinationIds,
    Value<String>? backupFolder,
    Value<String>? backupType,
    Value<bool>? truncateLog,
    Value<bool>? compressBackup,
    Value<String>? compressionFormat,
    Value<bool>? enabled,
    Value<bool>? enableChecksum,
    Value<bool>? verifyAfterBackup,
    Value<String?>? postBackupScript,
    Value<DateTime?>? lastRunAt,
    Value<DateTime?>? nextRunAt,
    Value<int>? backupTimeoutSeconds,
    Value<int>? verifyTimeoutSeconds,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SchedulesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      databaseConfigId: databaseConfigId ?? this.databaseConfigId,
      databaseType: databaseType ?? this.databaseType,
      scheduleType: scheduleType ?? this.scheduleType,
      scheduleConfig: scheduleConfig ?? this.scheduleConfig,
      destinationIds: destinationIds ?? this.destinationIds,
      backupFolder: backupFolder ?? this.backupFolder,
      backupType: backupType ?? this.backupType,
      truncateLog: truncateLog ?? this.truncateLog,
      compressBackup: compressBackup ?? this.compressBackup,
      compressionFormat: compressionFormat ?? this.compressionFormat,
      enabled: enabled ?? this.enabled,
      enableChecksum: enableChecksum ?? this.enableChecksum,
      verifyAfterBackup: verifyAfterBackup ?? this.verifyAfterBackup,
      postBackupScript: postBackupScript ?? this.postBackupScript,
      lastRunAt: lastRunAt ?? this.lastRunAt,
      nextRunAt: nextRunAt ?? this.nextRunAt,
      backupTimeoutSeconds: backupTimeoutSeconds ?? this.backupTimeoutSeconds,
      verifyTimeoutSeconds: verifyTimeoutSeconds ?? this.verifyTimeoutSeconds,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (databaseConfigId.present) {
      map['database_config_id'] = Variable<String>(databaseConfigId.value);
    }
    if (databaseType.present) {
      map['database_type'] = Variable<String>(databaseType.value);
    }
    if (scheduleType.present) {
      map['schedule_type'] = Variable<String>(scheduleType.value);
    }
    if (scheduleConfig.present) {
      map['schedule_config'] = Variable<String>(scheduleConfig.value);
    }
    if (destinationIds.present) {
      map['destination_ids'] = Variable<String>(destinationIds.value);
    }
    if (backupFolder.present) {
      map['backup_folder'] = Variable<String>(backupFolder.value);
    }
    if (backupType.present) {
      map['backup_type'] = Variable<String>(backupType.value);
    }
    if (truncateLog.present) {
      map['truncate_log'] = Variable<bool>(truncateLog.value);
    }
    if (compressBackup.present) {
      map['compress_backup'] = Variable<bool>(compressBackup.value);
    }
    if (compressionFormat.present) {
      map['compression_format'] = Variable<String>(compressionFormat.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (enableChecksum.present) {
      map['enable_checksum'] = Variable<bool>(enableChecksum.value);
    }
    if (verifyAfterBackup.present) {
      map['verify_after_backup'] = Variable<bool>(verifyAfterBackup.value);
    }
    if (postBackupScript.present) {
      map['post_backup_script'] = Variable<String>(postBackupScript.value);
    }
    if (lastRunAt.present) {
      map['last_run_at'] = Variable<DateTime>(lastRunAt.value);
    }
    if (nextRunAt.present) {
      map['next_run_at'] = Variable<DateTime>(nextRunAt.value);
    }
    if (backupTimeoutSeconds.present) {
      map['backup_timeout_seconds'] = Variable<int>(backupTimeoutSeconds.value);
    }
    if (verifyTimeoutSeconds.present) {
      map['verify_timeout_seconds'] = Variable<int>(verifyTimeoutSeconds.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SchedulesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('databaseConfigId: $databaseConfigId, ')
          ..write('databaseType: $databaseType, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('scheduleConfig: $scheduleConfig, ')
          ..write('destinationIds: $destinationIds, ')
          ..write('backupFolder: $backupFolder, ')
          ..write('backupType: $backupType, ')
          ..write('truncateLog: $truncateLog, ')
          ..write('compressBackup: $compressBackup, ')
          ..write('compressionFormat: $compressionFormat, ')
          ..write('enabled: $enabled, ')
          ..write('enableChecksum: $enableChecksum, ')
          ..write('verifyAfterBackup: $verifyAfterBackup, ')
          ..write('postBackupScript: $postBackupScript, ')
          ..write('lastRunAt: $lastRunAt, ')
          ..write('nextRunAt: $nextRunAt, ')
          ..write('backupTimeoutSeconds: $backupTimeoutSeconds, ')
          ..write('verifyTimeoutSeconds: $verifyTimeoutSeconds, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScheduleDestinationsTableTable extends ScheduleDestinationsTable
    with
        TableInfo<
          $ScheduleDestinationsTableTable,
          ScheduleDestinationsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduleDestinationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<String> scheduleId = GeneratedColumn<String>(
    'schedule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES schedules_table (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _destinationIdMeta = const VerificationMeta(
    'destinationId',
  );
  @override
  late final GeneratedColumn<String> destinationId = GeneratedColumn<String>(
    'destination_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES backup_destinations_table (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scheduleId,
    destinationId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schedule_destinations_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScheduleDestinationsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scheduleIdMeta);
    }
    if (data.containsKey('destination_id')) {
      context.handle(
        _destinationIdMeta,
        destinationId.isAcceptableOrUnknown(
          data['destination_id']!,
          _destinationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destinationIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {scheduleId, destinationId},
  ];
  @override
  ScheduleDestinationsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduleDestinationsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_id'],
      )!,
      destinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ScheduleDestinationsTableTable createAlias(String alias) {
    return $ScheduleDestinationsTableTable(attachedDatabase, alias);
  }
}

class ScheduleDestinationsTableData extends DataClass
    implements Insertable<ScheduleDestinationsTableData> {
  final String id;
  final String scheduleId;
  final String destinationId;
  final DateTime createdAt;
  const ScheduleDestinationsTableData({
    required this.id,
    required this.scheduleId,
    required this.destinationId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['schedule_id'] = Variable<String>(scheduleId);
    map['destination_id'] = Variable<String>(destinationId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ScheduleDestinationsTableCompanion toCompanion(bool nullToAbsent) {
    return ScheduleDestinationsTableCompanion(
      id: Value(id),
      scheduleId: Value(scheduleId),
      destinationId: Value(destinationId),
      createdAt: Value(createdAt),
    );
  }

  factory ScheduleDestinationsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduleDestinationsTableData(
      id: serializer.fromJson<String>(json['id']),
      scheduleId: serializer.fromJson<String>(json['scheduleId']),
      destinationId: serializer.fromJson<String>(json['destinationId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scheduleId': serializer.toJson<String>(scheduleId),
      'destinationId': serializer.toJson<String>(destinationId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ScheduleDestinationsTableData copyWith({
    String? id,
    String? scheduleId,
    String? destinationId,
    DateTime? createdAt,
  }) => ScheduleDestinationsTableData(
    id: id ?? this.id,
    scheduleId: scheduleId ?? this.scheduleId,
    destinationId: destinationId ?? this.destinationId,
    createdAt: createdAt ?? this.createdAt,
  );
  ScheduleDestinationsTableData copyWithCompanion(
    ScheduleDestinationsTableCompanion data,
  ) {
    return ScheduleDestinationsTableData(
      id: data.id.present ? data.id.value : this.id,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      destinationId: data.destinationId.present
          ? data.destinationId.value
          : this.destinationId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleDestinationsTableData(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('destinationId: $destinationId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, scheduleId, destinationId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduleDestinationsTableData &&
          other.id == this.id &&
          other.scheduleId == this.scheduleId &&
          other.destinationId == this.destinationId &&
          other.createdAt == this.createdAt);
}

class ScheduleDestinationsTableCompanion
    extends UpdateCompanion<ScheduleDestinationsTableData> {
  final Value<String> id;
  final Value<String> scheduleId;
  final Value<String> destinationId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ScheduleDestinationsTableCompanion({
    this.id = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.destinationId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScheduleDestinationsTableCompanion.insert({
    required String id,
    required String scheduleId,
    required String destinationId,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       scheduleId = Value(scheduleId),
       destinationId = Value(destinationId),
       createdAt = Value(createdAt);
  static Insertable<ScheduleDestinationsTableData> custom({
    Expression<String>? id,
    Expression<String>? scheduleId,
    Expression<String>? destinationId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (destinationId != null) 'destination_id': destinationId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScheduleDestinationsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? scheduleId,
    Value<String>? destinationId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ScheduleDestinationsTableCompanion(
      id: id ?? this.id,
      scheduleId: scheduleId ?? this.scheduleId,
      destinationId: destinationId ?? this.destinationId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<String>(scheduleId.value);
    }
    if (destinationId.present) {
      map['destination_id'] = Variable<String>(destinationId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleDestinationsTableCompanion(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('destinationId: $destinationId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BackupHistoryTableTable extends BackupHistoryTable
    with TableInfo<$BackupHistoryTableTable, BackupHistoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _runIdMeta = const VerificationMeta('runId');
  @override
  late final GeneratedColumn<String> runId = GeneratedColumn<String>(
    'run_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<String> scheduleId = GeneratedColumn<String>(
    'schedule_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _databaseNameMeta = const VerificationMeta(
    'databaseName',
  );
  @override
  late final GeneratedColumn<String> databaseName = GeneratedColumn<String>(
    'database_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastProgressAtMeta = const VerificationMeta(
    'lastProgressAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastProgressAt =
      GeneratedColumn<DateTime>(
        'last_progress_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _databaseTypeMeta = const VerificationMeta(
    'databaseType',
  );
  @override
  late final GeneratedColumn<String> databaseType = GeneratedColumn<String>(
    'database_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backupPathMeta = const VerificationMeta(
    'backupPath',
  );
  @override
  late final GeneratedColumn<String> backupPath = GeneratedColumn<String>(
    'backup_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileSizeMeta = const VerificationMeta(
    'fileSize',
  );
  @override
  late final GeneratedColumn<int> fileSize = GeneratedColumn<int>(
    'file_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backupTypeMeta = const VerificationMeta(
    'backupType',
  );
  @override
  late final GeneratedColumn<String> backupType = GeneratedColumn<String>(
    'backup_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('full'),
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
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishedAtMeta = const VerificationMeta(
    'finishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> finishedAt = GeneratedColumn<DateTime>(
    'finished_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metricsMeta = const VerificationMeta(
    'metrics',
  );
  @override
  late final GeneratedColumn<String> metrics = GeneratedColumn<String>(
    'metrics',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    runId,
    scheduleId,
    databaseName,
    lastProgressAt,
    databaseType,
    backupPath,
    fileSize,
    backupType,
    status,
    errorMessage,
    startedAt,
    finishedAt,
    durationSeconds,
    metrics,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_history_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupHistoryTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('run_id')) {
      context.handle(
        _runIdMeta,
        runId.isAcceptableOrUnknown(data['run_id']!, _runIdMeta),
      );
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    }
    if (data.containsKey('database_name')) {
      context.handle(
        _databaseNameMeta,
        databaseName.isAcceptableOrUnknown(
          data['database_name']!,
          _databaseNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_databaseNameMeta);
    }
    if (data.containsKey('last_progress_at')) {
      context.handle(
        _lastProgressAtMeta,
        lastProgressAt.isAcceptableOrUnknown(
          data['last_progress_at']!,
          _lastProgressAtMeta,
        ),
      );
    }
    if (data.containsKey('database_type')) {
      context.handle(
        _databaseTypeMeta,
        databaseType.isAcceptableOrUnknown(
          data['database_type']!,
          _databaseTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_databaseTypeMeta);
    }
    if (data.containsKey('backup_path')) {
      context.handle(
        _backupPathMeta,
        backupPath.isAcceptableOrUnknown(data['backup_path']!, _backupPathMeta),
      );
    } else if (isInserting) {
      context.missing(_backupPathMeta);
    }
    if (data.containsKey('file_size')) {
      context.handle(
        _fileSizeMeta,
        fileSize.isAcceptableOrUnknown(data['file_size']!, _fileSizeMeta),
      );
    } else if (isInserting) {
      context.missing(_fileSizeMeta);
    }
    if (data.containsKey('backup_type')) {
      context.handle(
        _backupTypeMeta,
        backupType.isAcceptableOrUnknown(data['backup_type']!, _backupTypeMeta),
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
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('finished_at')) {
      context.handle(
        _finishedAtMeta,
        finishedAt.isAcceptableOrUnknown(data['finished_at']!, _finishedAtMeta),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('metrics')) {
      context.handle(
        _metricsMeta,
        metrics.isAcceptableOrUnknown(data['metrics']!, _metricsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BackupHistoryTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupHistoryTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      runId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}run_id'],
      ),
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_id'],
      ),
      databaseName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database_name'],
      )!,
      lastProgressAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_progress_at'],
      ),
      databaseType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}database_type'],
      )!,
      backupPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_path'],
      )!,
      fileSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size'],
      )!,
      backupType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      finishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finished_at'],
      ),
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
      metrics: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metrics'],
      ),
    );
  }

  @override
  $BackupHistoryTableTable createAlias(String alias) {
    return $BackupHistoryTableTable(attachedDatabase, alias);
  }
}

class BackupHistoryTableData extends DataClass
    implements Insertable<BackupHistoryTableData> {
  final String id;

  /// Correlacao com `runId` de execucao remota (PR-3c / `getExecutionStatus`).
  final String? runId;
  final String? scheduleId;
  final String databaseName;

  /// PR-6: timestamp do ultimo `backupProgress` registrado para esta
  /// execucao. Usado pelo watchdog runtime no `SchedulerService` para
  /// detectar orchestrator travado (sem progresso por
  /// `runningHeartbeatTimeout`). Nullable para preservar compat com
  /// linhas anteriores a v34.
  final DateTime? lastProgressAt;
  final String databaseType;
  final String backupPath;
  final int fileSize;
  final String backupType;
  final String status;
  final String? errorMessage;
  final DateTime startedAt;
  final DateTime? finishedAt;
  final int? durationSeconds;
  final String? metrics;
  const BackupHistoryTableData({
    required this.id,
    this.runId,
    this.scheduleId,
    required this.databaseName,
    this.lastProgressAt,
    required this.databaseType,
    required this.backupPath,
    required this.fileSize,
    required this.backupType,
    required this.status,
    this.errorMessage,
    required this.startedAt,
    this.finishedAt,
    this.durationSeconds,
    this.metrics,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || runId != null) {
      map['run_id'] = Variable<String>(runId);
    }
    if (!nullToAbsent || scheduleId != null) {
      map['schedule_id'] = Variable<String>(scheduleId);
    }
    map['database_name'] = Variable<String>(databaseName);
    if (!nullToAbsent || lastProgressAt != null) {
      map['last_progress_at'] = Variable<DateTime>(lastProgressAt);
    }
    map['database_type'] = Variable<String>(databaseType);
    map['backup_path'] = Variable<String>(backupPath);
    map['file_size'] = Variable<int>(fileSize);
    map['backup_type'] = Variable<String>(backupType);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<DateTime>(finishedAt);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    if (!nullToAbsent || metrics != null) {
      map['metrics'] = Variable<String>(metrics);
    }
    return map;
  }

  BackupHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return BackupHistoryTableCompanion(
      id: Value(id),
      runId: runId == null && nullToAbsent
          ? const Value.absent()
          : Value(runId),
      scheduleId: scheduleId == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleId),
      databaseName: Value(databaseName),
      lastProgressAt: lastProgressAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastProgressAt),
      databaseType: Value(databaseType),
      backupPath: Value(backupPath),
      fileSize: Value(fileSize),
      backupType: Value(backupType),
      status: Value(status),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      startedAt: Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      metrics: metrics == null && nullToAbsent
          ? const Value.absent()
          : Value(metrics),
    );
  }

  factory BackupHistoryTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupHistoryTableData(
      id: serializer.fromJson<String>(json['id']),
      runId: serializer.fromJson<String?>(json['runId']),
      scheduleId: serializer.fromJson<String?>(json['scheduleId']),
      databaseName: serializer.fromJson<String>(json['databaseName']),
      lastProgressAt: serializer.fromJson<DateTime?>(json['lastProgressAt']),
      databaseType: serializer.fromJson<String>(json['databaseType']),
      backupPath: serializer.fromJson<String>(json['backupPath']),
      fileSize: serializer.fromJson<int>(json['fileSize']),
      backupType: serializer.fromJson<String>(json['backupType']),
      status: serializer.fromJson<String>(json['status']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      finishedAt: serializer.fromJson<DateTime?>(json['finishedAt']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      metrics: serializer.fromJson<String?>(json['metrics']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'runId': serializer.toJson<String?>(runId),
      'scheduleId': serializer.toJson<String?>(scheduleId),
      'databaseName': serializer.toJson<String>(databaseName),
      'lastProgressAt': serializer.toJson<DateTime?>(lastProgressAt),
      'databaseType': serializer.toJson<String>(databaseType),
      'backupPath': serializer.toJson<String>(backupPath),
      'fileSize': serializer.toJson<int>(fileSize),
      'backupType': serializer.toJson<String>(backupType),
      'status': serializer.toJson<String>(status),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'finishedAt': serializer.toJson<DateTime?>(finishedAt),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'metrics': serializer.toJson<String?>(metrics),
    };
  }

  BackupHistoryTableData copyWith({
    String? id,
    Value<String?> runId = const Value.absent(),
    Value<String?> scheduleId = const Value.absent(),
    String? databaseName,
    Value<DateTime?> lastProgressAt = const Value.absent(),
    String? databaseType,
    String? backupPath,
    int? fileSize,
    String? backupType,
    String? status,
    Value<String?> errorMessage = const Value.absent(),
    DateTime? startedAt,
    Value<DateTime?> finishedAt = const Value.absent(),
    Value<int?> durationSeconds = const Value.absent(),
    Value<String?> metrics = const Value.absent(),
  }) => BackupHistoryTableData(
    id: id ?? this.id,
    runId: runId.present ? runId.value : this.runId,
    scheduleId: scheduleId.present ? scheduleId.value : this.scheduleId,
    databaseName: databaseName ?? this.databaseName,
    lastProgressAt: lastProgressAt.present
        ? lastProgressAt.value
        : this.lastProgressAt,
    databaseType: databaseType ?? this.databaseType,
    backupPath: backupPath ?? this.backupPath,
    fileSize: fileSize ?? this.fileSize,
    backupType: backupType ?? this.backupType,
    status: status ?? this.status,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    startedAt: startedAt ?? this.startedAt,
    finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
    metrics: metrics.present ? metrics.value : this.metrics,
  );
  BackupHistoryTableData copyWithCompanion(BackupHistoryTableCompanion data) {
    return BackupHistoryTableData(
      id: data.id.present ? data.id.value : this.id,
      runId: data.runId.present ? data.runId.value : this.runId,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      databaseName: data.databaseName.present
          ? data.databaseName.value
          : this.databaseName,
      lastProgressAt: data.lastProgressAt.present
          ? data.lastProgressAt.value
          : this.lastProgressAt,
      databaseType: data.databaseType.present
          ? data.databaseType.value
          : this.databaseType,
      backupPath: data.backupPath.present
          ? data.backupPath.value
          : this.backupPath,
      fileSize: data.fileSize.present ? data.fileSize.value : this.fileSize,
      backupType: data.backupType.present
          ? data.backupType.value
          : this.backupType,
      status: data.status.present ? data.status.value : this.status,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      metrics: data.metrics.present ? data.metrics.value : this.metrics,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupHistoryTableData(')
          ..write('id: $id, ')
          ..write('runId: $runId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('databaseName: $databaseName, ')
          ..write('lastProgressAt: $lastProgressAt, ')
          ..write('databaseType: $databaseType, ')
          ..write('backupPath: $backupPath, ')
          ..write('fileSize: $fileSize, ')
          ..write('backupType: $backupType, ')
          ..write('status: $status, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('metrics: $metrics')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    runId,
    scheduleId,
    databaseName,
    lastProgressAt,
    databaseType,
    backupPath,
    fileSize,
    backupType,
    status,
    errorMessage,
    startedAt,
    finishedAt,
    durationSeconds,
    metrics,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupHistoryTableData &&
          other.id == this.id &&
          other.runId == this.runId &&
          other.scheduleId == this.scheduleId &&
          other.databaseName == this.databaseName &&
          other.lastProgressAt == this.lastProgressAt &&
          other.databaseType == this.databaseType &&
          other.backupPath == this.backupPath &&
          other.fileSize == this.fileSize &&
          other.backupType == this.backupType &&
          other.status == this.status &&
          other.errorMessage == this.errorMessage &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt &&
          other.durationSeconds == this.durationSeconds &&
          other.metrics == this.metrics);
}

class BackupHistoryTableCompanion
    extends UpdateCompanion<BackupHistoryTableData> {
  final Value<String> id;
  final Value<String?> runId;
  final Value<String?> scheduleId;
  final Value<String> databaseName;
  final Value<DateTime?> lastProgressAt;
  final Value<String> databaseType;
  final Value<String> backupPath;
  final Value<int> fileSize;
  final Value<String> backupType;
  final Value<String> status;
  final Value<String?> errorMessage;
  final Value<DateTime> startedAt;
  final Value<DateTime?> finishedAt;
  final Value<int?> durationSeconds;
  final Value<String?> metrics;
  final Value<int> rowid;
  const BackupHistoryTableCompanion({
    this.id = const Value.absent(),
    this.runId = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.databaseName = const Value.absent(),
    this.lastProgressAt = const Value.absent(),
    this.databaseType = const Value.absent(),
    this.backupPath = const Value.absent(),
    this.fileSize = const Value.absent(),
    this.backupType = const Value.absent(),
    this.status = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.metrics = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BackupHistoryTableCompanion.insert({
    required String id,
    this.runId = const Value.absent(),
    this.scheduleId = const Value.absent(),
    required String databaseName,
    this.lastProgressAt = const Value.absent(),
    required String databaseType,
    required String backupPath,
    required int fileSize,
    this.backupType = const Value.absent(),
    required String status,
    this.errorMessage = const Value.absent(),
    required DateTime startedAt,
    this.finishedAt = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.metrics = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       databaseName = Value(databaseName),
       databaseType = Value(databaseType),
       backupPath = Value(backupPath),
       fileSize = Value(fileSize),
       status = Value(status),
       startedAt = Value(startedAt);
  static Insertable<BackupHistoryTableData> custom({
    Expression<String>? id,
    Expression<String>? runId,
    Expression<String>? scheduleId,
    Expression<String>? databaseName,
    Expression<DateTime>? lastProgressAt,
    Expression<String>? databaseType,
    Expression<String>? backupPath,
    Expression<int>? fileSize,
    Expression<String>? backupType,
    Expression<String>? status,
    Expression<String>? errorMessage,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? finishedAt,
    Expression<int>? durationSeconds,
    Expression<String>? metrics,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (runId != null) 'run_id': runId,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (databaseName != null) 'database_name': databaseName,
      if (lastProgressAt != null) 'last_progress_at': lastProgressAt,
      if (databaseType != null) 'database_type': databaseType,
      if (backupPath != null) 'backup_path': backupPath,
      if (fileSize != null) 'file_size': fileSize,
      if (backupType != null) 'backup_type': backupType,
      if (status != null) 'status': status,
      if (errorMessage != null) 'error_message': errorMessage,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (metrics != null) 'metrics': metrics,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BackupHistoryTableCompanion copyWith({
    Value<String>? id,
    Value<String?>? runId,
    Value<String?>? scheduleId,
    Value<String>? databaseName,
    Value<DateTime?>? lastProgressAt,
    Value<String>? databaseType,
    Value<String>? backupPath,
    Value<int>? fileSize,
    Value<String>? backupType,
    Value<String>? status,
    Value<String?>? errorMessage,
    Value<DateTime>? startedAt,
    Value<DateTime?>? finishedAt,
    Value<int?>? durationSeconds,
    Value<String?>? metrics,
    Value<int>? rowid,
  }) {
    return BackupHistoryTableCompanion(
      id: id ?? this.id,
      runId: runId ?? this.runId,
      scheduleId: scheduleId ?? this.scheduleId,
      databaseName: databaseName ?? this.databaseName,
      lastProgressAt: lastProgressAt ?? this.lastProgressAt,
      databaseType: databaseType ?? this.databaseType,
      backupPath: backupPath ?? this.backupPath,
      fileSize: fileSize ?? this.fileSize,
      backupType: backupType ?? this.backupType,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      metrics: metrics ?? this.metrics,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (runId.present) {
      map['run_id'] = Variable<String>(runId.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<String>(scheduleId.value);
    }
    if (databaseName.present) {
      map['database_name'] = Variable<String>(databaseName.value);
    }
    if (lastProgressAt.present) {
      map['last_progress_at'] = Variable<DateTime>(lastProgressAt.value);
    }
    if (databaseType.present) {
      map['database_type'] = Variable<String>(databaseType.value);
    }
    if (backupPath.present) {
      map['backup_path'] = Variable<String>(backupPath.value);
    }
    if (fileSize.present) {
      map['file_size'] = Variable<int>(fileSize.value);
    }
    if (backupType.present) {
      map['backup_type'] = Variable<String>(backupType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<DateTime>(finishedAt.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (metrics.present) {
      map['metrics'] = Variable<String>(metrics.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupHistoryTableCompanion(')
          ..write('id: $id, ')
          ..write('runId: $runId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('databaseName: $databaseName, ')
          ..write('lastProgressAt: $lastProgressAt, ')
          ..write('databaseType: $databaseType, ')
          ..write('backupPath: $backupPath, ')
          ..write('fileSize: $fileSize, ')
          ..write('backupType: $backupType, ')
          ..write('status: $status, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('metrics: $metrics, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BackupLogsTableTable extends BackupLogsTable
    with TableInfo<$BackupLogsTableTable, BackupLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupLogsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backupHistoryIdMeta = const VerificationMeta(
    'backupHistoryId',
  );
  @override
  late final GeneratedColumn<String> backupHistoryId = GeneratedColumn<String>(
    'backup_history_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    backupHistoryId,
    level,
    category,
    message,
    details,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_logs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupLogsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('backup_history_id')) {
      context.handle(
        _backupHistoryIdMeta,
        backupHistoryId.isAcceptableOrUnknown(
          data['backup_history_id']!,
          _backupHistoryIdMeta,
        ),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BackupLogsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupLogsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      backupHistoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_history_id'],
      ),
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BackupLogsTableTable createAlias(String alias) {
    return $BackupLogsTableTable(attachedDatabase, alias);
  }
}

class BackupLogsTableData extends DataClass
    implements Insertable<BackupLogsTableData> {
  final String id;
  final String? backupHistoryId;
  final String level;
  final String category;
  final String message;
  final String? details;
  final DateTime createdAt;
  const BackupLogsTableData({
    required this.id,
    this.backupHistoryId,
    required this.level,
    required this.category,
    required this.message,
    this.details,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || backupHistoryId != null) {
      map['backup_history_id'] = Variable<String>(backupHistoryId);
    }
    map['level'] = Variable<String>(level);
    map['category'] = Variable<String>(category);
    map['message'] = Variable<String>(message);
    if (!nullToAbsent || details != null) {
      map['details'] = Variable<String>(details);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BackupLogsTableCompanion toCompanion(bool nullToAbsent) {
    return BackupLogsTableCompanion(
      id: Value(id),
      backupHistoryId: backupHistoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(backupHistoryId),
      level: Value(level),
      category: Value(category),
      message: Value(message),
      details: details == null && nullToAbsent
          ? const Value.absent()
          : Value(details),
      createdAt: Value(createdAt),
    );
  }

  factory BackupLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupLogsTableData(
      id: serializer.fromJson<String>(json['id']),
      backupHistoryId: serializer.fromJson<String?>(json['backupHistoryId']),
      level: serializer.fromJson<String>(json['level']),
      category: serializer.fromJson<String>(json['category']),
      message: serializer.fromJson<String>(json['message']),
      details: serializer.fromJson<String?>(json['details']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'backupHistoryId': serializer.toJson<String?>(backupHistoryId),
      'level': serializer.toJson<String>(level),
      'category': serializer.toJson<String>(category),
      'message': serializer.toJson<String>(message),
      'details': serializer.toJson<String?>(details),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BackupLogsTableData copyWith({
    String? id,
    Value<String?> backupHistoryId = const Value.absent(),
    String? level,
    String? category,
    String? message,
    Value<String?> details = const Value.absent(),
    DateTime? createdAt,
  }) => BackupLogsTableData(
    id: id ?? this.id,
    backupHistoryId: backupHistoryId.present
        ? backupHistoryId.value
        : this.backupHistoryId,
    level: level ?? this.level,
    category: category ?? this.category,
    message: message ?? this.message,
    details: details.present ? details.value : this.details,
    createdAt: createdAt ?? this.createdAt,
  );
  BackupLogsTableData copyWithCompanion(BackupLogsTableCompanion data) {
    return BackupLogsTableData(
      id: data.id.present ? data.id.value : this.id,
      backupHistoryId: data.backupHistoryId.present
          ? data.backupHistoryId.value
          : this.backupHistoryId,
      level: data.level.present ? data.level.value : this.level,
      category: data.category.present ? data.category.value : this.category,
      message: data.message.present ? data.message.value : this.message,
      details: data.details.present ? data.details.value : this.details,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupLogsTableData(')
          ..write('id: $id, ')
          ..write('backupHistoryId: $backupHistoryId, ')
          ..write('level: $level, ')
          ..write('category: $category, ')
          ..write('message: $message, ')
          ..write('details: $details, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    backupHistoryId,
    level,
    category,
    message,
    details,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupLogsTableData &&
          other.id == this.id &&
          other.backupHistoryId == this.backupHistoryId &&
          other.level == this.level &&
          other.category == this.category &&
          other.message == this.message &&
          other.details == this.details &&
          other.createdAt == this.createdAt);
}

class BackupLogsTableCompanion extends UpdateCompanion<BackupLogsTableData> {
  final Value<String> id;
  final Value<String?> backupHistoryId;
  final Value<String> level;
  final Value<String> category;
  final Value<String> message;
  final Value<String?> details;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const BackupLogsTableCompanion({
    this.id = const Value.absent(),
    this.backupHistoryId = const Value.absent(),
    this.level = const Value.absent(),
    this.category = const Value.absent(),
    this.message = const Value.absent(),
    this.details = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BackupLogsTableCompanion.insert({
    required String id,
    this.backupHistoryId = const Value.absent(),
    required String level,
    required String category,
    required String message,
    this.details = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       level = Value(level),
       category = Value(category),
       message = Value(message),
       createdAt = Value(createdAt);
  static Insertable<BackupLogsTableData> custom({
    Expression<String>? id,
    Expression<String>? backupHistoryId,
    Expression<String>? level,
    Expression<String>? category,
    Expression<String>? message,
    Expression<String>? details,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (backupHistoryId != null) 'backup_history_id': backupHistoryId,
      if (level != null) 'level': level,
      if (category != null) 'category': category,
      if (message != null) 'message': message,
      if (details != null) 'details': details,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BackupLogsTableCompanion copyWith({
    Value<String>? id,
    Value<String?>? backupHistoryId,
    Value<String>? level,
    Value<String>? category,
    Value<String>? message,
    Value<String?>? details,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return BackupLogsTableCompanion(
      id: id ?? this.id,
      backupHistoryId: backupHistoryId ?? this.backupHistoryId,
      level: level ?? this.level,
      category: category ?? this.category,
      message: message ?? this.message,
      details: details ?? this.details,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (backupHistoryId.present) {
      map['backup_history_id'] = Variable<String>(backupHistoryId.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupLogsTableCompanion(')
          ..write('id: $id, ')
          ..write('backupHistoryId: $backupHistoryId, ')
          ..write('level: $level, ')
          ..write('category: $category, ')
          ..write('message: $message, ')
          ..write('details: $details, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EmailConfigsTableTable extends EmailConfigsTable
    with TableInfo<$EmailConfigsTableTable, EmailConfigsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmailConfigsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _configNameMeta = const VerificationMeta(
    'configName',
  );
  @override
  late final GeneratedColumn<String> configName = GeneratedColumn<String>(
    'config_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Configuracao SMTP'),
  );
  static const VerificationMeta _senderNameMeta = const VerificationMeta(
    'senderName',
  );
  @override
  late final GeneratedColumn<String> senderName = GeneratedColumn<String>(
    'sender_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Sistema de Backup'),
  );
  static const VerificationMeta _fromEmailMeta = const VerificationMeta(
    'fromEmail',
  );
  @override
  late final GeneratedColumn<String> fromEmail = GeneratedColumn<String>(
    'from_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('backup@example.com'),
  );
  static const VerificationMeta _fromNameMeta = const VerificationMeta(
    'fromName',
  );
  @override
  late final GeneratedColumn<String> fromName = GeneratedColumn<String>(
    'from_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Sistema de Backup'),
  );
  static const VerificationMeta _smtpServerMeta = const VerificationMeta(
    'smtpServer',
  );
  @override
  late final GeneratedColumn<String> smtpServer = GeneratedColumn<String>(
    'smtp_server',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('smtp.gmail.com'),
  );
  static const VerificationMeta _smtpPortMeta = const VerificationMeta(
    'smtpPort',
  );
  @override
  late final GeneratedColumn<int> smtpPort = GeneratedColumn<int>(
    'smtp_port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(587),
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _smtpPasswordKeyMeta = const VerificationMeta(
    'smtpPasswordKey',
  );
  @override
  late final GeneratedColumn<String> smtpPasswordKey = GeneratedColumn<String>(
    'smtp_password_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _useSslMeta = const VerificationMeta('useSsl');
  @override
  late final GeneratedColumn<bool> useSsl = GeneratedColumn<bool>(
    'use_ssl',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("use_ssl" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _authModeMeta = const VerificationMeta(
    'authMode',
  );
  @override
  late final GeneratedColumn<String> authMode = GeneratedColumn<String>(
    'auth_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('password'),
  );
  static const VerificationMeta _oauthProviderMeta = const VerificationMeta(
    'oauthProvider',
  );
  @override
  late final GeneratedColumn<String> oauthProvider = GeneratedColumn<String>(
    'oauth_provider',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _oauthAccountEmailMeta = const VerificationMeta(
    'oauthAccountEmail',
  );
  @override
  late final GeneratedColumn<String> oauthAccountEmail =
      GeneratedColumn<String>(
        'oauth_account_email',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _oauthTokenKeyMeta = const VerificationMeta(
    'oauthTokenKey',
  );
  @override
  late final GeneratedColumn<String> oauthTokenKey = GeneratedColumn<String>(
    'oauth_token_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _oauthConnectedAtMeta = const VerificationMeta(
    'oauthConnectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> oauthConnectedAt =
      GeneratedColumn<DateTime>(
        'oauth_connected_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _recipientsMeta = const VerificationMeta(
    'recipients',
  );
  @override
  late final GeneratedColumn<String> recipients = GeneratedColumn<String>(
    'recipients',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _notifyOnSuccessMeta = const VerificationMeta(
    'notifyOnSuccess',
  );
  @override
  late final GeneratedColumn<bool> notifyOnSuccess = GeneratedColumn<bool>(
    'notify_on_success',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_on_success" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notifyOnErrorMeta = const VerificationMeta(
    'notifyOnError',
  );
  @override
  late final GeneratedColumn<bool> notifyOnError = GeneratedColumn<bool>(
    'notify_on_error',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_on_error" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notifyOnWarningMeta = const VerificationMeta(
    'notifyOnWarning',
  );
  @override
  late final GeneratedColumn<bool> notifyOnWarning = GeneratedColumn<bool>(
    'notify_on_warning',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_on_warning" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _attachLogMeta = const VerificationMeta(
    'attachLog',
  );
  @override
  late final GeneratedColumn<bool> attachLog = GeneratedColumn<bool>(
    'attach_log',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("attach_log" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    configName,
    senderName,
    fromEmail,
    fromName,
    smtpServer,
    smtpPort,
    username,
    password,
    smtpPasswordKey,
    useSsl,
    authMode,
    oauthProvider,
    oauthAccountEmail,
    oauthTokenKey,
    oauthConnectedAt,
    recipients,
    notifyOnSuccess,
    notifyOnError,
    notifyOnWarning,
    attachLog,
    enabled,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'email_configs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmailConfigsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('config_name')) {
      context.handle(
        _configNameMeta,
        configName.isAcceptableOrUnknown(data['config_name']!, _configNameMeta),
      );
    }
    if (data.containsKey('sender_name')) {
      context.handle(
        _senderNameMeta,
        senderName.isAcceptableOrUnknown(data['sender_name']!, _senderNameMeta),
      );
    }
    if (data.containsKey('from_email')) {
      context.handle(
        _fromEmailMeta,
        fromEmail.isAcceptableOrUnknown(data['from_email']!, _fromEmailMeta),
      );
    }
    if (data.containsKey('from_name')) {
      context.handle(
        _fromNameMeta,
        fromName.isAcceptableOrUnknown(data['from_name']!, _fromNameMeta),
      );
    }
    if (data.containsKey('smtp_server')) {
      context.handle(
        _smtpServerMeta,
        smtpServer.isAcceptableOrUnknown(data['smtp_server']!, _smtpServerMeta),
      );
    }
    if (data.containsKey('smtp_port')) {
      context.handle(
        _smtpPortMeta,
        smtpPort.isAcceptableOrUnknown(data['smtp_port']!, _smtpPortMeta),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    }
    if (data.containsKey('smtp_password_key')) {
      context.handle(
        _smtpPasswordKeyMeta,
        smtpPasswordKey.isAcceptableOrUnknown(
          data['smtp_password_key']!,
          _smtpPasswordKeyMeta,
        ),
      );
    }
    if (data.containsKey('use_ssl')) {
      context.handle(
        _useSslMeta,
        useSsl.isAcceptableOrUnknown(data['use_ssl']!, _useSslMeta),
      );
    }
    if (data.containsKey('auth_mode')) {
      context.handle(
        _authModeMeta,
        authMode.isAcceptableOrUnknown(data['auth_mode']!, _authModeMeta),
      );
    }
    if (data.containsKey('oauth_provider')) {
      context.handle(
        _oauthProviderMeta,
        oauthProvider.isAcceptableOrUnknown(
          data['oauth_provider']!,
          _oauthProviderMeta,
        ),
      );
    }
    if (data.containsKey('oauth_account_email')) {
      context.handle(
        _oauthAccountEmailMeta,
        oauthAccountEmail.isAcceptableOrUnknown(
          data['oauth_account_email']!,
          _oauthAccountEmailMeta,
        ),
      );
    }
    if (data.containsKey('oauth_token_key')) {
      context.handle(
        _oauthTokenKeyMeta,
        oauthTokenKey.isAcceptableOrUnknown(
          data['oauth_token_key']!,
          _oauthTokenKeyMeta,
        ),
      );
    }
    if (data.containsKey('oauth_connected_at')) {
      context.handle(
        _oauthConnectedAtMeta,
        oauthConnectedAt.isAcceptableOrUnknown(
          data['oauth_connected_at']!,
          _oauthConnectedAtMeta,
        ),
      );
    }
    if (data.containsKey('recipients')) {
      context.handle(
        _recipientsMeta,
        recipients.isAcceptableOrUnknown(data['recipients']!, _recipientsMeta),
      );
    }
    if (data.containsKey('notify_on_success')) {
      context.handle(
        _notifyOnSuccessMeta,
        notifyOnSuccess.isAcceptableOrUnknown(
          data['notify_on_success']!,
          _notifyOnSuccessMeta,
        ),
      );
    }
    if (data.containsKey('notify_on_error')) {
      context.handle(
        _notifyOnErrorMeta,
        notifyOnError.isAcceptableOrUnknown(
          data['notify_on_error']!,
          _notifyOnErrorMeta,
        ),
      );
    }
    if (data.containsKey('notify_on_warning')) {
      context.handle(
        _notifyOnWarningMeta,
        notifyOnWarning.isAcceptableOrUnknown(
          data['notify_on_warning']!,
          _notifyOnWarningMeta,
        ),
      );
    }
    if (data.containsKey('attach_log')) {
      context.handle(
        _attachLogMeta,
        attachLog.isAcceptableOrUnknown(data['attach_log']!, _attachLogMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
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
  EmailConfigsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmailConfigsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      configName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}config_name'],
      )!,
      senderName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sender_name'],
      )!,
      fromEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_email'],
      )!,
      fromName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_name'],
      )!,
      smtpServer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}smtp_server'],
      )!,
      smtpPort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}smtp_port'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      )!,
      smtpPasswordKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}smtp_password_key'],
      )!,
      useSsl: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}use_ssl'],
      )!,
      authMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auth_mode'],
      )!,
      oauthProvider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oauth_provider'],
      ),
      oauthAccountEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oauth_account_email'],
      ),
      oauthTokenKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oauth_token_key'],
      ),
      oauthConnectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}oauth_connected_at'],
      ),
      recipients: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipients'],
      )!,
      notifyOnSuccess: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_on_success'],
      )!,
      notifyOnError: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_on_error'],
      )!,
      notifyOnWarning: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_on_warning'],
      )!,
      attachLog: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}attach_log'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $EmailConfigsTableTable createAlias(String alias) {
    return $EmailConfigsTableTable(attachedDatabase, alias);
  }
}

class EmailConfigsTableData extends DataClass
    implements Insertable<EmailConfigsTableData> {
  final String id;
  final String configName;
  final String senderName;
  final String fromEmail;
  final String fromName;
  final String smtpServer;
  final int smtpPort;
  final String username;
  final String password;
  final String smtpPasswordKey;
  final bool useSsl;
  final String authMode;
  final String? oauthProvider;
  final String? oauthAccountEmail;
  final String? oauthTokenKey;
  final DateTime? oauthConnectedAt;
  final String recipients;
  final bool notifyOnSuccess;
  final bool notifyOnError;
  final bool notifyOnWarning;
  final bool attachLog;
  final bool enabled;
  final DateTime createdAt;
  final DateTime updatedAt;
  const EmailConfigsTableData({
    required this.id,
    required this.configName,
    required this.senderName,
    required this.fromEmail,
    required this.fromName,
    required this.smtpServer,
    required this.smtpPort,
    required this.username,
    required this.password,
    required this.smtpPasswordKey,
    required this.useSsl,
    required this.authMode,
    this.oauthProvider,
    this.oauthAccountEmail,
    this.oauthTokenKey,
    this.oauthConnectedAt,
    required this.recipients,
    required this.notifyOnSuccess,
    required this.notifyOnError,
    required this.notifyOnWarning,
    required this.attachLog,
    required this.enabled,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['config_name'] = Variable<String>(configName);
    map['sender_name'] = Variable<String>(senderName);
    map['from_email'] = Variable<String>(fromEmail);
    map['from_name'] = Variable<String>(fromName);
    map['smtp_server'] = Variable<String>(smtpServer);
    map['smtp_port'] = Variable<int>(smtpPort);
    map['username'] = Variable<String>(username);
    map['password'] = Variable<String>(password);
    map['smtp_password_key'] = Variable<String>(smtpPasswordKey);
    map['use_ssl'] = Variable<bool>(useSsl);
    map['auth_mode'] = Variable<String>(authMode);
    if (!nullToAbsent || oauthProvider != null) {
      map['oauth_provider'] = Variable<String>(oauthProvider);
    }
    if (!nullToAbsent || oauthAccountEmail != null) {
      map['oauth_account_email'] = Variable<String>(oauthAccountEmail);
    }
    if (!nullToAbsent || oauthTokenKey != null) {
      map['oauth_token_key'] = Variable<String>(oauthTokenKey);
    }
    if (!nullToAbsent || oauthConnectedAt != null) {
      map['oauth_connected_at'] = Variable<DateTime>(oauthConnectedAt);
    }
    map['recipients'] = Variable<String>(recipients);
    map['notify_on_success'] = Variable<bool>(notifyOnSuccess);
    map['notify_on_error'] = Variable<bool>(notifyOnError);
    map['notify_on_warning'] = Variable<bool>(notifyOnWarning);
    map['attach_log'] = Variable<bool>(attachLog);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  EmailConfigsTableCompanion toCompanion(bool nullToAbsent) {
    return EmailConfigsTableCompanion(
      id: Value(id),
      configName: Value(configName),
      senderName: Value(senderName),
      fromEmail: Value(fromEmail),
      fromName: Value(fromName),
      smtpServer: Value(smtpServer),
      smtpPort: Value(smtpPort),
      username: Value(username),
      password: Value(password),
      smtpPasswordKey: Value(smtpPasswordKey),
      useSsl: Value(useSsl),
      authMode: Value(authMode),
      oauthProvider: oauthProvider == null && nullToAbsent
          ? const Value.absent()
          : Value(oauthProvider),
      oauthAccountEmail: oauthAccountEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(oauthAccountEmail),
      oauthTokenKey: oauthTokenKey == null && nullToAbsent
          ? const Value.absent()
          : Value(oauthTokenKey),
      oauthConnectedAt: oauthConnectedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(oauthConnectedAt),
      recipients: Value(recipients),
      notifyOnSuccess: Value(notifyOnSuccess),
      notifyOnError: Value(notifyOnError),
      notifyOnWarning: Value(notifyOnWarning),
      attachLog: Value(attachLog),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory EmailConfigsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmailConfigsTableData(
      id: serializer.fromJson<String>(json['id']),
      configName: serializer.fromJson<String>(json['configName']),
      senderName: serializer.fromJson<String>(json['senderName']),
      fromEmail: serializer.fromJson<String>(json['fromEmail']),
      fromName: serializer.fromJson<String>(json['fromName']),
      smtpServer: serializer.fromJson<String>(json['smtpServer']),
      smtpPort: serializer.fromJson<int>(json['smtpPort']),
      username: serializer.fromJson<String>(json['username']),
      password: serializer.fromJson<String>(json['password']),
      smtpPasswordKey: serializer.fromJson<String>(json['smtpPasswordKey']),
      useSsl: serializer.fromJson<bool>(json['useSsl']),
      authMode: serializer.fromJson<String>(json['authMode']),
      oauthProvider: serializer.fromJson<String?>(json['oauthProvider']),
      oauthAccountEmail: serializer.fromJson<String?>(
        json['oauthAccountEmail'],
      ),
      oauthTokenKey: serializer.fromJson<String?>(json['oauthTokenKey']),
      oauthConnectedAt: serializer.fromJson<DateTime?>(
        json['oauthConnectedAt'],
      ),
      recipients: serializer.fromJson<String>(json['recipients']),
      notifyOnSuccess: serializer.fromJson<bool>(json['notifyOnSuccess']),
      notifyOnError: serializer.fromJson<bool>(json['notifyOnError']),
      notifyOnWarning: serializer.fromJson<bool>(json['notifyOnWarning']),
      attachLog: serializer.fromJson<bool>(json['attachLog']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'configName': serializer.toJson<String>(configName),
      'senderName': serializer.toJson<String>(senderName),
      'fromEmail': serializer.toJson<String>(fromEmail),
      'fromName': serializer.toJson<String>(fromName),
      'smtpServer': serializer.toJson<String>(smtpServer),
      'smtpPort': serializer.toJson<int>(smtpPort),
      'username': serializer.toJson<String>(username),
      'password': serializer.toJson<String>(password),
      'smtpPasswordKey': serializer.toJson<String>(smtpPasswordKey),
      'useSsl': serializer.toJson<bool>(useSsl),
      'authMode': serializer.toJson<String>(authMode),
      'oauthProvider': serializer.toJson<String?>(oauthProvider),
      'oauthAccountEmail': serializer.toJson<String?>(oauthAccountEmail),
      'oauthTokenKey': serializer.toJson<String?>(oauthTokenKey),
      'oauthConnectedAt': serializer.toJson<DateTime?>(oauthConnectedAt),
      'recipients': serializer.toJson<String>(recipients),
      'notifyOnSuccess': serializer.toJson<bool>(notifyOnSuccess),
      'notifyOnError': serializer.toJson<bool>(notifyOnError),
      'notifyOnWarning': serializer.toJson<bool>(notifyOnWarning),
      'attachLog': serializer.toJson<bool>(attachLog),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  EmailConfigsTableData copyWith({
    String? id,
    String? configName,
    String? senderName,
    String? fromEmail,
    String? fromName,
    String? smtpServer,
    int? smtpPort,
    String? username,
    String? password,
    String? smtpPasswordKey,
    bool? useSsl,
    String? authMode,
    Value<String?> oauthProvider = const Value.absent(),
    Value<String?> oauthAccountEmail = const Value.absent(),
    Value<String?> oauthTokenKey = const Value.absent(),
    Value<DateTime?> oauthConnectedAt = const Value.absent(),
    String? recipients,
    bool? notifyOnSuccess,
    bool? notifyOnError,
    bool? notifyOnWarning,
    bool? attachLog,
    bool? enabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => EmailConfigsTableData(
    id: id ?? this.id,
    configName: configName ?? this.configName,
    senderName: senderName ?? this.senderName,
    fromEmail: fromEmail ?? this.fromEmail,
    fromName: fromName ?? this.fromName,
    smtpServer: smtpServer ?? this.smtpServer,
    smtpPort: smtpPort ?? this.smtpPort,
    username: username ?? this.username,
    password: password ?? this.password,
    smtpPasswordKey: smtpPasswordKey ?? this.smtpPasswordKey,
    useSsl: useSsl ?? this.useSsl,
    authMode: authMode ?? this.authMode,
    oauthProvider: oauthProvider.present
        ? oauthProvider.value
        : this.oauthProvider,
    oauthAccountEmail: oauthAccountEmail.present
        ? oauthAccountEmail.value
        : this.oauthAccountEmail,
    oauthTokenKey: oauthTokenKey.present
        ? oauthTokenKey.value
        : this.oauthTokenKey,
    oauthConnectedAt: oauthConnectedAt.present
        ? oauthConnectedAt.value
        : this.oauthConnectedAt,
    recipients: recipients ?? this.recipients,
    notifyOnSuccess: notifyOnSuccess ?? this.notifyOnSuccess,
    notifyOnError: notifyOnError ?? this.notifyOnError,
    notifyOnWarning: notifyOnWarning ?? this.notifyOnWarning,
    attachLog: attachLog ?? this.attachLog,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EmailConfigsTableData copyWithCompanion(EmailConfigsTableCompanion data) {
    return EmailConfigsTableData(
      id: data.id.present ? data.id.value : this.id,
      configName: data.configName.present
          ? data.configName.value
          : this.configName,
      senderName: data.senderName.present
          ? data.senderName.value
          : this.senderName,
      fromEmail: data.fromEmail.present ? data.fromEmail.value : this.fromEmail,
      fromName: data.fromName.present ? data.fromName.value : this.fromName,
      smtpServer: data.smtpServer.present
          ? data.smtpServer.value
          : this.smtpServer,
      smtpPort: data.smtpPort.present ? data.smtpPort.value : this.smtpPort,
      username: data.username.present ? data.username.value : this.username,
      password: data.password.present ? data.password.value : this.password,
      smtpPasswordKey: data.smtpPasswordKey.present
          ? data.smtpPasswordKey.value
          : this.smtpPasswordKey,
      useSsl: data.useSsl.present ? data.useSsl.value : this.useSsl,
      authMode: data.authMode.present ? data.authMode.value : this.authMode,
      oauthProvider: data.oauthProvider.present
          ? data.oauthProvider.value
          : this.oauthProvider,
      oauthAccountEmail: data.oauthAccountEmail.present
          ? data.oauthAccountEmail.value
          : this.oauthAccountEmail,
      oauthTokenKey: data.oauthTokenKey.present
          ? data.oauthTokenKey.value
          : this.oauthTokenKey,
      oauthConnectedAt: data.oauthConnectedAt.present
          ? data.oauthConnectedAt.value
          : this.oauthConnectedAt,
      recipients: data.recipients.present
          ? data.recipients.value
          : this.recipients,
      notifyOnSuccess: data.notifyOnSuccess.present
          ? data.notifyOnSuccess.value
          : this.notifyOnSuccess,
      notifyOnError: data.notifyOnError.present
          ? data.notifyOnError.value
          : this.notifyOnError,
      notifyOnWarning: data.notifyOnWarning.present
          ? data.notifyOnWarning.value
          : this.notifyOnWarning,
      attachLog: data.attachLog.present ? data.attachLog.value : this.attachLog,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmailConfigsTableData(')
          ..write('id: $id, ')
          ..write('configName: $configName, ')
          ..write('senderName: $senderName, ')
          ..write('fromEmail: $fromEmail, ')
          ..write('fromName: $fromName, ')
          ..write('smtpServer: $smtpServer, ')
          ..write('smtpPort: $smtpPort, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('smtpPasswordKey: $smtpPasswordKey, ')
          ..write('useSsl: $useSsl, ')
          ..write('authMode: $authMode, ')
          ..write('oauthProvider: $oauthProvider, ')
          ..write('oauthAccountEmail: $oauthAccountEmail, ')
          ..write('oauthTokenKey: $oauthTokenKey, ')
          ..write('oauthConnectedAt: $oauthConnectedAt, ')
          ..write('recipients: $recipients, ')
          ..write('notifyOnSuccess: $notifyOnSuccess, ')
          ..write('notifyOnError: $notifyOnError, ')
          ..write('notifyOnWarning: $notifyOnWarning, ')
          ..write('attachLog: $attachLog, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    configName,
    senderName,
    fromEmail,
    fromName,
    smtpServer,
    smtpPort,
    username,
    password,
    smtpPasswordKey,
    useSsl,
    authMode,
    oauthProvider,
    oauthAccountEmail,
    oauthTokenKey,
    oauthConnectedAt,
    recipients,
    notifyOnSuccess,
    notifyOnError,
    notifyOnWarning,
    attachLog,
    enabled,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmailConfigsTableData &&
          other.id == this.id &&
          other.configName == this.configName &&
          other.senderName == this.senderName &&
          other.fromEmail == this.fromEmail &&
          other.fromName == this.fromName &&
          other.smtpServer == this.smtpServer &&
          other.smtpPort == this.smtpPort &&
          other.username == this.username &&
          other.password == this.password &&
          other.smtpPasswordKey == this.smtpPasswordKey &&
          other.useSsl == this.useSsl &&
          other.authMode == this.authMode &&
          other.oauthProvider == this.oauthProvider &&
          other.oauthAccountEmail == this.oauthAccountEmail &&
          other.oauthTokenKey == this.oauthTokenKey &&
          other.oauthConnectedAt == this.oauthConnectedAt &&
          other.recipients == this.recipients &&
          other.notifyOnSuccess == this.notifyOnSuccess &&
          other.notifyOnError == this.notifyOnError &&
          other.notifyOnWarning == this.notifyOnWarning &&
          other.attachLog == this.attachLog &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class EmailConfigsTableCompanion
    extends UpdateCompanion<EmailConfigsTableData> {
  final Value<String> id;
  final Value<String> configName;
  final Value<String> senderName;
  final Value<String> fromEmail;
  final Value<String> fromName;
  final Value<String> smtpServer;
  final Value<int> smtpPort;
  final Value<String> username;
  final Value<String> password;
  final Value<String> smtpPasswordKey;
  final Value<bool> useSsl;
  final Value<String> authMode;
  final Value<String?> oauthProvider;
  final Value<String?> oauthAccountEmail;
  final Value<String?> oauthTokenKey;
  final Value<DateTime?> oauthConnectedAt;
  final Value<String> recipients;
  final Value<bool> notifyOnSuccess;
  final Value<bool> notifyOnError;
  final Value<bool> notifyOnWarning;
  final Value<bool> attachLog;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const EmailConfigsTableCompanion({
    this.id = const Value.absent(),
    this.configName = const Value.absent(),
    this.senderName = const Value.absent(),
    this.fromEmail = const Value.absent(),
    this.fromName = const Value.absent(),
    this.smtpServer = const Value.absent(),
    this.smtpPort = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.smtpPasswordKey = const Value.absent(),
    this.useSsl = const Value.absent(),
    this.authMode = const Value.absent(),
    this.oauthProvider = const Value.absent(),
    this.oauthAccountEmail = const Value.absent(),
    this.oauthTokenKey = const Value.absent(),
    this.oauthConnectedAt = const Value.absent(),
    this.recipients = const Value.absent(),
    this.notifyOnSuccess = const Value.absent(),
    this.notifyOnError = const Value.absent(),
    this.notifyOnWarning = const Value.absent(),
    this.attachLog = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmailConfigsTableCompanion.insert({
    required String id,
    this.configName = const Value.absent(),
    this.senderName = const Value.absent(),
    this.fromEmail = const Value.absent(),
    this.fromName = const Value.absent(),
    this.smtpServer = const Value.absent(),
    this.smtpPort = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.smtpPasswordKey = const Value.absent(),
    this.useSsl = const Value.absent(),
    this.authMode = const Value.absent(),
    this.oauthProvider = const Value.absent(),
    this.oauthAccountEmail = const Value.absent(),
    this.oauthTokenKey = const Value.absent(),
    this.oauthConnectedAt = const Value.absent(),
    this.recipients = const Value.absent(),
    this.notifyOnSuccess = const Value.absent(),
    this.notifyOnError = const Value.absent(),
    this.notifyOnWarning = const Value.absent(),
    this.attachLog = const Value.absent(),
    this.enabled = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<EmailConfigsTableData> custom({
    Expression<String>? id,
    Expression<String>? configName,
    Expression<String>? senderName,
    Expression<String>? fromEmail,
    Expression<String>? fromName,
    Expression<String>? smtpServer,
    Expression<int>? smtpPort,
    Expression<String>? username,
    Expression<String>? password,
    Expression<String>? smtpPasswordKey,
    Expression<bool>? useSsl,
    Expression<String>? authMode,
    Expression<String>? oauthProvider,
    Expression<String>? oauthAccountEmail,
    Expression<String>? oauthTokenKey,
    Expression<DateTime>? oauthConnectedAt,
    Expression<String>? recipients,
    Expression<bool>? notifyOnSuccess,
    Expression<bool>? notifyOnError,
    Expression<bool>? notifyOnWarning,
    Expression<bool>? attachLog,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (configName != null) 'config_name': configName,
      if (senderName != null) 'sender_name': senderName,
      if (fromEmail != null) 'from_email': fromEmail,
      if (fromName != null) 'from_name': fromName,
      if (smtpServer != null) 'smtp_server': smtpServer,
      if (smtpPort != null) 'smtp_port': smtpPort,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (smtpPasswordKey != null) 'smtp_password_key': smtpPasswordKey,
      if (useSsl != null) 'use_ssl': useSsl,
      if (authMode != null) 'auth_mode': authMode,
      if (oauthProvider != null) 'oauth_provider': oauthProvider,
      if (oauthAccountEmail != null) 'oauth_account_email': oauthAccountEmail,
      if (oauthTokenKey != null) 'oauth_token_key': oauthTokenKey,
      if (oauthConnectedAt != null) 'oauth_connected_at': oauthConnectedAt,
      if (recipients != null) 'recipients': recipients,
      if (notifyOnSuccess != null) 'notify_on_success': notifyOnSuccess,
      if (notifyOnError != null) 'notify_on_error': notifyOnError,
      if (notifyOnWarning != null) 'notify_on_warning': notifyOnWarning,
      if (attachLog != null) 'attach_log': attachLog,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmailConfigsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? configName,
    Value<String>? senderName,
    Value<String>? fromEmail,
    Value<String>? fromName,
    Value<String>? smtpServer,
    Value<int>? smtpPort,
    Value<String>? username,
    Value<String>? password,
    Value<String>? smtpPasswordKey,
    Value<bool>? useSsl,
    Value<String>? authMode,
    Value<String?>? oauthProvider,
    Value<String?>? oauthAccountEmail,
    Value<String?>? oauthTokenKey,
    Value<DateTime?>? oauthConnectedAt,
    Value<String>? recipients,
    Value<bool>? notifyOnSuccess,
    Value<bool>? notifyOnError,
    Value<bool>? notifyOnWarning,
    Value<bool>? attachLog,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return EmailConfigsTableCompanion(
      id: id ?? this.id,
      configName: configName ?? this.configName,
      senderName: senderName ?? this.senderName,
      fromEmail: fromEmail ?? this.fromEmail,
      fromName: fromName ?? this.fromName,
      smtpServer: smtpServer ?? this.smtpServer,
      smtpPort: smtpPort ?? this.smtpPort,
      username: username ?? this.username,
      password: password ?? this.password,
      smtpPasswordKey: smtpPasswordKey ?? this.smtpPasswordKey,
      useSsl: useSsl ?? this.useSsl,
      authMode: authMode ?? this.authMode,
      oauthProvider: oauthProvider ?? this.oauthProvider,
      oauthAccountEmail: oauthAccountEmail ?? this.oauthAccountEmail,
      oauthTokenKey: oauthTokenKey ?? this.oauthTokenKey,
      oauthConnectedAt: oauthConnectedAt ?? this.oauthConnectedAt,
      recipients: recipients ?? this.recipients,
      notifyOnSuccess: notifyOnSuccess ?? this.notifyOnSuccess,
      notifyOnError: notifyOnError ?? this.notifyOnError,
      notifyOnWarning: notifyOnWarning ?? this.notifyOnWarning,
      attachLog: attachLog ?? this.attachLog,
      enabled: enabled ?? this.enabled,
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
    if (configName.present) {
      map['config_name'] = Variable<String>(configName.value);
    }
    if (senderName.present) {
      map['sender_name'] = Variable<String>(senderName.value);
    }
    if (fromEmail.present) {
      map['from_email'] = Variable<String>(fromEmail.value);
    }
    if (fromName.present) {
      map['from_name'] = Variable<String>(fromName.value);
    }
    if (smtpServer.present) {
      map['smtp_server'] = Variable<String>(smtpServer.value);
    }
    if (smtpPort.present) {
      map['smtp_port'] = Variable<int>(smtpPort.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (smtpPasswordKey.present) {
      map['smtp_password_key'] = Variable<String>(smtpPasswordKey.value);
    }
    if (useSsl.present) {
      map['use_ssl'] = Variable<bool>(useSsl.value);
    }
    if (authMode.present) {
      map['auth_mode'] = Variable<String>(authMode.value);
    }
    if (oauthProvider.present) {
      map['oauth_provider'] = Variable<String>(oauthProvider.value);
    }
    if (oauthAccountEmail.present) {
      map['oauth_account_email'] = Variable<String>(oauthAccountEmail.value);
    }
    if (oauthTokenKey.present) {
      map['oauth_token_key'] = Variable<String>(oauthTokenKey.value);
    }
    if (oauthConnectedAt.present) {
      map['oauth_connected_at'] = Variable<DateTime>(oauthConnectedAt.value);
    }
    if (recipients.present) {
      map['recipients'] = Variable<String>(recipients.value);
    }
    if (notifyOnSuccess.present) {
      map['notify_on_success'] = Variable<bool>(notifyOnSuccess.value);
    }
    if (notifyOnError.present) {
      map['notify_on_error'] = Variable<bool>(notifyOnError.value);
    }
    if (notifyOnWarning.present) {
      map['notify_on_warning'] = Variable<bool>(notifyOnWarning.value);
    }
    if (attachLog.present) {
      map['attach_log'] = Variable<bool>(attachLog.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmailConfigsTableCompanion(')
          ..write('id: $id, ')
          ..write('configName: $configName, ')
          ..write('senderName: $senderName, ')
          ..write('fromEmail: $fromEmail, ')
          ..write('fromName: $fromName, ')
          ..write('smtpServer: $smtpServer, ')
          ..write('smtpPort: $smtpPort, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('smtpPasswordKey: $smtpPasswordKey, ')
          ..write('useSsl: $useSsl, ')
          ..write('authMode: $authMode, ')
          ..write('oauthProvider: $oauthProvider, ')
          ..write('oauthAccountEmail: $oauthAccountEmail, ')
          ..write('oauthTokenKey: $oauthTokenKey, ')
          ..write('oauthConnectedAt: $oauthConnectedAt, ')
          ..write('recipients: $recipients, ')
          ..write('notifyOnSuccess: $notifyOnSuccess, ')
          ..write('notifyOnError: $notifyOnError, ')
          ..write('notifyOnWarning: $notifyOnWarning, ')
          ..write('attachLog: $attachLog, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EmailNotificationTargetsTableTable extends EmailNotificationTargetsTable
    with
        TableInfo<
          $EmailNotificationTargetsTableTable,
          EmailNotificationTargetsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmailNotificationTargetsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailConfigIdMeta = const VerificationMeta(
    'emailConfigId',
  );
  @override
  late final GeneratedColumn<String> emailConfigId = GeneratedColumn<String>(
    'email_config_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES email_configs_table (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _recipientEmailMeta = const VerificationMeta(
    'recipientEmail',
  );
  @override
  late final GeneratedColumn<String> recipientEmail = GeneratedColumn<String>(
    'recipient_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notifyOnSuccessMeta = const VerificationMeta(
    'notifyOnSuccess',
  );
  @override
  late final GeneratedColumn<bool> notifyOnSuccess = GeneratedColumn<bool>(
    'notify_on_success',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_on_success" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notifyOnErrorMeta = const VerificationMeta(
    'notifyOnError',
  );
  @override
  late final GeneratedColumn<bool> notifyOnError = GeneratedColumn<bool>(
    'notify_on_error',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_on_error" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notifyOnWarningMeta = const VerificationMeta(
    'notifyOnWarning',
  );
  @override
  late final GeneratedColumn<bool> notifyOnWarning = GeneratedColumn<bool>(
    'notify_on_warning',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_on_warning" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    emailConfigId,
    recipientEmail,
    notifyOnSuccess,
    notifyOnError,
    notifyOnWarning,
    enabled,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'email_notification_targets_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmailNotificationTargetsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('email_config_id')) {
      context.handle(
        _emailConfigIdMeta,
        emailConfigId.isAcceptableOrUnknown(
          data['email_config_id']!,
          _emailConfigIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_emailConfigIdMeta);
    }
    if (data.containsKey('recipient_email')) {
      context.handle(
        _recipientEmailMeta,
        recipientEmail.isAcceptableOrUnknown(
          data['recipient_email']!,
          _recipientEmailMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recipientEmailMeta);
    }
    if (data.containsKey('notify_on_success')) {
      context.handle(
        _notifyOnSuccessMeta,
        notifyOnSuccess.isAcceptableOrUnknown(
          data['notify_on_success']!,
          _notifyOnSuccessMeta,
        ),
      );
    }
    if (data.containsKey('notify_on_error')) {
      context.handle(
        _notifyOnErrorMeta,
        notifyOnError.isAcceptableOrUnknown(
          data['notify_on_error']!,
          _notifyOnErrorMeta,
        ),
      );
    }
    if (data.containsKey('notify_on_warning')) {
      context.handle(
        _notifyOnWarningMeta,
        notifyOnWarning.isAcceptableOrUnknown(
          data['notify_on_warning']!,
          _notifyOnWarningMeta,
        ),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {emailConfigId, recipientEmail},
  ];
  @override
  EmailNotificationTargetsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmailNotificationTargetsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      emailConfigId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email_config_id'],
      )!,
      recipientEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipient_email'],
      )!,
      notifyOnSuccess: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_on_success'],
      )!,
      notifyOnError: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_on_error'],
      )!,
      notifyOnWarning: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_on_warning'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $EmailNotificationTargetsTableTable createAlias(String alias) {
    return $EmailNotificationTargetsTableTable(attachedDatabase, alias);
  }
}

class EmailNotificationTargetsTableData extends DataClass
    implements Insertable<EmailNotificationTargetsTableData> {
  final String id;
  final String emailConfigId;
  final String recipientEmail;
  final bool notifyOnSuccess;
  final bool notifyOnError;
  final bool notifyOnWarning;
  final bool enabled;
  final DateTime createdAt;
  final DateTime updatedAt;
  const EmailNotificationTargetsTableData({
    required this.id,
    required this.emailConfigId,
    required this.recipientEmail,
    required this.notifyOnSuccess,
    required this.notifyOnError,
    required this.notifyOnWarning,
    required this.enabled,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['email_config_id'] = Variable<String>(emailConfigId);
    map['recipient_email'] = Variable<String>(recipientEmail);
    map['notify_on_success'] = Variable<bool>(notifyOnSuccess);
    map['notify_on_error'] = Variable<bool>(notifyOnError);
    map['notify_on_warning'] = Variable<bool>(notifyOnWarning);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  EmailNotificationTargetsTableCompanion toCompanion(bool nullToAbsent) {
    return EmailNotificationTargetsTableCompanion(
      id: Value(id),
      emailConfigId: Value(emailConfigId),
      recipientEmail: Value(recipientEmail),
      notifyOnSuccess: Value(notifyOnSuccess),
      notifyOnError: Value(notifyOnError),
      notifyOnWarning: Value(notifyOnWarning),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory EmailNotificationTargetsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmailNotificationTargetsTableData(
      id: serializer.fromJson<String>(json['id']),
      emailConfigId: serializer.fromJson<String>(json['emailConfigId']),
      recipientEmail: serializer.fromJson<String>(json['recipientEmail']),
      notifyOnSuccess: serializer.fromJson<bool>(json['notifyOnSuccess']),
      notifyOnError: serializer.fromJson<bool>(json['notifyOnError']),
      notifyOnWarning: serializer.fromJson<bool>(json['notifyOnWarning']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'emailConfigId': serializer.toJson<String>(emailConfigId),
      'recipientEmail': serializer.toJson<String>(recipientEmail),
      'notifyOnSuccess': serializer.toJson<bool>(notifyOnSuccess),
      'notifyOnError': serializer.toJson<bool>(notifyOnError),
      'notifyOnWarning': serializer.toJson<bool>(notifyOnWarning),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  EmailNotificationTargetsTableData copyWith({
    String? id,
    String? emailConfigId,
    String? recipientEmail,
    bool? notifyOnSuccess,
    bool? notifyOnError,
    bool? notifyOnWarning,
    bool? enabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => EmailNotificationTargetsTableData(
    id: id ?? this.id,
    emailConfigId: emailConfigId ?? this.emailConfigId,
    recipientEmail: recipientEmail ?? this.recipientEmail,
    notifyOnSuccess: notifyOnSuccess ?? this.notifyOnSuccess,
    notifyOnError: notifyOnError ?? this.notifyOnError,
    notifyOnWarning: notifyOnWarning ?? this.notifyOnWarning,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EmailNotificationTargetsTableData copyWithCompanion(
    EmailNotificationTargetsTableCompanion data,
  ) {
    return EmailNotificationTargetsTableData(
      id: data.id.present ? data.id.value : this.id,
      emailConfigId: data.emailConfigId.present
          ? data.emailConfigId.value
          : this.emailConfigId,
      recipientEmail: data.recipientEmail.present
          ? data.recipientEmail.value
          : this.recipientEmail,
      notifyOnSuccess: data.notifyOnSuccess.present
          ? data.notifyOnSuccess.value
          : this.notifyOnSuccess,
      notifyOnError: data.notifyOnError.present
          ? data.notifyOnError.value
          : this.notifyOnError,
      notifyOnWarning: data.notifyOnWarning.present
          ? data.notifyOnWarning.value
          : this.notifyOnWarning,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmailNotificationTargetsTableData(')
          ..write('id: $id, ')
          ..write('emailConfigId: $emailConfigId, ')
          ..write('recipientEmail: $recipientEmail, ')
          ..write('notifyOnSuccess: $notifyOnSuccess, ')
          ..write('notifyOnError: $notifyOnError, ')
          ..write('notifyOnWarning: $notifyOnWarning, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    emailConfigId,
    recipientEmail,
    notifyOnSuccess,
    notifyOnError,
    notifyOnWarning,
    enabled,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmailNotificationTargetsTableData &&
          other.id == this.id &&
          other.emailConfigId == this.emailConfigId &&
          other.recipientEmail == this.recipientEmail &&
          other.notifyOnSuccess == this.notifyOnSuccess &&
          other.notifyOnError == this.notifyOnError &&
          other.notifyOnWarning == this.notifyOnWarning &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class EmailNotificationTargetsTableCompanion
    extends UpdateCompanion<EmailNotificationTargetsTableData> {
  final Value<String> id;
  final Value<String> emailConfigId;
  final Value<String> recipientEmail;
  final Value<bool> notifyOnSuccess;
  final Value<bool> notifyOnError;
  final Value<bool> notifyOnWarning;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const EmailNotificationTargetsTableCompanion({
    this.id = const Value.absent(),
    this.emailConfigId = const Value.absent(),
    this.recipientEmail = const Value.absent(),
    this.notifyOnSuccess = const Value.absent(),
    this.notifyOnError = const Value.absent(),
    this.notifyOnWarning = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmailNotificationTargetsTableCompanion.insert({
    required String id,
    required String emailConfigId,
    required String recipientEmail,
    this.notifyOnSuccess = const Value.absent(),
    this.notifyOnError = const Value.absent(),
    this.notifyOnWarning = const Value.absent(),
    this.enabled = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       emailConfigId = Value(emailConfigId),
       recipientEmail = Value(recipientEmail),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<EmailNotificationTargetsTableData> custom({
    Expression<String>? id,
    Expression<String>? emailConfigId,
    Expression<String>? recipientEmail,
    Expression<bool>? notifyOnSuccess,
    Expression<bool>? notifyOnError,
    Expression<bool>? notifyOnWarning,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (emailConfigId != null) 'email_config_id': emailConfigId,
      if (recipientEmail != null) 'recipient_email': recipientEmail,
      if (notifyOnSuccess != null) 'notify_on_success': notifyOnSuccess,
      if (notifyOnError != null) 'notify_on_error': notifyOnError,
      if (notifyOnWarning != null) 'notify_on_warning': notifyOnWarning,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmailNotificationTargetsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? emailConfigId,
    Value<String>? recipientEmail,
    Value<bool>? notifyOnSuccess,
    Value<bool>? notifyOnError,
    Value<bool>? notifyOnWarning,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return EmailNotificationTargetsTableCompanion(
      id: id ?? this.id,
      emailConfigId: emailConfigId ?? this.emailConfigId,
      recipientEmail: recipientEmail ?? this.recipientEmail,
      notifyOnSuccess: notifyOnSuccess ?? this.notifyOnSuccess,
      notifyOnError: notifyOnError ?? this.notifyOnError,
      notifyOnWarning: notifyOnWarning ?? this.notifyOnWarning,
      enabled: enabled ?? this.enabled,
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
    if (emailConfigId.present) {
      map['email_config_id'] = Variable<String>(emailConfigId.value);
    }
    if (recipientEmail.present) {
      map['recipient_email'] = Variable<String>(recipientEmail.value);
    }
    if (notifyOnSuccess.present) {
      map['notify_on_success'] = Variable<bool>(notifyOnSuccess.value);
    }
    if (notifyOnError.present) {
      map['notify_on_error'] = Variable<bool>(notifyOnError.value);
    }
    if (notifyOnWarning.present) {
      map['notify_on_warning'] = Variable<bool>(notifyOnWarning.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmailNotificationTargetsTableCompanion(')
          ..write('id: $id, ')
          ..write('emailConfigId: $emailConfigId, ')
          ..write('recipientEmail: $recipientEmail, ')
          ..write('notifyOnSuccess: $notifyOnSuccess, ')
          ..write('notifyOnError: $notifyOnError, ')
          ..write('notifyOnWarning: $notifyOnWarning, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EmailTestAuditTableTable extends EmailTestAuditTable
    with TableInfo<$EmailTestAuditTableTable, EmailTestAuditTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmailTestAuditTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _configIdMeta = const VerificationMeta(
    'configId',
  );
  @override
  late final GeneratedColumn<String> configId = GeneratedColumn<String>(
    'config_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correlationIdMeta = const VerificationMeta(
    'correlationId',
  );
  @override
  late final GeneratedColumn<String> correlationId = GeneratedColumn<String>(
    'correlation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipientEmailMeta = const VerificationMeta(
    'recipientEmail',
  );
  @override
  late final GeneratedColumn<String> recipientEmail = GeneratedColumn<String>(
    'recipient_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _senderEmailMeta = const VerificationMeta(
    'senderEmail',
  );
  @override
  late final GeneratedColumn<String> senderEmail = GeneratedColumn<String>(
    'sender_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _smtpServerMeta = const VerificationMeta(
    'smtpServer',
  );
  @override
  late final GeneratedColumn<String> smtpServer = GeneratedColumn<String>(
    'smtp_server',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _smtpPortMeta = const VerificationMeta(
    'smtpPort',
  );
  @override
  late final GeneratedColumn<int> smtpPort = GeneratedColumn<int>(
    'smtp_port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _errorTypeMeta = const VerificationMeta(
    'errorType',
  );
  @override
  late final GeneratedColumn<String> errorType = GeneratedColumn<String>(
    'error_type',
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
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    configId,
    correlationId,
    recipientEmail,
    senderEmail,
    smtpServer,
    smtpPort,
    status,
    errorType,
    errorMessage,
    attempts,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'email_test_audit_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmailTestAuditTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('config_id')) {
      context.handle(
        _configIdMeta,
        configId.isAcceptableOrUnknown(data['config_id']!, _configIdMeta),
      );
    } else if (isInserting) {
      context.missing(_configIdMeta);
    }
    if (data.containsKey('correlation_id')) {
      context.handle(
        _correlationIdMeta,
        correlationId.isAcceptableOrUnknown(
          data['correlation_id']!,
          _correlationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correlationIdMeta);
    }
    if (data.containsKey('recipient_email')) {
      context.handle(
        _recipientEmailMeta,
        recipientEmail.isAcceptableOrUnknown(
          data['recipient_email']!,
          _recipientEmailMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recipientEmailMeta);
    }
    if (data.containsKey('sender_email')) {
      context.handle(
        _senderEmailMeta,
        senderEmail.isAcceptableOrUnknown(
          data['sender_email']!,
          _senderEmailMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_senderEmailMeta);
    }
    if (data.containsKey('smtp_server')) {
      context.handle(
        _smtpServerMeta,
        smtpServer.isAcceptableOrUnknown(data['smtp_server']!, _smtpServerMeta),
      );
    } else if (isInserting) {
      context.missing(_smtpServerMeta);
    }
    if (data.containsKey('smtp_port')) {
      context.handle(
        _smtpPortMeta,
        smtpPort.isAcceptableOrUnknown(data['smtp_port']!, _smtpPortMeta),
      );
    } else if (isInserting) {
      context.missing(_smtpPortMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('error_type')) {
      context.handle(
        _errorTypeMeta,
        errorType.isAcceptableOrUnknown(data['error_type']!, _errorTypeMeta),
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
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EmailTestAuditTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmailTestAuditTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      configId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}config_id'],
      )!,
      correlationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}correlation_id'],
      )!,
      recipientEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipient_email'],
      )!,
      senderEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sender_email'],
      )!,
      smtpServer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}smtp_server'],
      )!,
      smtpPort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}smtp_port'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      errorType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_type'],
      ),
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EmailTestAuditTableTable createAlias(String alias) {
    return $EmailTestAuditTableTable(attachedDatabase, alias);
  }
}

class EmailTestAuditTableData extends DataClass
    implements Insertable<EmailTestAuditTableData> {
  final String id;
  final String configId;
  final String correlationId;
  final String recipientEmail;
  final String senderEmail;
  final String smtpServer;
  final int smtpPort;
  final String status;
  final String? errorType;
  final String? errorMessage;
  final int attempts;
  final DateTime createdAt;
  const EmailTestAuditTableData({
    required this.id,
    required this.configId,
    required this.correlationId,
    required this.recipientEmail,
    required this.senderEmail,
    required this.smtpServer,
    required this.smtpPort,
    required this.status,
    this.errorType,
    this.errorMessage,
    required this.attempts,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['config_id'] = Variable<String>(configId);
    map['correlation_id'] = Variable<String>(correlationId);
    map['recipient_email'] = Variable<String>(recipientEmail);
    map['sender_email'] = Variable<String>(senderEmail);
    map['smtp_server'] = Variable<String>(smtpServer);
    map['smtp_port'] = Variable<int>(smtpPort);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || errorType != null) {
      map['error_type'] = Variable<String>(errorType);
    }
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['attempts'] = Variable<int>(attempts);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EmailTestAuditTableCompanion toCompanion(bool nullToAbsent) {
    return EmailTestAuditTableCompanion(
      id: Value(id),
      configId: Value(configId),
      correlationId: Value(correlationId),
      recipientEmail: Value(recipientEmail),
      senderEmail: Value(senderEmail),
      smtpServer: Value(smtpServer),
      smtpPort: Value(smtpPort),
      status: Value(status),
      errorType: errorType == null && nullToAbsent
          ? const Value.absent()
          : Value(errorType),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      attempts: Value(attempts),
      createdAt: Value(createdAt),
    );
  }

  factory EmailTestAuditTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmailTestAuditTableData(
      id: serializer.fromJson<String>(json['id']),
      configId: serializer.fromJson<String>(json['configId']),
      correlationId: serializer.fromJson<String>(json['correlationId']),
      recipientEmail: serializer.fromJson<String>(json['recipientEmail']),
      senderEmail: serializer.fromJson<String>(json['senderEmail']),
      smtpServer: serializer.fromJson<String>(json['smtpServer']),
      smtpPort: serializer.fromJson<int>(json['smtpPort']),
      status: serializer.fromJson<String>(json['status']),
      errorType: serializer.fromJson<String?>(json['errorType']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      attempts: serializer.fromJson<int>(json['attempts']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'configId': serializer.toJson<String>(configId),
      'correlationId': serializer.toJson<String>(correlationId),
      'recipientEmail': serializer.toJson<String>(recipientEmail),
      'senderEmail': serializer.toJson<String>(senderEmail),
      'smtpServer': serializer.toJson<String>(smtpServer),
      'smtpPort': serializer.toJson<int>(smtpPort),
      'status': serializer.toJson<String>(status),
      'errorType': serializer.toJson<String?>(errorType),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'attempts': serializer.toJson<int>(attempts),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EmailTestAuditTableData copyWith({
    String? id,
    String? configId,
    String? correlationId,
    String? recipientEmail,
    String? senderEmail,
    String? smtpServer,
    int? smtpPort,
    String? status,
    Value<String?> errorType = const Value.absent(),
    Value<String?> errorMessage = const Value.absent(),
    int? attempts,
    DateTime? createdAt,
  }) => EmailTestAuditTableData(
    id: id ?? this.id,
    configId: configId ?? this.configId,
    correlationId: correlationId ?? this.correlationId,
    recipientEmail: recipientEmail ?? this.recipientEmail,
    senderEmail: senderEmail ?? this.senderEmail,
    smtpServer: smtpServer ?? this.smtpServer,
    smtpPort: smtpPort ?? this.smtpPort,
    status: status ?? this.status,
    errorType: errorType.present ? errorType.value : this.errorType,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    attempts: attempts ?? this.attempts,
    createdAt: createdAt ?? this.createdAt,
  );
  EmailTestAuditTableData copyWithCompanion(EmailTestAuditTableCompanion data) {
    return EmailTestAuditTableData(
      id: data.id.present ? data.id.value : this.id,
      configId: data.configId.present ? data.configId.value : this.configId,
      correlationId: data.correlationId.present
          ? data.correlationId.value
          : this.correlationId,
      recipientEmail: data.recipientEmail.present
          ? data.recipientEmail.value
          : this.recipientEmail,
      senderEmail: data.senderEmail.present
          ? data.senderEmail.value
          : this.senderEmail,
      smtpServer: data.smtpServer.present
          ? data.smtpServer.value
          : this.smtpServer,
      smtpPort: data.smtpPort.present ? data.smtpPort.value : this.smtpPort,
      status: data.status.present ? data.status.value : this.status,
      errorType: data.errorType.present ? data.errorType.value : this.errorType,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmailTestAuditTableData(')
          ..write('id: $id, ')
          ..write('configId: $configId, ')
          ..write('correlationId: $correlationId, ')
          ..write('recipientEmail: $recipientEmail, ')
          ..write('senderEmail: $senderEmail, ')
          ..write('smtpServer: $smtpServer, ')
          ..write('smtpPort: $smtpPort, ')
          ..write('status: $status, ')
          ..write('errorType: $errorType, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('attempts: $attempts, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    configId,
    correlationId,
    recipientEmail,
    senderEmail,
    smtpServer,
    smtpPort,
    status,
    errorType,
    errorMessage,
    attempts,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmailTestAuditTableData &&
          other.id == this.id &&
          other.configId == this.configId &&
          other.correlationId == this.correlationId &&
          other.recipientEmail == this.recipientEmail &&
          other.senderEmail == this.senderEmail &&
          other.smtpServer == this.smtpServer &&
          other.smtpPort == this.smtpPort &&
          other.status == this.status &&
          other.errorType == this.errorType &&
          other.errorMessage == this.errorMessage &&
          other.attempts == this.attempts &&
          other.createdAt == this.createdAt);
}

class EmailTestAuditTableCompanion
    extends UpdateCompanion<EmailTestAuditTableData> {
  final Value<String> id;
  final Value<String> configId;
  final Value<String> correlationId;
  final Value<String> recipientEmail;
  final Value<String> senderEmail;
  final Value<String> smtpServer;
  final Value<int> smtpPort;
  final Value<String> status;
  final Value<String?> errorType;
  final Value<String?> errorMessage;
  final Value<int> attempts;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const EmailTestAuditTableCompanion({
    this.id = const Value.absent(),
    this.configId = const Value.absent(),
    this.correlationId = const Value.absent(),
    this.recipientEmail = const Value.absent(),
    this.senderEmail = const Value.absent(),
    this.smtpServer = const Value.absent(),
    this.smtpPort = const Value.absent(),
    this.status = const Value.absent(),
    this.errorType = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.attempts = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmailTestAuditTableCompanion.insert({
    required String id,
    required String configId,
    required String correlationId,
    required String recipientEmail,
    required String senderEmail,
    required String smtpServer,
    required int smtpPort,
    required String status,
    this.errorType = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.attempts = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       configId = Value(configId),
       correlationId = Value(correlationId),
       recipientEmail = Value(recipientEmail),
       senderEmail = Value(senderEmail),
       smtpServer = Value(smtpServer),
       smtpPort = Value(smtpPort),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<EmailTestAuditTableData> custom({
    Expression<String>? id,
    Expression<String>? configId,
    Expression<String>? correlationId,
    Expression<String>? recipientEmail,
    Expression<String>? senderEmail,
    Expression<String>? smtpServer,
    Expression<int>? smtpPort,
    Expression<String>? status,
    Expression<String>? errorType,
    Expression<String>? errorMessage,
    Expression<int>? attempts,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (configId != null) 'config_id': configId,
      if (correlationId != null) 'correlation_id': correlationId,
      if (recipientEmail != null) 'recipient_email': recipientEmail,
      if (senderEmail != null) 'sender_email': senderEmail,
      if (smtpServer != null) 'smtp_server': smtpServer,
      if (smtpPort != null) 'smtp_port': smtpPort,
      if (status != null) 'status': status,
      if (errorType != null) 'error_type': errorType,
      if (errorMessage != null) 'error_message': errorMessage,
      if (attempts != null) 'attempts': attempts,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmailTestAuditTableCompanion copyWith({
    Value<String>? id,
    Value<String>? configId,
    Value<String>? correlationId,
    Value<String>? recipientEmail,
    Value<String>? senderEmail,
    Value<String>? smtpServer,
    Value<int>? smtpPort,
    Value<String>? status,
    Value<String?>? errorType,
    Value<String?>? errorMessage,
    Value<int>? attempts,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return EmailTestAuditTableCompanion(
      id: id ?? this.id,
      configId: configId ?? this.configId,
      correlationId: correlationId ?? this.correlationId,
      recipientEmail: recipientEmail ?? this.recipientEmail,
      senderEmail: senderEmail ?? this.senderEmail,
      smtpServer: smtpServer ?? this.smtpServer,
      smtpPort: smtpPort ?? this.smtpPort,
      status: status ?? this.status,
      errorType: errorType ?? this.errorType,
      errorMessage: errorMessage ?? this.errorMessage,
      attempts: attempts ?? this.attempts,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (configId.present) {
      map['config_id'] = Variable<String>(configId.value);
    }
    if (correlationId.present) {
      map['correlation_id'] = Variable<String>(correlationId.value);
    }
    if (recipientEmail.present) {
      map['recipient_email'] = Variable<String>(recipientEmail.value);
    }
    if (senderEmail.present) {
      map['sender_email'] = Variable<String>(senderEmail.value);
    }
    if (smtpServer.present) {
      map['smtp_server'] = Variable<String>(smtpServer.value);
    }
    if (smtpPort.present) {
      map['smtp_port'] = Variable<int>(smtpPort.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (errorType.present) {
      map['error_type'] = Variable<String>(errorType.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmailTestAuditTableCompanion(')
          ..write('id: $id, ')
          ..write('configId: $configId, ')
          ..write('correlationId: $correlationId, ')
          ..write('recipientEmail: $recipientEmail, ')
          ..write('senderEmail: $senderEmail, ')
          ..write('smtpServer: $smtpServer, ')
          ..write('smtpPort: $smtpPort, ')
          ..write('status: $status, ')
          ..write('errorType: $errorType, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('attempts: $attempts, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LicensesTableTable extends LicensesTable
    with TableInfo<$LicensesTableTable, LicensesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LicensesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceKeyMeta = const VerificationMeta(
    'deviceKey',
  );
  @override
  late final GeneratedColumn<String> deviceKey = GeneratedColumn<String>(
    'device_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _licenseKeyMeta = const VerificationMeta(
    'licenseKey',
  );
  @override
  late final GeneratedColumn<String> licenseKey = GeneratedColumn<String>(
    'license_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notBeforeMeta = const VerificationMeta(
    'notBefore',
  );
  @override
  late final GeneratedColumn<DateTime> notBefore = GeneratedColumn<DateTime>(
    'not_before',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _allowedFeaturesMeta = const VerificationMeta(
    'allowedFeatures',
  );
  @override
  late final GeneratedColumn<String> allowedFeatures = GeneratedColumn<String>(
    'allowed_features',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deviceKey,
    licenseKey,
    expiresAt,
    notBefore,
    allowedFeatures,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'licenses_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<LicensesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('device_key')) {
      context.handle(
        _deviceKeyMeta,
        deviceKey.isAcceptableOrUnknown(data['device_key']!, _deviceKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceKeyMeta);
    }
    if (data.containsKey('license_key')) {
      context.handle(
        _licenseKeyMeta,
        licenseKey.isAcceptableOrUnknown(data['license_key']!, _licenseKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_licenseKeyMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    }
    if (data.containsKey('not_before')) {
      context.handle(
        _notBeforeMeta,
        notBefore.isAcceptableOrUnknown(data['not_before']!, _notBeforeMeta),
      );
    }
    if (data.containsKey('allowed_features')) {
      context.handle(
        _allowedFeaturesMeta,
        allowedFeatures.isAcceptableOrUnknown(
          data['allowed_features']!,
          _allowedFeaturesMeta,
        ),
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {deviceKey},
  ];
  @override
  LicensesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LicensesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deviceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_key'],
      )!,
      licenseKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_key'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      ),
      notBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}not_before'],
      ),
      allowedFeatures: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allowed_features'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LicensesTableTable createAlias(String alias) {
    return $LicensesTableTable(attachedDatabase, alias);
  }
}

class LicensesTableData extends DataClass
    implements Insertable<LicensesTableData> {
  final String id;
  final String deviceKey;
  final String licenseKey;
  final DateTime? expiresAt;

  /// Janela "not before" — licença ainda não passou a valer. Persistir
  /// (em vez de só validar no decode) evita o bypass de "renove agora,
  /// reabra o app antes do horário e use".
  final DateTime? notBefore;
  final String allowedFeatures;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LicensesTableData({
    required this.id,
    required this.deviceKey,
    required this.licenseKey,
    this.expiresAt,
    this.notBefore,
    required this.allowedFeatures,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['device_key'] = Variable<String>(deviceKey);
    map['license_key'] = Variable<String>(licenseKey);
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<DateTime>(expiresAt);
    }
    if (!nullToAbsent || notBefore != null) {
      map['not_before'] = Variable<DateTime>(notBefore);
    }
    map['allowed_features'] = Variable<String>(allowedFeatures);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LicensesTableCompanion toCompanion(bool nullToAbsent) {
    return LicensesTableCompanion(
      id: Value(id),
      deviceKey: Value(deviceKey),
      licenseKey: Value(licenseKey),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
      notBefore: notBefore == null && nullToAbsent
          ? const Value.absent()
          : Value(notBefore),
      allowedFeatures: Value(allowedFeatures),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LicensesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LicensesTableData(
      id: serializer.fromJson<String>(json['id']),
      deviceKey: serializer.fromJson<String>(json['deviceKey']),
      licenseKey: serializer.fromJson<String>(json['licenseKey']),
      expiresAt: serializer.fromJson<DateTime?>(json['expiresAt']),
      notBefore: serializer.fromJson<DateTime?>(json['notBefore']),
      allowedFeatures: serializer.fromJson<String>(json['allowedFeatures']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deviceKey': serializer.toJson<String>(deviceKey),
      'licenseKey': serializer.toJson<String>(licenseKey),
      'expiresAt': serializer.toJson<DateTime?>(expiresAt),
      'notBefore': serializer.toJson<DateTime?>(notBefore),
      'allowedFeatures': serializer.toJson<String>(allowedFeatures),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LicensesTableData copyWith({
    String? id,
    String? deviceKey,
    String? licenseKey,
    Value<DateTime?> expiresAt = const Value.absent(),
    Value<DateTime?> notBefore = const Value.absent(),
    String? allowedFeatures,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LicensesTableData(
    id: id ?? this.id,
    deviceKey: deviceKey ?? this.deviceKey,
    licenseKey: licenseKey ?? this.licenseKey,
    expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
    notBefore: notBefore.present ? notBefore.value : this.notBefore,
    allowedFeatures: allowedFeatures ?? this.allowedFeatures,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LicensesTableData copyWithCompanion(LicensesTableCompanion data) {
    return LicensesTableData(
      id: data.id.present ? data.id.value : this.id,
      deviceKey: data.deviceKey.present ? data.deviceKey.value : this.deviceKey,
      licenseKey: data.licenseKey.present
          ? data.licenseKey.value
          : this.licenseKey,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      notBefore: data.notBefore.present ? data.notBefore.value : this.notBefore,
      allowedFeatures: data.allowedFeatures.present
          ? data.allowedFeatures.value
          : this.allowedFeatures,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LicensesTableData(')
          ..write('id: $id, ')
          ..write('deviceKey: $deviceKey, ')
          ..write('licenseKey: $licenseKey, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('notBefore: $notBefore, ')
          ..write('allowedFeatures: $allowedFeatures, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deviceKey,
    licenseKey,
    expiresAt,
    notBefore,
    allowedFeatures,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LicensesTableData &&
          other.id == this.id &&
          other.deviceKey == this.deviceKey &&
          other.licenseKey == this.licenseKey &&
          other.expiresAt == this.expiresAt &&
          other.notBefore == this.notBefore &&
          other.allowedFeatures == this.allowedFeatures &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LicensesTableCompanion extends UpdateCompanion<LicensesTableData> {
  final Value<String> id;
  final Value<String> deviceKey;
  final Value<String> licenseKey;
  final Value<DateTime?> expiresAt;
  final Value<DateTime?> notBefore;
  final Value<String> allowedFeatures;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LicensesTableCompanion({
    this.id = const Value.absent(),
    this.deviceKey = const Value.absent(),
    this.licenseKey = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.notBefore = const Value.absent(),
    this.allowedFeatures = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LicensesTableCompanion.insert({
    required String id,
    required String deviceKey,
    required String licenseKey,
    this.expiresAt = const Value.absent(),
    this.notBefore = const Value.absent(),
    this.allowedFeatures = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deviceKey = Value(deviceKey),
       licenseKey = Value(licenseKey),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LicensesTableData> custom({
    Expression<String>? id,
    Expression<String>? deviceKey,
    Expression<String>? licenseKey,
    Expression<DateTime>? expiresAt,
    Expression<DateTime>? notBefore,
    Expression<String>? allowedFeatures,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceKey != null) 'device_key': deviceKey,
      if (licenseKey != null) 'license_key': licenseKey,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (notBefore != null) 'not_before': notBefore,
      if (allowedFeatures != null) 'allowed_features': allowedFeatures,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LicensesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? deviceKey,
    Value<String>? licenseKey,
    Value<DateTime?>? expiresAt,
    Value<DateTime?>? notBefore,
    Value<String>? allowedFeatures,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LicensesTableCompanion(
      id: id ?? this.id,
      deviceKey: deviceKey ?? this.deviceKey,
      licenseKey: licenseKey ?? this.licenseKey,
      expiresAt: expiresAt ?? this.expiresAt,
      notBefore: notBefore ?? this.notBefore,
      allowedFeatures: allowedFeatures ?? this.allowedFeatures,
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
    if (deviceKey.present) {
      map['device_key'] = Variable<String>(deviceKey.value);
    }
    if (licenseKey.present) {
      map['license_key'] = Variable<String>(licenseKey.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (notBefore.present) {
      map['not_before'] = Variable<DateTime>(notBefore.value);
    }
    if (allowedFeatures.present) {
      map['allowed_features'] = Variable<String>(allowedFeatures.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LicensesTableCompanion(')
          ..write('id: $id, ')
          ..write('deviceKey: $deviceKey, ')
          ..write('licenseKey: $licenseKey, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('notBefore: $notBefore, ')
          ..write('allowedFeatures: $allowedFeatures, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MachineSettingsTableTable extends MachineSettingsTable
    with TableInfo<$MachineSettingsTableTable, MachineSettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MachineSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startWithWindowsMeta = const VerificationMeta(
    'startWithWindows',
  );
  @override
  late final GeneratedColumn<bool> startWithWindows = GeneratedColumn<bool>(
    'start_with_windows',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("start_with_windows" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _startMinimizedMeta = const VerificationMeta(
    'startMinimized',
  );
  @override
  late final GeneratedColumn<bool> startMinimized = GeneratedColumn<bool>(
    'start_minimized',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("start_minimized" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _customTempDownloadsPathMeta =
      const VerificationMeta('customTempDownloadsPath');
  @override
  late final GeneratedColumn<String> customTempDownloadsPath =
      GeneratedColumn<String>(
        'custom_temp_downloads_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _receivedBackupsDefaultPathMeta =
      const VerificationMeta('receivedBackupsDefaultPath');
  @override
  late final GeneratedColumn<String> receivedBackupsDefaultPath =
      GeneratedColumn<String>(
        'received_backups_default_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _scheduleTransferDestinationsJsonMeta =
      const VerificationMeta('scheduleTransferDestinationsJson');
  @override
  late final GeneratedColumn<String> scheduleTransferDestinationsJson =
      GeneratedColumn<String>(
        'schedule_transfer_destinations_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startWithWindows,
    startMinimized,
    customTempDownloadsPath,
    receivedBackupsDefaultPath,
    scheduleTransferDestinationsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'machine_settings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MachineSettingsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_with_windows')) {
      context.handle(
        _startWithWindowsMeta,
        startWithWindows.isAcceptableOrUnknown(
          data['start_with_windows']!,
          _startWithWindowsMeta,
        ),
      );
    }
    if (data.containsKey('start_minimized')) {
      context.handle(
        _startMinimizedMeta,
        startMinimized.isAcceptableOrUnknown(
          data['start_minimized']!,
          _startMinimizedMeta,
        ),
      );
    }
    if (data.containsKey('custom_temp_downloads_path')) {
      context.handle(
        _customTempDownloadsPathMeta,
        customTempDownloadsPath.isAcceptableOrUnknown(
          data['custom_temp_downloads_path']!,
          _customTempDownloadsPathMeta,
        ),
      );
    }
    if (data.containsKey('received_backups_default_path')) {
      context.handle(
        _receivedBackupsDefaultPathMeta,
        receivedBackupsDefaultPath.isAcceptableOrUnknown(
          data['received_backups_default_path']!,
          _receivedBackupsDefaultPathMeta,
        ),
      );
    }
    if (data.containsKey('schedule_transfer_destinations_json')) {
      context.handle(
        _scheduleTransferDestinationsJsonMeta,
        scheduleTransferDestinationsJson.isAcceptableOrUnknown(
          data['schedule_transfer_destinations_json']!,
          _scheduleTransferDestinationsJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MachineSettingsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MachineSettingsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startWithWindows: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}start_with_windows'],
      )!,
      startMinimized: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}start_minimized'],
      )!,
      customTempDownloadsPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_temp_downloads_path'],
      ),
      receivedBackupsDefaultPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}received_backups_default_path'],
      ),
      scheduleTransferDestinationsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_transfer_destinations_json'],
      ),
    );
  }

  @override
  $MachineSettingsTableTable createAlias(String alias) {
    return $MachineSettingsTableTable(attachedDatabase, alias);
  }
}

class MachineSettingsTableData extends DataClass
    implements Insertable<MachineSettingsTableData> {
  final int id;
  final bool startWithWindows;
  final bool startMinimized;
  final String? customTempDownloadsPath;
  final String? receivedBackupsDefaultPath;
  final String? scheduleTransferDestinationsJson;
  const MachineSettingsTableData({
    required this.id,
    required this.startWithWindows,
    required this.startMinimized,
    this.customTempDownloadsPath,
    this.receivedBackupsDefaultPath,
    this.scheduleTransferDestinationsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_with_windows'] = Variable<bool>(startWithWindows);
    map['start_minimized'] = Variable<bool>(startMinimized);
    if (!nullToAbsent || customTempDownloadsPath != null) {
      map['custom_temp_downloads_path'] = Variable<String>(
        customTempDownloadsPath,
      );
    }
    if (!nullToAbsent || receivedBackupsDefaultPath != null) {
      map['received_backups_default_path'] = Variable<String>(
        receivedBackupsDefaultPath,
      );
    }
    if (!nullToAbsent || scheduleTransferDestinationsJson != null) {
      map['schedule_transfer_destinations_json'] = Variable<String>(
        scheduleTransferDestinationsJson,
      );
    }
    return map;
  }

  MachineSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return MachineSettingsTableCompanion(
      id: Value(id),
      startWithWindows: Value(startWithWindows),
      startMinimized: Value(startMinimized),
      customTempDownloadsPath: customTempDownloadsPath == null && nullToAbsent
          ? const Value.absent()
          : Value(customTempDownloadsPath),
      receivedBackupsDefaultPath:
          receivedBackupsDefaultPath == null && nullToAbsent
          ? const Value.absent()
          : Value(receivedBackupsDefaultPath),
      scheduleTransferDestinationsJson:
          scheduleTransferDestinationsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleTransferDestinationsJson),
    );
  }

  factory MachineSettingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MachineSettingsTableData(
      id: serializer.fromJson<int>(json['id']),
      startWithWindows: serializer.fromJson<bool>(json['startWithWindows']),
      startMinimized: serializer.fromJson<bool>(json['startMinimized']),
      customTempDownloadsPath: serializer.fromJson<String?>(
        json['customTempDownloadsPath'],
      ),
      receivedBackupsDefaultPath: serializer.fromJson<String?>(
        json['receivedBackupsDefaultPath'],
      ),
      scheduleTransferDestinationsJson: serializer.fromJson<String?>(
        json['scheduleTransferDestinationsJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startWithWindows': serializer.toJson<bool>(startWithWindows),
      'startMinimized': serializer.toJson<bool>(startMinimized),
      'customTempDownloadsPath': serializer.toJson<String?>(
        customTempDownloadsPath,
      ),
      'receivedBackupsDefaultPath': serializer.toJson<String?>(
        receivedBackupsDefaultPath,
      ),
      'scheduleTransferDestinationsJson': serializer.toJson<String?>(
        scheduleTransferDestinationsJson,
      ),
    };
  }

  MachineSettingsTableData copyWith({
    int? id,
    bool? startWithWindows,
    bool? startMinimized,
    Value<String?> customTempDownloadsPath = const Value.absent(),
    Value<String?> receivedBackupsDefaultPath = const Value.absent(),
    Value<String?> scheduleTransferDestinationsJson = const Value.absent(),
  }) => MachineSettingsTableData(
    id: id ?? this.id,
    startWithWindows: startWithWindows ?? this.startWithWindows,
    startMinimized: startMinimized ?? this.startMinimized,
    customTempDownloadsPath: customTempDownloadsPath.present
        ? customTempDownloadsPath.value
        : this.customTempDownloadsPath,
    receivedBackupsDefaultPath: receivedBackupsDefaultPath.present
        ? receivedBackupsDefaultPath.value
        : this.receivedBackupsDefaultPath,
    scheduleTransferDestinationsJson: scheduleTransferDestinationsJson.present
        ? scheduleTransferDestinationsJson.value
        : this.scheduleTransferDestinationsJson,
  );
  MachineSettingsTableData copyWithCompanion(
    MachineSettingsTableCompanion data,
  ) {
    return MachineSettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      startWithWindows: data.startWithWindows.present
          ? data.startWithWindows.value
          : this.startWithWindows,
      startMinimized: data.startMinimized.present
          ? data.startMinimized.value
          : this.startMinimized,
      customTempDownloadsPath: data.customTempDownloadsPath.present
          ? data.customTempDownloadsPath.value
          : this.customTempDownloadsPath,
      receivedBackupsDefaultPath: data.receivedBackupsDefaultPath.present
          ? data.receivedBackupsDefaultPath.value
          : this.receivedBackupsDefaultPath,
      scheduleTransferDestinationsJson:
          data.scheduleTransferDestinationsJson.present
          ? data.scheduleTransferDestinationsJson.value
          : this.scheduleTransferDestinationsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MachineSettingsTableData(')
          ..write('id: $id, ')
          ..write('startWithWindows: $startWithWindows, ')
          ..write('startMinimized: $startMinimized, ')
          ..write('customTempDownloadsPath: $customTempDownloadsPath, ')
          ..write('receivedBackupsDefaultPath: $receivedBackupsDefaultPath, ')
          ..write(
            'scheduleTransferDestinationsJson: $scheduleTransferDestinationsJson',
          )
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startWithWindows,
    startMinimized,
    customTempDownloadsPath,
    receivedBackupsDefaultPath,
    scheduleTransferDestinationsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MachineSettingsTableData &&
          other.id == this.id &&
          other.startWithWindows == this.startWithWindows &&
          other.startMinimized == this.startMinimized &&
          other.customTempDownloadsPath == this.customTempDownloadsPath &&
          other.receivedBackupsDefaultPath == this.receivedBackupsDefaultPath &&
          other.scheduleTransferDestinationsJson ==
              this.scheduleTransferDestinationsJson);
}

class MachineSettingsTableCompanion
    extends UpdateCompanion<MachineSettingsTableData> {
  final Value<int> id;
  final Value<bool> startWithWindows;
  final Value<bool> startMinimized;
  final Value<String?> customTempDownloadsPath;
  final Value<String?> receivedBackupsDefaultPath;
  final Value<String?> scheduleTransferDestinationsJson;
  const MachineSettingsTableCompanion({
    this.id = const Value.absent(),
    this.startWithWindows = const Value.absent(),
    this.startMinimized = const Value.absent(),
    this.customTempDownloadsPath = const Value.absent(),
    this.receivedBackupsDefaultPath = const Value.absent(),
    this.scheduleTransferDestinationsJson = const Value.absent(),
  });
  MachineSettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.startWithWindows = const Value.absent(),
    this.startMinimized = const Value.absent(),
    this.customTempDownloadsPath = const Value.absent(),
    this.receivedBackupsDefaultPath = const Value.absent(),
    this.scheduleTransferDestinationsJson = const Value.absent(),
  });
  static Insertable<MachineSettingsTableData> custom({
    Expression<int>? id,
    Expression<bool>? startWithWindows,
    Expression<bool>? startMinimized,
    Expression<String>? customTempDownloadsPath,
    Expression<String>? receivedBackupsDefaultPath,
    Expression<String>? scheduleTransferDestinationsJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startWithWindows != null) 'start_with_windows': startWithWindows,
      if (startMinimized != null) 'start_minimized': startMinimized,
      if (customTempDownloadsPath != null)
        'custom_temp_downloads_path': customTempDownloadsPath,
      if (receivedBackupsDefaultPath != null)
        'received_backups_default_path': receivedBackupsDefaultPath,
      if (scheduleTransferDestinationsJson != null)
        'schedule_transfer_destinations_json': scheduleTransferDestinationsJson,
    });
  }

  MachineSettingsTableCompanion copyWith({
    Value<int>? id,
    Value<bool>? startWithWindows,
    Value<bool>? startMinimized,
    Value<String?>? customTempDownloadsPath,
    Value<String?>? receivedBackupsDefaultPath,
    Value<String?>? scheduleTransferDestinationsJson,
  }) {
    return MachineSettingsTableCompanion(
      id: id ?? this.id,
      startWithWindows: startWithWindows ?? this.startWithWindows,
      startMinimized: startMinimized ?? this.startMinimized,
      customTempDownloadsPath:
          customTempDownloadsPath ?? this.customTempDownloadsPath,
      receivedBackupsDefaultPath:
          receivedBackupsDefaultPath ?? this.receivedBackupsDefaultPath,
      scheduleTransferDestinationsJson:
          scheduleTransferDestinationsJson ??
          this.scheduleTransferDestinationsJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startWithWindows.present) {
      map['start_with_windows'] = Variable<bool>(startWithWindows.value);
    }
    if (startMinimized.present) {
      map['start_minimized'] = Variable<bool>(startMinimized.value);
    }
    if (customTempDownloadsPath.present) {
      map['custom_temp_downloads_path'] = Variable<String>(
        customTempDownloadsPath.value,
      );
    }
    if (receivedBackupsDefaultPath.present) {
      map['received_backups_default_path'] = Variable<String>(
        receivedBackupsDefaultPath.value,
      );
    }
    if (scheduleTransferDestinationsJson.present) {
      map['schedule_transfer_destinations_json'] = Variable<String>(
        scheduleTransferDestinationsJson.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MachineSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('startWithWindows: $startWithWindows, ')
          ..write('startMinimized: $startMinimized, ')
          ..write('customTempDownloadsPath: $customTempDownloadsPath, ')
          ..write('receivedBackupsDefaultPath: $receivedBackupsDefaultPath, ')
          ..write(
            'scheduleTransferDestinationsJson: $scheduleTransferDestinationsJson',
          )
          ..write(')'))
        .toString();
  }
}

class $ExecutionQueueItemsTableTable extends ExecutionQueueItemsTable
    with
        TableInfo<
          $ExecutionQueueItemsTableTable,
          ExecutionQueueItemsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExecutionQueueItemsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _runIdMeta = const VerificationMeta('runId');
  @override
  late final GeneratedColumn<String> runId = GeneratedColumn<String>(
    'run_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<String> scheduleId = GeneratedColumn<String>(
    'schedule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  @override
  late final GeneratedColumn<int> requestId = GeneratedColumn<int>(
    'request_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestedByMeta = const VerificationMeta(
    'requestedBy',
  );
  @override
  late final GeneratedColumn<String> requestedBy = GeneratedColumn<String>(
    'requested_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queuedAtMicrosMeta = const VerificationMeta(
    'queuedAtMicros',
  );
  @override
  late final GeneratedColumn<int> queuedAtMicros = GeneratedColumn<int>(
    'queued_at_micros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMicrosMeta = const VerificationMeta(
    'expiresAtMicros',
  );
  @override
  late final GeneratedColumn<int> expiresAtMicros = GeneratedColumn<int>(
    'expires_at_micros',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    runId,
    scheduleId,
    clientId,
    requestId,
    requestedBy,
    queuedAtMicros,
    expiresAtMicros,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'execution_queue_items_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExecutionQueueItemsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('run_id')) {
      context.handle(
        _runIdMeta,
        runId.isAcceptableOrUnknown(data['run_id']!, _runIdMeta),
      );
    } else if (isInserting) {
      context.missing(_runIdMeta);
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scheduleIdMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('requested_by')) {
      context.handle(
        _requestedByMeta,
        requestedBy.isAcceptableOrUnknown(
          data['requested_by']!,
          _requestedByMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requestedByMeta);
    }
    if (data.containsKey('queued_at_micros')) {
      context.handle(
        _queuedAtMicrosMeta,
        queuedAtMicros.isAcceptableOrUnknown(
          data['queued_at_micros']!,
          _queuedAtMicrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_queuedAtMicrosMeta);
    }
    if (data.containsKey('expires_at_micros')) {
      context.handle(
        _expiresAtMicrosMeta,
        expiresAtMicros.isAcceptableOrUnknown(
          data['expires_at_micros']!,
          _expiresAtMicrosMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExecutionQueueItemsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExecutionQueueItemsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      runId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}run_id'],
      )!,
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_id'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      )!,
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}request_id'],
      )!,
      requestedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}requested_by'],
      )!,
      queuedAtMicros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}queued_at_micros'],
      )!,
      expiresAtMicros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expires_at_micros'],
      ),
    );
  }

  @override
  $ExecutionQueueItemsTableTable createAlias(String alias) {
    return $ExecutionQueueItemsTableTable(attachedDatabase, alias);
  }
}

class ExecutionQueueItemsTableData extends DataClass
    implements Insertable<ExecutionQueueItemsTableData> {
  final int id;
  final String runId;
  final String scheduleId;
  final String clientId;
  final int requestId;
  final String requestedBy;
  final int queuedAtMicros;

  /// PR-6: TTL (microseconds since epoch). Itens nao drenados ate este
  /// instante sao removidos pelo `pruneExpired` da `ExecutionQueueService`
  /// e publicados como `backupDequeued(reason='ttlExpired')`. Nullable
  /// para preservar compat com itens persistidos pre-v34 (sem TTL).
  final int? expiresAtMicros;
  const ExecutionQueueItemsTableData({
    required this.id,
    required this.runId,
    required this.scheduleId,
    required this.clientId,
    required this.requestId,
    required this.requestedBy,
    required this.queuedAtMicros,
    this.expiresAtMicros,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['run_id'] = Variable<String>(runId);
    map['schedule_id'] = Variable<String>(scheduleId);
    map['client_id'] = Variable<String>(clientId);
    map['request_id'] = Variable<int>(requestId);
    map['requested_by'] = Variable<String>(requestedBy);
    map['queued_at_micros'] = Variable<int>(queuedAtMicros);
    if (!nullToAbsent || expiresAtMicros != null) {
      map['expires_at_micros'] = Variable<int>(expiresAtMicros);
    }
    return map;
  }

  ExecutionQueueItemsTableCompanion toCompanion(bool nullToAbsent) {
    return ExecutionQueueItemsTableCompanion(
      id: Value(id),
      runId: Value(runId),
      scheduleId: Value(scheduleId),
      clientId: Value(clientId),
      requestId: Value(requestId),
      requestedBy: Value(requestedBy),
      queuedAtMicros: Value(queuedAtMicros),
      expiresAtMicros: expiresAtMicros == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAtMicros),
    );
  }

  factory ExecutionQueueItemsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExecutionQueueItemsTableData(
      id: serializer.fromJson<int>(json['id']),
      runId: serializer.fromJson<String>(json['runId']),
      scheduleId: serializer.fromJson<String>(json['scheduleId']),
      clientId: serializer.fromJson<String>(json['clientId']),
      requestId: serializer.fromJson<int>(json['requestId']),
      requestedBy: serializer.fromJson<String>(json['requestedBy']),
      queuedAtMicros: serializer.fromJson<int>(json['queuedAtMicros']),
      expiresAtMicros: serializer.fromJson<int?>(json['expiresAtMicros']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'runId': serializer.toJson<String>(runId),
      'scheduleId': serializer.toJson<String>(scheduleId),
      'clientId': serializer.toJson<String>(clientId),
      'requestId': serializer.toJson<int>(requestId),
      'requestedBy': serializer.toJson<String>(requestedBy),
      'queuedAtMicros': serializer.toJson<int>(queuedAtMicros),
      'expiresAtMicros': serializer.toJson<int?>(expiresAtMicros),
    };
  }

  ExecutionQueueItemsTableData copyWith({
    int? id,
    String? runId,
    String? scheduleId,
    String? clientId,
    int? requestId,
    String? requestedBy,
    int? queuedAtMicros,
    Value<int?> expiresAtMicros = const Value.absent(),
  }) => ExecutionQueueItemsTableData(
    id: id ?? this.id,
    runId: runId ?? this.runId,
    scheduleId: scheduleId ?? this.scheduleId,
    clientId: clientId ?? this.clientId,
    requestId: requestId ?? this.requestId,
    requestedBy: requestedBy ?? this.requestedBy,
    queuedAtMicros: queuedAtMicros ?? this.queuedAtMicros,
    expiresAtMicros: expiresAtMicros.present
        ? expiresAtMicros.value
        : this.expiresAtMicros,
  );
  ExecutionQueueItemsTableData copyWithCompanion(
    ExecutionQueueItemsTableCompanion data,
  ) {
    return ExecutionQueueItemsTableData(
      id: data.id.present ? data.id.value : this.id,
      runId: data.runId.present ? data.runId.value : this.runId,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      requestedBy: data.requestedBy.present
          ? data.requestedBy.value
          : this.requestedBy,
      queuedAtMicros: data.queuedAtMicros.present
          ? data.queuedAtMicros.value
          : this.queuedAtMicros,
      expiresAtMicros: data.expiresAtMicros.present
          ? data.expiresAtMicros.value
          : this.expiresAtMicros,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExecutionQueueItemsTableData(')
          ..write('id: $id, ')
          ..write('runId: $runId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('clientId: $clientId, ')
          ..write('requestId: $requestId, ')
          ..write('requestedBy: $requestedBy, ')
          ..write('queuedAtMicros: $queuedAtMicros, ')
          ..write('expiresAtMicros: $expiresAtMicros')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    runId,
    scheduleId,
    clientId,
    requestId,
    requestedBy,
    queuedAtMicros,
    expiresAtMicros,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExecutionQueueItemsTableData &&
          other.id == this.id &&
          other.runId == this.runId &&
          other.scheduleId == this.scheduleId &&
          other.clientId == this.clientId &&
          other.requestId == this.requestId &&
          other.requestedBy == this.requestedBy &&
          other.queuedAtMicros == this.queuedAtMicros &&
          other.expiresAtMicros == this.expiresAtMicros);
}

class ExecutionQueueItemsTableCompanion
    extends UpdateCompanion<ExecutionQueueItemsTableData> {
  final Value<int> id;
  final Value<String> runId;
  final Value<String> scheduleId;
  final Value<String> clientId;
  final Value<int> requestId;
  final Value<String> requestedBy;
  final Value<int> queuedAtMicros;
  final Value<int?> expiresAtMicros;
  const ExecutionQueueItemsTableCompanion({
    this.id = const Value.absent(),
    this.runId = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.clientId = const Value.absent(),
    this.requestId = const Value.absent(),
    this.requestedBy = const Value.absent(),
    this.queuedAtMicros = const Value.absent(),
    this.expiresAtMicros = const Value.absent(),
  });
  ExecutionQueueItemsTableCompanion.insert({
    this.id = const Value.absent(),
    required String runId,
    required String scheduleId,
    required String clientId,
    required int requestId,
    required String requestedBy,
    required int queuedAtMicros,
    this.expiresAtMicros = const Value.absent(),
  }) : runId = Value(runId),
       scheduleId = Value(scheduleId),
       clientId = Value(clientId),
       requestId = Value(requestId),
       requestedBy = Value(requestedBy),
       queuedAtMicros = Value(queuedAtMicros);
  static Insertable<ExecutionQueueItemsTableData> custom({
    Expression<int>? id,
    Expression<String>? runId,
    Expression<String>? scheduleId,
    Expression<String>? clientId,
    Expression<int>? requestId,
    Expression<String>? requestedBy,
    Expression<int>? queuedAtMicros,
    Expression<int>? expiresAtMicros,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (runId != null) 'run_id': runId,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (clientId != null) 'client_id': clientId,
      if (requestId != null) 'request_id': requestId,
      if (requestedBy != null) 'requested_by': requestedBy,
      if (queuedAtMicros != null) 'queued_at_micros': queuedAtMicros,
      if (expiresAtMicros != null) 'expires_at_micros': expiresAtMicros,
    });
  }

  ExecutionQueueItemsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? runId,
    Value<String>? scheduleId,
    Value<String>? clientId,
    Value<int>? requestId,
    Value<String>? requestedBy,
    Value<int>? queuedAtMicros,
    Value<int?>? expiresAtMicros,
  }) {
    return ExecutionQueueItemsTableCompanion(
      id: id ?? this.id,
      runId: runId ?? this.runId,
      scheduleId: scheduleId ?? this.scheduleId,
      clientId: clientId ?? this.clientId,
      requestId: requestId ?? this.requestId,
      requestedBy: requestedBy ?? this.requestedBy,
      queuedAtMicros: queuedAtMicros ?? this.queuedAtMicros,
      expiresAtMicros: expiresAtMicros ?? this.expiresAtMicros,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (runId.present) {
      map['run_id'] = Variable<String>(runId.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<String>(scheduleId.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<int>(requestId.value);
    }
    if (requestedBy.present) {
      map['requested_by'] = Variable<String>(requestedBy.value);
    }
    if (queuedAtMicros.present) {
      map['queued_at_micros'] = Variable<int>(queuedAtMicros.value);
    }
    if (expiresAtMicros.present) {
      map['expires_at_micros'] = Variable<int>(expiresAtMicros.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExecutionQueueItemsTableCompanion(')
          ..write('id: $id, ')
          ..write('runId: $runId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('clientId: $clientId, ')
          ..write('requestId: $requestId, ')
          ..write('requestedBy: $requestedBy, ')
          ..write('queuedAtMicros: $queuedAtMicros, ')
          ..write('expiresAtMicros: $expiresAtMicros')
          ..write(')'))
        .toString();
  }
}

class $IdempotencyEntriesTableTable extends IdempotencyEntriesTable
    with TableInfo<$IdempotencyEntriesTableTable, IdempotencyEntriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IdempotencyEntriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseJsonMeta = const VerificationMeta(
    'responseJson',
  );
  @override
  late final GeneratedColumn<String> responseJson = GeneratedColumn<String>(
    'response_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMicrosMeta = const VerificationMeta(
    'createdAtMicros',
  );
  @override
  late final GeneratedColumn<int> createdAtMicros = GeneratedColumn<int>(
    'created_at_micros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMicrosMeta = const VerificationMeta(
    'expiresAtMicros',
  );
  @override
  late final GeneratedColumn<int> expiresAtMicros = GeneratedColumn<int>(
    'expires_at_micros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    idempotencyKey,
    responseJson,
    createdAtMicros,
    expiresAtMicros,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'idempotency_entries_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<IdempotencyEntriesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('response_json')) {
      context.handle(
        _responseJsonMeta,
        responseJson.isAcceptableOrUnknown(
          data['response_json']!,
          _responseJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_responseJsonMeta);
    }
    if (data.containsKey('created_at_micros')) {
      context.handle(
        _createdAtMicrosMeta,
        createdAtMicros.isAcceptableOrUnknown(
          data['created_at_micros']!,
          _createdAtMicrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMicrosMeta);
    }
    if (data.containsKey('expires_at_micros')) {
      context.handle(
        _expiresAtMicrosMeta,
        expiresAtMicros.isAcceptableOrUnknown(
          data['expires_at_micros']!,
          _expiresAtMicrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMicrosMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idempotencyKey};
  @override
  IdempotencyEntriesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IdempotencyEntriesTableData(
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      )!,
      responseJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_json'],
      )!,
      createdAtMicros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_micros'],
      )!,
      expiresAtMicros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expires_at_micros'],
      )!,
    );
  }

  @override
  $IdempotencyEntriesTableTable createAlias(String alias) {
    return $IdempotencyEntriesTableTable(attachedDatabase, alias);
  }
}

class IdempotencyEntriesTableData extends DataClass
    implements Insertable<IdempotencyEntriesTableData> {
  final String idempotencyKey;
  final String responseJson;
  final int createdAtMicros;
  final int expiresAtMicros;
  const IdempotencyEntriesTableData({
    required this.idempotencyKey,
    required this.responseJson,
    required this.createdAtMicros,
    required this.expiresAtMicros,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['response_json'] = Variable<String>(responseJson);
    map['created_at_micros'] = Variable<int>(createdAtMicros);
    map['expires_at_micros'] = Variable<int>(expiresAtMicros);
    return map;
  }

  IdempotencyEntriesTableCompanion toCompanion(bool nullToAbsent) {
    return IdempotencyEntriesTableCompanion(
      idempotencyKey: Value(idempotencyKey),
      responseJson: Value(responseJson),
      createdAtMicros: Value(createdAtMicros),
      expiresAtMicros: Value(expiresAtMicros),
    );
  }

  factory IdempotencyEntriesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IdempotencyEntriesTableData(
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      responseJson: serializer.fromJson<String>(json['responseJson']),
      createdAtMicros: serializer.fromJson<int>(json['createdAtMicros']),
      expiresAtMicros: serializer.fromJson<int>(json['expiresAtMicros']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'responseJson': serializer.toJson<String>(responseJson),
      'createdAtMicros': serializer.toJson<int>(createdAtMicros),
      'expiresAtMicros': serializer.toJson<int>(expiresAtMicros),
    };
  }

  IdempotencyEntriesTableData copyWith({
    String? idempotencyKey,
    String? responseJson,
    int? createdAtMicros,
    int? expiresAtMicros,
  }) => IdempotencyEntriesTableData(
    idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    responseJson: responseJson ?? this.responseJson,
    createdAtMicros: createdAtMicros ?? this.createdAtMicros,
    expiresAtMicros: expiresAtMicros ?? this.expiresAtMicros,
  );
  IdempotencyEntriesTableData copyWithCompanion(
    IdempotencyEntriesTableCompanion data,
  ) {
    return IdempotencyEntriesTableData(
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      responseJson: data.responseJson.present
          ? data.responseJson.value
          : this.responseJson,
      createdAtMicros: data.createdAtMicros.present
          ? data.createdAtMicros.value
          : this.createdAtMicros,
      expiresAtMicros: data.expiresAtMicros.present
          ? data.expiresAtMicros.value
          : this.expiresAtMicros,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IdempotencyEntriesTableData(')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('responseJson: $responseJson, ')
          ..write('createdAtMicros: $createdAtMicros, ')
          ..write('expiresAtMicros: $expiresAtMicros')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idempotencyKey,
    responseJson,
    createdAtMicros,
    expiresAtMicros,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdempotencyEntriesTableData &&
          other.idempotencyKey == this.idempotencyKey &&
          other.responseJson == this.responseJson &&
          other.createdAtMicros == this.createdAtMicros &&
          other.expiresAtMicros == this.expiresAtMicros);
}

class IdempotencyEntriesTableCompanion
    extends UpdateCompanion<IdempotencyEntriesTableData> {
  final Value<String> idempotencyKey;
  final Value<String> responseJson;
  final Value<int> createdAtMicros;
  final Value<int> expiresAtMicros;
  final Value<int> rowid;
  const IdempotencyEntriesTableCompanion({
    this.idempotencyKey = const Value.absent(),
    this.responseJson = const Value.absent(),
    this.createdAtMicros = const Value.absent(),
    this.expiresAtMicros = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IdempotencyEntriesTableCompanion.insert({
    required String idempotencyKey,
    required String responseJson,
    required int createdAtMicros,
    required int expiresAtMicros,
    this.rowid = const Value.absent(),
  }) : idempotencyKey = Value(idempotencyKey),
       responseJson = Value(responseJson),
       createdAtMicros = Value(createdAtMicros),
       expiresAtMicros = Value(expiresAtMicros);
  static Insertable<IdempotencyEntriesTableData> custom({
    Expression<String>? idempotencyKey,
    Expression<String>? responseJson,
    Expression<int>? createdAtMicros,
    Expression<int>? expiresAtMicros,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (responseJson != null) 'response_json': responseJson,
      if (createdAtMicros != null) 'created_at_micros': createdAtMicros,
      if (expiresAtMicros != null) 'expires_at_micros': expiresAtMicros,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IdempotencyEntriesTableCompanion copyWith({
    Value<String>? idempotencyKey,
    Value<String>? responseJson,
    Value<int>? createdAtMicros,
    Value<int>? expiresAtMicros,
    Value<int>? rowid,
  }) {
    return IdempotencyEntriesTableCompanion(
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      responseJson: responseJson ?? this.responseJson,
      createdAtMicros: createdAtMicros ?? this.createdAtMicros,
      expiresAtMicros: expiresAtMicros ?? this.expiresAtMicros,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (responseJson.present) {
      map['response_json'] = Variable<String>(responseJson.value);
    }
    if (createdAtMicros.present) {
      map['created_at_micros'] = Variable<int>(createdAtMicros.value);
    }
    if (expiresAtMicros.present) {
      map['expires_at_micros'] = Variable<int>(expiresAtMicros.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IdempotencyEntriesTableCompanion(')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('responseJson: $responseJson, ')
          ..write('createdAtMicros: $createdAtMicros, ')
          ..write('expiresAtMicros: $expiresAtMicros, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MutableCommandAuditTableTable extends MutableCommandAuditTable
    with
        TableInfo<
          $MutableCommandAuditTableTable,
          MutableCommandAuditTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MutableCommandAuditTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commandTypeMeta = const VerificationMeta(
    'commandType',
  );
  @override
  late final GeneratedColumn<String> commandType = GeneratedColumn<String>(
    'command_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  @override
  late final GeneratedColumn<int> requestId = GeneratedColumn<int>(
    'request_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _runIdMeta = const VerificationMeta('runId');
  @override
  late final GeneratedColumn<String> runId = GeneratedColumn<String>(
    'run_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resultMeta = const VerificationMeta('result');
  @override
  late final GeneratedColumn<String> result = GeneratedColumn<String>(
    'result',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timestampUtcMicrosMeta =
      const VerificationMeta('timestampUtcMicros');
  @override
  late final GeneratedColumn<int> timestampUtcMicros = GeneratedColumn<int>(
    'timestamp_utc_micros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientId,
    commandType,
    requestId,
    runId,
    idempotencyKey,
    result,
    durationMs,
    timestampUtcMicros,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mutable_command_audit_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MutableCommandAuditTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('command_type')) {
      context.handle(
        _commandTypeMeta,
        commandType.isAcceptableOrUnknown(
          data['command_type']!,
          _commandTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_commandTypeMeta);
    }
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    }
    if (data.containsKey('run_id')) {
      context.handle(
        _runIdMeta,
        runId.isAcceptableOrUnknown(data['run_id']!, _runIdMeta),
      );
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    }
    if (data.containsKey('result')) {
      context.handle(
        _resultMeta,
        result.isAcceptableOrUnknown(data['result']!, _resultMeta),
      );
    } else if (isInserting) {
      context.missing(_resultMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('timestamp_utc_micros')) {
      context.handle(
        _timestampUtcMicrosMeta,
        timestampUtcMicros.isAcceptableOrUnknown(
          data['timestamp_utc_micros']!,
          _timestampUtcMicrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampUtcMicrosMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MutableCommandAuditTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MutableCommandAuditTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      )!,
      commandType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}command_type'],
      )!,
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}request_id'],
      ),
      runId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}run_id'],
      ),
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      ),
      result: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      timestampUtcMicros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_utc_micros'],
      )!,
    );
  }

  @override
  $MutableCommandAuditTableTable createAlias(String alias) {
    return $MutableCommandAuditTableTable(attachedDatabase, alias);
  }
}

class MutableCommandAuditTableData extends DataClass
    implements Insertable<MutableCommandAuditTableData> {
  final String id;
  final String clientId;
  final String commandType;
  final int? requestId;
  final String? runId;
  final String? idempotencyKey;
  final String result;
  final int? durationMs;
  final int timestampUtcMicros;
  const MutableCommandAuditTableData({
    required this.id,
    required this.clientId,
    required this.commandType,
    this.requestId,
    this.runId,
    this.idempotencyKey,
    required this.result,
    this.durationMs,
    required this.timestampUtcMicros,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['client_id'] = Variable<String>(clientId);
    map['command_type'] = Variable<String>(commandType);
    if (!nullToAbsent || requestId != null) {
      map['request_id'] = Variable<int>(requestId);
    }
    if (!nullToAbsent || runId != null) {
      map['run_id'] = Variable<String>(runId);
    }
    if (!nullToAbsent || idempotencyKey != null) {
      map['idempotency_key'] = Variable<String>(idempotencyKey);
    }
    map['result'] = Variable<String>(result);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    map['timestamp_utc_micros'] = Variable<int>(timestampUtcMicros);
    return map;
  }

  MutableCommandAuditTableCompanion toCompanion(bool nullToAbsent) {
    return MutableCommandAuditTableCompanion(
      id: Value(id),
      clientId: Value(clientId),
      commandType: Value(commandType),
      requestId: requestId == null && nullToAbsent
          ? const Value.absent()
          : Value(requestId),
      runId: runId == null && nullToAbsent
          ? const Value.absent()
          : Value(runId),
      idempotencyKey: idempotencyKey == null && nullToAbsent
          ? const Value.absent()
          : Value(idempotencyKey),
      result: Value(result),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      timestampUtcMicros: Value(timestampUtcMicros),
    );
  }

  factory MutableCommandAuditTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MutableCommandAuditTableData(
      id: serializer.fromJson<String>(json['id']),
      clientId: serializer.fromJson<String>(json['clientId']),
      commandType: serializer.fromJson<String>(json['commandType']),
      requestId: serializer.fromJson<int?>(json['requestId']),
      runId: serializer.fromJson<String?>(json['runId']),
      idempotencyKey: serializer.fromJson<String?>(json['idempotencyKey']),
      result: serializer.fromJson<String>(json['result']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      timestampUtcMicros: serializer.fromJson<int>(json['timestampUtcMicros']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'clientId': serializer.toJson<String>(clientId),
      'commandType': serializer.toJson<String>(commandType),
      'requestId': serializer.toJson<int?>(requestId),
      'runId': serializer.toJson<String?>(runId),
      'idempotencyKey': serializer.toJson<String?>(idempotencyKey),
      'result': serializer.toJson<String>(result),
      'durationMs': serializer.toJson<int?>(durationMs),
      'timestampUtcMicros': serializer.toJson<int>(timestampUtcMicros),
    };
  }

  MutableCommandAuditTableData copyWith({
    String? id,
    String? clientId,
    String? commandType,
    Value<int?> requestId = const Value.absent(),
    Value<String?> runId = const Value.absent(),
    Value<String?> idempotencyKey = const Value.absent(),
    String? result,
    Value<int?> durationMs = const Value.absent(),
    int? timestampUtcMicros,
  }) => MutableCommandAuditTableData(
    id: id ?? this.id,
    clientId: clientId ?? this.clientId,
    commandType: commandType ?? this.commandType,
    requestId: requestId.present ? requestId.value : this.requestId,
    runId: runId.present ? runId.value : this.runId,
    idempotencyKey: idempotencyKey.present
        ? idempotencyKey.value
        : this.idempotencyKey,
    result: result ?? this.result,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    timestampUtcMicros: timestampUtcMicros ?? this.timestampUtcMicros,
  );
  MutableCommandAuditTableData copyWithCompanion(
    MutableCommandAuditTableCompanion data,
  ) {
    return MutableCommandAuditTableData(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      commandType: data.commandType.present
          ? data.commandType.value
          : this.commandType,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      runId: data.runId.present ? data.runId.value : this.runId,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      result: data.result.present ? data.result.value : this.result,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      timestampUtcMicros: data.timestampUtcMicros.present
          ? data.timestampUtcMicros.value
          : this.timestampUtcMicros,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MutableCommandAuditTableData(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('commandType: $commandType, ')
          ..write('requestId: $requestId, ')
          ..write('runId: $runId, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('result: $result, ')
          ..write('durationMs: $durationMs, ')
          ..write('timestampUtcMicros: $timestampUtcMicros')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientId,
    commandType,
    requestId,
    runId,
    idempotencyKey,
    result,
    durationMs,
    timestampUtcMicros,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MutableCommandAuditTableData &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.commandType == this.commandType &&
          other.requestId == this.requestId &&
          other.runId == this.runId &&
          other.idempotencyKey == this.idempotencyKey &&
          other.result == this.result &&
          other.durationMs == this.durationMs &&
          other.timestampUtcMicros == this.timestampUtcMicros);
}

class MutableCommandAuditTableCompanion
    extends UpdateCompanion<MutableCommandAuditTableData> {
  final Value<String> id;
  final Value<String> clientId;
  final Value<String> commandType;
  final Value<int?> requestId;
  final Value<String?> runId;
  final Value<String?> idempotencyKey;
  final Value<String> result;
  final Value<int?> durationMs;
  final Value<int> timestampUtcMicros;
  final Value<int> rowid;
  const MutableCommandAuditTableCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.commandType = const Value.absent(),
    this.requestId = const Value.absent(),
    this.runId = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.result = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.timestampUtcMicros = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MutableCommandAuditTableCompanion.insert({
    required String id,
    required String clientId,
    required String commandType,
    this.requestId = const Value.absent(),
    this.runId = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    required String result,
    this.durationMs = const Value.absent(),
    required int timestampUtcMicros,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       clientId = Value(clientId),
       commandType = Value(commandType),
       result = Value(result),
       timestampUtcMicros = Value(timestampUtcMicros);
  static Insertable<MutableCommandAuditTableData> custom({
    Expression<String>? id,
    Expression<String>? clientId,
    Expression<String>? commandType,
    Expression<int>? requestId,
    Expression<String>? runId,
    Expression<String>? idempotencyKey,
    Expression<String>? result,
    Expression<int>? durationMs,
    Expression<int>? timestampUtcMicros,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (commandType != null) 'command_type': commandType,
      if (requestId != null) 'request_id': requestId,
      if (runId != null) 'run_id': runId,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (result != null) 'result': result,
      if (durationMs != null) 'duration_ms': durationMs,
      if (timestampUtcMicros != null)
        'timestamp_utc_micros': timestampUtcMicros,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MutableCommandAuditTableCompanion copyWith({
    Value<String>? id,
    Value<String>? clientId,
    Value<String>? commandType,
    Value<int?>? requestId,
    Value<String?>? runId,
    Value<String?>? idempotencyKey,
    Value<String>? result,
    Value<int?>? durationMs,
    Value<int>? timestampUtcMicros,
    Value<int>? rowid,
  }) {
    return MutableCommandAuditTableCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      commandType: commandType ?? this.commandType,
      requestId: requestId ?? this.requestId,
      runId: runId ?? this.runId,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      result: result ?? this.result,
      durationMs: durationMs ?? this.durationMs,
      timestampUtcMicros: timestampUtcMicros ?? this.timestampUtcMicros,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (commandType.present) {
      map['command_type'] = Variable<String>(commandType.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<int>(requestId.value);
    }
    if (runId.present) {
      map['run_id'] = Variable<String>(runId.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (result.present) {
      map['result'] = Variable<String>(result.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (timestampUtcMicros.present) {
      map['timestamp_utc_micros'] = Variable<int>(timestampUtcMicros.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MutableCommandAuditTableCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('commandType: $commandType, ')
          ..write('requestId: $requestId, ')
          ..write('runId: $runId, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('result: $result, ')
          ..write('durationMs: $durationMs, ')
          ..write('timestampUtcMicros: $timestampUtcMicros, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServerCredentialsTableTable extends ServerCredentialsTable
    with TableInfo<$ServerCredentialsTableTable, ServerCredentialsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServerCredentialsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
    'server_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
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
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastUsedAtMeta = const VerificationMeta(
    'lastUsedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUsedAt = GeneratedColumn<DateTime>(
    'last_used_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serverId,
    passwordHash,
    name,
    isActive,
    createdAt,
    lastUsedAt,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'server_credentials_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServerCredentialsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serverIdMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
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
    if (data.containsKey('last_used_at')) {
      context.handle(
        _lastUsedAtMeta,
        lastUsedAt.isAcceptableOrUnknown(
          data['last_used_at']!,
          _lastUsedAtMeta,
        ),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServerCredentialsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServerCredentialsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_id'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastUsedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_used_at'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $ServerCredentialsTableTable createAlias(String alias) {
    return $ServerCredentialsTableTable(attachedDatabase, alias);
  }
}

class ServerCredentialsTableData extends DataClass
    implements Insertable<ServerCredentialsTableData> {
  final String id;
  final String serverId;
  final String passwordHash;
  final String name;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? lastUsedAt;
  final String? description;
  const ServerCredentialsTableData({
    required this.id,
    required this.serverId,
    required this.passwordHash,
    required this.name,
    required this.isActive,
    required this.createdAt,
    this.lastUsedAt,
    this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['server_id'] = Variable<String>(serverId);
    map['password_hash'] = Variable<String>(passwordHash);
    map['name'] = Variable<String>(name);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || lastUsedAt != null) {
      map['last_used_at'] = Variable<DateTime>(lastUsedAt);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  ServerCredentialsTableCompanion toCompanion(bool nullToAbsent) {
    return ServerCredentialsTableCompanion(
      id: Value(id),
      serverId: Value(serverId),
      passwordHash: Value(passwordHash),
      name: Value(name),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      lastUsedAt: lastUsedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastUsedAt),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory ServerCredentialsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServerCredentialsTableData(
      id: serializer.fromJson<String>(json['id']),
      serverId: serializer.fromJson<String>(json['serverId']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      name: serializer.fromJson<String>(json['name']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastUsedAt: serializer.fromJson<DateTime?>(json['lastUsedAt']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'serverId': serializer.toJson<String>(serverId),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'name': serializer.toJson<String>(name),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastUsedAt': serializer.toJson<DateTime?>(lastUsedAt),
      'description': serializer.toJson<String?>(description),
    };
  }

  ServerCredentialsTableData copyWith({
    String? id,
    String? serverId,
    String? passwordHash,
    String? name,
    bool? isActive,
    DateTime? createdAt,
    Value<DateTime?> lastUsedAt = const Value.absent(),
    Value<String?> description = const Value.absent(),
  }) => ServerCredentialsTableData(
    id: id ?? this.id,
    serverId: serverId ?? this.serverId,
    passwordHash: passwordHash ?? this.passwordHash,
    name: name ?? this.name,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    lastUsedAt: lastUsedAt.present ? lastUsedAt.value : this.lastUsedAt,
    description: description.present ? description.value : this.description,
  );
  ServerCredentialsTableData copyWithCompanion(
    ServerCredentialsTableCompanion data,
  ) {
    return ServerCredentialsTableData(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      name: data.name.present ? data.name.value : this.name,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastUsedAt: data.lastUsedAt.present
          ? data.lastUsedAt.value
          : this.lastUsedAt,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServerCredentialsTableData(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverId,
    passwordHash,
    name,
    isActive,
    createdAt,
    lastUsedAt,
    description,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServerCredentialsTableData &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.passwordHash == this.passwordHash &&
          other.name == this.name &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.lastUsedAt == this.lastUsedAt &&
          other.description == this.description);
}

class ServerCredentialsTableCompanion
    extends UpdateCompanion<ServerCredentialsTableData> {
  final Value<String> id;
  final Value<String> serverId;
  final Value<String> passwordHash;
  final Value<String> name;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime?> lastUsedAt;
  final Value<String?> description;
  final Value<int> rowid;
  const ServerCredentialsTableCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.name = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServerCredentialsTableCompanion.insert({
    required String id,
    required String serverId,
    required String passwordHash,
    required String name,
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    this.lastUsedAt = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       serverId = Value(serverId),
       passwordHash = Value(passwordHash),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<ServerCredentialsTableData> custom({
    Expression<String>? id,
    Expression<String>? serverId,
    Expression<String>? passwordHash,
    Expression<String>? name,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastUsedAt,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (name != null) 'name': name,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (lastUsedAt != null) 'last_used_at': lastUsedAt,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServerCredentialsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? serverId,
    Value<String>? passwordHash,
    Value<String>? name,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime?>? lastUsedAt,
    Value<String?>? description,
    Value<int>? rowid,
  }) {
    return ServerCredentialsTableCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      passwordHash: passwordHash ?? this.passwordHash,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastUsedAt.present) {
      map['last_used_at'] = Variable<DateTime>(lastUsedAt.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServerCredentialsTableCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConnectionLogsTableTable extends ConnectionLogsTable
    with TableInfo<$ConnectionLogsTableTable, ConnectionLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConnectionLogsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientHostMeta = const VerificationMeta(
    'clientHost',
  );
  @override
  late final GeneratedColumn<String> clientHost = GeneratedColumn<String>(
    'client_host',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _successMeta = const VerificationMeta(
    'success',
  );
  @override
  late final GeneratedColumn<bool> success = GeneratedColumn<bool>(
    'success',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("success" IN (0, 1))',
    ),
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
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientHost,
    serverId,
    success,
    errorMessage,
    timestamp,
    clientId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'connection_logs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConnectionLogsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('client_host')) {
      context.handle(
        _clientHostMeta,
        clientHost.isAcceptableOrUnknown(data['client_host']!, _clientHostMeta),
      );
    } else if (isInserting) {
      context.missing(_clientHostMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('success')) {
      context.handle(
        _successMeta,
        success.isAcceptableOrUnknown(data['success']!, _successMeta),
      );
    } else if (isInserting) {
      context.missing(_successMeta);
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
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConnectionLogsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConnectionLogsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      clientHost: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_host'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_id'],
      ),
      success: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}success'],
      )!,
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      ),
    );
  }

  @override
  $ConnectionLogsTableTable createAlias(String alias) {
    return $ConnectionLogsTableTable(attachedDatabase, alias);
  }
}

class ConnectionLogsTableData extends DataClass
    implements Insertable<ConnectionLogsTableData> {
  final String id;
  final String clientHost;
  final String? serverId;
  final bool success;
  final String? errorMessage;
  final DateTime timestamp;
  final String? clientId;
  const ConnectionLogsTableData({
    required this.id,
    required this.clientHost,
    this.serverId,
    required this.success,
    this.errorMessage,
    required this.timestamp,
    this.clientId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['client_host'] = Variable<String>(clientHost);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    map['success'] = Variable<bool>(success);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['timestamp'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || clientId != null) {
      map['client_id'] = Variable<String>(clientId);
    }
    return map;
  }

  ConnectionLogsTableCompanion toCompanion(bool nullToAbsent) {
    return ConnectionLogsTableCompanion(
      id: Value(id),
      clientHost: Value(clientHost),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      success: Value(success),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      timestamp: Value(timestamp),
      clientId: clientId == null && nullToAbsent
          ? const Value.absent()
          : Value(clientId),
    );
  }

  factory ConnectionLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConnectionLogsTableData(
      id: serializer.fromJson<String>(json['id']),
      clientHost: serializer.fromJson<String>(json['clientHost']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      success: serializer.fromJson<bool>(json['success']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      clientId: serializer.fromJson<String?>(json['clientId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'clientHost': serializer.toJson<String>(clientHost),
      'serverId': serializer.toJson<String?>(serverId),
      'success': serializer.toJson<bool>(success),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'clientId': serializer.toJson<String?>(clientId),
    };
  }

  ConnectionLogsTableData copyWith({
    String? id,
    String? clientHost,
    Value<String?> serverId = const Value.absent(),
    bool? success,
    Value<String?> errorMessage = const Value.absent(),
    DateTime? timestamp,
    Value<String?> clientId = const Value.absent(),
  }) => ConnectionLogsTableData(
    id: id ?? this.id,
    clientHost: clientHost ?? this.clientHost,
    serverId: serverId.present ? serverId.value : this.serverId,
    success: success ?? this.success,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    timestamp: timestamp ?? this.timestamp,
    clientId: clientId.present ? clientId.value : this.clientId,
  );
  ConnectionLogsTableData copyWithCompanion(ConnectionLogsTableCompanion data) {
    return ConnectionLogsTableData(
      id: data.id.present ? data.id.value : this.id,
      clientHost: data.clientHost.present
          ? data.clientHost.value
          : this.clientHost,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      success: data.success.present ? data.success.value : this.success,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConnectionLogsTableData(')
          ..write('id: $id, ')
          ..write('clientHost: $clientHost, ')
          ..write('serverId: $serverId, ')
          ..write('success: $success, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('timestamp: $timestamp, ')
          ..write('clientId: $clientId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientHost,
    serverId,
    success,
    errorMessage,
    timestamp,
    clientId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConnectionLogsTableData &&
          other.id == this.id &&
          other.clientHost == this.clientHost &&
          other.serverId == this.serverId &&
          other.success == this.success &&
          other.errorMessage == this.errorMessage &&
          other.timestamp == this.timestamp &&
          other.clientId == this.clientId);
}

class ConnectionLogsTableCompanion
    extends UpdateCompanion<ConnectionLogsTableData> {
  final Value<String> id;
  final Value<String> clientHost;
  final Value<String?> serverId;
  final Value<bool> success;
  final Value<String?> errorMessage;
  final Value<DateTime> timestamp;
  final Value<String?> clientId;
  final Value<int> rowid;
  const ConnectionLogsTableCompanion({
    this.id = const Value.absent(),
    this.clientHost = const Value.absent(),
    this.serverId = const Value.absent(),
    this.success = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.clientId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConnectionLogsTableCompanion.insert({
    required String id,
    required String clientHost,
    this.serverId = const Value.absent(),
    required bool success,
    this.errorMessage = const Value.absent(),
    required DateTime timestamp,
    this.clientId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       clientHost = Value(clientHost),
       success = Value(success),
       timestamp = Value(timestamp);
  static Insertable<ConnectionLogsTableData> custom({
    Expression<String>? id,
    Expression<String>? clientHost,
    Expression<String>? serverId,
    Expression<bool>? success,
    Expression<String>? errorMessage,
    Expression<DateTime>? timestamp,
    Expression<String>? clientId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientHost != null) 'client_host': clientHost,
      if (serverId != null) 'server_id': serverId,
      if (success != null) 'success': success,
      if (errorMessage != null) 'error_message': errorMessage,
      if (timestamp != null) 'timestamp': timestamp,
      if (clientId != null) 'client_id': clientId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConnectionLogsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? clientHost,
    Value<String?>? serverId,
    Value<bool>? success,
    Value<String?>? errorMessage,
    Value<DateTime>? timestamp,
    Value<String?>? clientId,
    Value<int>? rowid,
  }) {
    return ConnectionLogsTableCompanion(
      id: id ?? this.id,
      clientHost: clientHost ?? this.clientHost,
      serverId: serverId ?? this.serverId,
      success: success ?? this.success,
      errorMessage: errorMessage ?? this.errorMessage,
      timestamp: timestamp ?? this.timestamp,
      clientId: clientId ?? this.clientId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (clientHost.present) {
      map['client_host'] = Variable<String>(clientHost.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (success.present) {
      map['success'] = Variable<bool>(success.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConnectionLogsTableCompanion(')
          ..write('id: $id, ')
          ..write('clientHost: $clientHost, ')
          ..write('serverId: $serverId, ')
          ..write('success: $success, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('timestamp: $timestamp, ')
          ..write('clientId: $clientId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServerConnectionsTableTable extends ServerConnectionsTable
    with TableInfo<$ServerConnectionsTableTable, ServerConnectionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServerConnectionsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
    'server_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hostMeta = const VerificationMeta('host');
  @override
  late final GeneratedColumn<String> host = GeneratedColumn<String>(
    'host',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portMeta = const VerificationMeta('port');
  @override
  late final GeneratedColumn<int> port = GeneratedColumn<int>(
    'port',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(9527),
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isOnlineMeta = const VerificationMeta(
    'isOnline',
  );
  @override
  late final GeneratedColumn<bool> isOnline = GeneratedColumn<bool>(
    'is_online',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_online" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastConnectedAtMeta = const VerificationMeta(
    'lastConnectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastConnectedAt =
      GeneratedColumn<DateTime>(
        'last_connected_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    serverId,
    host,
    port,
    password,
    isOnline,
    lastConnectedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'server_connections_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServerConnectionsTableData> instance, {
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
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serverIdMeta);
    }
    if (data.containsKey('host')) {
      context.handle(
        _hostMeta,
        host.isAcceptableOrUnknown(data['host']!, _hostMeta),
      );
    } else if (isInserting) {
      context.missing(_hostMeta);
    }
    if (data.containsKey('port')) {
      context.handle(
        _portMeta,
        port.isAcceptableOrUnknown(data['port']!, _portMeta),
      );
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('is_online')) {
      context.handle(
        _isOnlineMeta,
        isOnline.isAcceptableOrUnknown(data['is_online']!, _isOnlineMeta),
      );
    }
    if (data.containsKey('last_connected_at')) {
      context.handle(
        _lastConnectedAtMeta,
        lastConnectedAt.isAcceptableOrUnknown(
          data['last_connected_at']!,
          _lastConnectedAtMeta,
        ),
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
  ServerConnectionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServerConnectionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_id'],
      )!,
      host: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}host'],
      )!,
      port: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}port'],
      )!,
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      )!,
      isOnline: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_online'],
      )!,
      lastConnectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_connected_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ServerConnectionsTableTable createAlias(String alias) {
    return $ServerConnectionsTableTable(attachedDatabase, alias);
  }
}

class ServerConnectionsTableData extends DataClass
    implements Insertable<ServerConnectionsTableData> {
  final String id;
  final String name;
  final String serverId;
  final String host;
  final int port;
  final String password;
  final bool isOnline;
  final DateTime? lastConnectedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ServerConnectionsTableData({
    required this.id,
    required this.name,
    required this.serverId,
    required this.host,
    required this.port,
    required this.password,
    required this.isOnline,
    this.lastConnectedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['server_id'] = Variable<String>(serverId);
    map['host'] = Variable<String>(host);
    map['port'] = Variable<int>(port);
    map['password'] = Variable<String>(password);
    map['is_online'] = Variable<bool>(isOnline);
    if (!nullToAbsent || lastConnectedAt != null) {
      map['last_connected_at'] = Variable<DateTime>(lastConnectedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ServerConnectionsTableCompanion toCompanion(bool nullToAbsent) {
    return ServerConnectionsTableCompanion(
      id: Value(id),
      name: Value(name),
      serverId: Value(serverId),
      host: Value(host),
      port: Value(port),
      password: Value(password),
      isOnline: Value(isOnline),
      lastConnectedAt: lastConnectedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastConnectedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ServerConnectionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServerConnectionsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      serverId: serializer.fromJson<String>(json['serverId']),
      host: serializer.fromJson<String>(json['host']),
      port: serializer.fromJson<int>(json['port']),
      password: serializer.fromJson<String>(json['password']),
      isOnline: serializer.fromJson<bool>(json['isOnline']),
      lastConnectedAt: serializer.fromJson<DateTime?>(json['lastConnectedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'serverId': serializer.toJson<String>(serverId),
      'host': serializer.toJson<String>(host),
      'port': serializer.toJson<int>(port),
      'password': serializer.toJson<String>(password),
      'isOnline': serializer.toJson<bool>(isOnline),
      'lastConnectedAt': serializer.toJson<DateTime?>(lastConnectedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ServerConnectionsTableData copyWith({
    String? id,
    String? name,
    String? serverId,
    String? host,
    int? port,
    String? password,
    bool? isOnline,
    Value<DateTime?> lastConnectedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ServerConnectionsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    serverId: serverId ?? this.serverId,
    host: host ?? this.host,
    port: port ?? this.port,
    password: password ?? this.password,
    isOnline: isOnline ?? this.isOnline,
    lastConnectedAt: lastConnectedAt.present
        ? lastConnectedAt.value
        : this.lastConnectedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ServerConnectionsTableData copyWithCompanion(
    ServerConnectionsTableCompanion data,
  ) {
    return ServerConnectionsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      host: data.host.present ? data.host.value : this.host,
      port: data.port.present ? data.port.value : this.port,
      password: data.password.present ? data.password.value : this.password,
      isOnline: data.isOnline.present ? data.isOnline.value : this.isOnline,
      lastConnectedAt: data.lastConnectedAt.present
          ? data.lastConnectedAt.value
          : this.lastConnectedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServerConnectionsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('serverId: $serverId, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('password: $password, ')
          ..write('isOnline: $isOnline, ')
          ..write('lastConnectedAt: $lastConnectedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    serverId,
    host,
    port,
    password,
    isOnline,
    lastConnectedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServerConnectionsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.serverId == this.serverId &&
          other.host == this.host &&
          other.port == this.port &&
          other.password == this.password &&
          other.isOnline == this.isOnline &&
          other.lastConnectedAt == this.lastConnectedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ServerConnectionsTableCompanion
    extends UpdateCompanion<ServerConnectionsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> serverId;
  final Value<String> host;
  final Value<int> port;
  final Value<String> password;
  final Value<bool> isOnline;
  final Value<DateTime?> lastConnectedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ServerConnectionsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.serverId = const Value.absent(),
    this.host = const Value.absent(),
    this.port = const Value.absent(),
    this.password = const Value.absent(),
    this.isOnline = const Value.absent(),
    this.lastConnectedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServerConnectionsTableCompanion.insert({
    required String id,
    required String name,
    required String serverId,
    required String host,
    this.port = const Value.absent(),
    required String password,
    this.isOnline = const Value.absent(),
    this.lastConnectedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       serverId = Value(serverId),
       host = Value(host),
       password = Value(password),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ServerConnectionsTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? serverId,
    Expression<String>? host,
    Expression<int>? port,
    Expression<String>? password,
    Expression<bool>? isOnline,
    Expression<DateTime>? lastConnectedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (serverId != null) 'server_id': serverId,
      if (host != null) 'host': host,
      if (port != null) 'port': port,
      if (password != null) 'password': password,
      if (isOnline != null) 'is_online': isOnline,
      if (lastConnectedAt != null) 'last_connected_at': lastConnectedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServerConnectionsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? serverId,
    Value<String>? host,
    Value<int>? port,
    Value<String>? password,
    Value<bool>? isOnline,
    Value<DateTime?>? lastConnectedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ServerConnectionsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      serverId: serverId ?? this.serverId,
      host: host ?? this.host,
      port: port ?? this.port,
      password: password ?? this.password,
      isOnline: isOnline ?? this.isOnline,
      lastConnectedAt: lastConnectedAt ?? this.lastConnectedAt,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (host.present) {
      map['host'] = Variable<String>(host.value);
    }
    if (port.present) {
      map['port'] = Variable<int>(port.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (isOnline.present) {
      map['is_online'] = Variable<bool>(isOnline.value);
    }
    if (lastConnectedAt.present) {
      map['last_connected_at'] = Variable<DateTime>(lastConnectedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServerConnectionsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('serverId: $serverId, ')
          ..write('host: $host, ')
          ..write('port: $port, ')
          ..write('password: $password, ')
          ..write('isOnline: $isOnline, ')
          ..write('lastConnectedAt: $lastConnectedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FileTransfersTableTable extends FileTransfersTable
    with TableInfo<$FileTransfersTableTable, FileTransfersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FileTransfersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<String> scheduleId = GeneratedColumn<String>(
    'schedule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileSizeMeta = const VerificationMeta(
    'fileSize',
  );
  @override
  late final GeneratedColumn<int> fileSize = GeneratedColumn<int>(
    'file_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentChunkMeta = const VerificationMeta(
    'currentChunk',
  );
  @override
  late final GeneratedColumn<int> currentChunk = GeneratedColumn<int>(
    'current_chunk',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalChunksMeta = const VerificationMeta(
    'totalChunks',
  );
  @override
  late final GeneratedColumn<int> totalChunks = GeneratedColumn<int>(
    'total_chunks',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourcePathMeta = const VerificationMeta(
    'sourcePath',
  );
  @override
  late final GeneratedColumn<String> sourcePath = GeneratedColumn<String>(
    'source_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _destinationPathMeta = const VerificationMeta(
    'destinationPath',
  );
  @override
  late final GeneratedColumn<String> destinationPath = GeneratedColumn<String>(
    'destination_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryJsonMeta = const VerificationMeta(
    'deliveryJson',
  );
  @override
  late final GeneratedColumn<String> deliveryJson = GeneratedColumn<String>(
    'delivery_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checksumMeta = const VerificationMeta(
    'checksum',
  );
  @override
  late final GeneratedColumn<String> checksum = GeneratedColumn<String>(
    'checksum',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _runIdMeta = const VerificationMeta('runId');
  @override
  late final GeneratedColumn<String> runId = GeneratedColumn<String>(
    'run_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scheduleId,
    fileName,
    fileSize,
    currentChunk,
    totalChunks,
    status,
    errorMessage,
    startedAt,
    completedAt,
    sourcePath,
    destinationPath,
    deliveryJson,
    checksum,
    runId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'file_transfers_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FileTransfersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scheduleIdMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('file_size')) {
      context.handle(
        _fileSizeMeta,
        fileSize.isAcceptableOrUnknown(data['file_size']!, _fileSizeMeta),
      );
    } else if (isInserting) {
      context.missing(_fileSizeMeta);
    }
    if (data.containsKey('current_chunk')) {
      context.handle(
        _currentChunkMeta,
        currentChunk.isAcceptableOrUnknown(
          data['current_chunk']!,
          _currentChunkMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentChunkMeta);
    }
    if (data.containsKey('total_chunks')) {
      context.handle(
        _totalChunksMeta,
        totalChunks.isAcceptableOrUnknown(
          data['total_chunks']!,
          _totalChunksMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalChunksMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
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
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('source_path')) {
      context.handle(
        _sourcePathMeta,
        sourcePath.isAcceptableOrUnknown(data['source_path']!, _sourcePathMeta),
      );
    } else if (isInserting) {
      context.missing(_sourcePathMeta);
    }
    if (data.containsKey('destination_path')) {
      context.handle(
        _destinationPathMeta,
        destinationPath.isAcceptableOrUnknown(
          data['destination_path']!,
          _destinationPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destinationPathMeta);
    }
    if (data.containsKey('delivery_json')) {
      context.handle(
        _deliveryJsonMeta,
        deliveryJson.isAcceptableOrUnknown(
          data['delivery_json']!,
          _deliveryJsonMeta,
        ),
      );
    }
    if (data.containsKey('checksum')) {
      context.handle(
        _checksumMeta,
        checksum.isAcceptableOrUnknown(data['checksum']!, _checksumMeta),
      );
    } else if (isInserting) {
      context.missing(_checksumMeta);
    }
    if (data.containsKey('run_id')) {
      context.handle(
        _runIdMeta,
        runId.isAcceptableOrUnknown(data['run_id']!, _runIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FileTransfersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FileTransfersTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      fileSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size'],
      )!,
      currentChunk: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_chunk'],
      )!,
      totalChunks: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_chunks'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      sourcePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_path'],
      )!,
      destinationPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_path'],
      )!,
      deliveryJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_json'],
      ),
      checksum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checksum'],
      )!,
      runId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}run_id'],
      ),
    );
  }

  @override
  $FileTransfersTableTable createAlias(String alias) {
    return $FileTransfersTableTable(attachedDatabase, alias);
  }
}

class FileTransfersTableData extends DataClass
    implements Insertable<FileTransfersTableData> {
  final String id;
  final String scheduleId;
  final String fileName;
  final int fileSize;
  final int currentChunk;
  final int totalChunks;
  final String status;
  final String? errorMessage;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final String sourcePath;
  final String destinationPath;
  final String? deliveryJson;
  final String checksum;

  /// PR-6: rastreabilidade ponta-a-ponta por `runId` de execucao remota.
  /// Permite cliente correlacionar transferencia com `getExecutionStatus`,
  /// logs e historico do servidor. Nullable para preservar compat com
  /// linhas pre-v34 e com fluxos locais (sem `runId`).
  final String? runId;
  const FileTransfersTableData({
    required this.id,
    required this.scheduleId,
    required this.fileName,
    required this.fileSize,
    required this.currentChunk,
    required this.totalChunks,
    required this.status,
    this.errorMessage,
    this.startedAt,
    this.completedAt,
    required this.sourcePath,
    required this.destinationPath,
    this.deliveryJson,
    required this.checksum,
    this.runId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['schedule_id'] = Variable<String>(scheduleId);
    map['file_name'] = Variable<String>(fileName);
    map['file_size'] = Variable<int>(fileSize);
    map['current_chunk'] = Variable<int>(currentChunk);
    map['total_chunks'] = Variable<int>(totalChunks);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['source_path'] = Variable<String>(sourcePath);
    map['destination_path'] = Variable<String>(destinationPath);
    if (!nullToAbsent || deliveryJson != null) {
      map['delivery_json'] = Variable<String>(deliveryJson);
    }
    map['checksum'] = Variable<String>(checksum);
    if (!nullToAbsent || runId != null) {
      map['run_id'] = Variable<String>(runId);
    }
    return map;
  }

  FileTransfersTableCompanion toCompanion(bool nullToAbsent) {
    return FileTransfersTableCompanion(
      id: Value(id),
      scheduleId: Value(scheduleId),
      fileName: Value(fileName),
      fileSize: Value(fileSize),
      currentChunk: Value(currentChunk),
      totalChunks: Value(totalChunks),
      status: Value(status),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      sourcePath: Value(sourcePath),
      destinationPath: Value(destinationPath),
      deliveryJson: deliveryJson == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryJson),
      checksum: Value(checksum),
      runId: runId == null && nullToAbsent
          ? const Value.absent()
          : Value(runId),
    );
  }

  factory FileTransfersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FileTransfersTableData(
      id: serializer.fromJson<String>(json['id']),
      scheduleId: serializer.fromJson<String>(json['scheduleId']),
      fileName: serializer.fromJson<String>(json['fileName']),
      fileSize: serializer.fromJson<int>(json['fileSize']),
      currentChunk: serializer.fromJson<int>(json['currentChunk']),
      totalChunks: serializer.fromJson<int>(json['totalChunks']),
      status: serializer.fromJson<String>(json['status']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      sourcePath: serializer.fromJson<String>(json['sourcePath']),
      destinationPath: serializer.fromJson<String>(json['destinationPath']),
      deliveryJson: serializer.fromJson<String?>(json['deliveryJson']),
      checksum: serializer.fromJson<String>(json['checksum']),
      runId: serializer.fromJson<String?>(json['runId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scheduleId': serializer.toJson<String>(scheduleId),
      'fileName': serializer.toJson<String>(fileName),
      'fileSize': serializer.toJson<int>(fileSize),
      'currentChunk': serializer.toJson<int>(currentChunk),
      'totalChunks': serializer.toJson<int>(totalChunks),
      'status': serializer.toJson<String>(status),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'sourcePath': serializer.toJson<String>(sourcePath),
      'destinationPath': serializer.toJson<String>(destinationPath),
      'deliveryJson': serializer.toJson<String?>(deliveryJson),
      'checksum': serializer.toJson<String>(checksum),
      'runId': serializer.toJson<String?>(runId),
    };
  }

  FileTransfersTableData copyWith({
    String? id,
    String? scheduleId,
    String? fileName,
    int? fileSize,
    int? currentChunk,
    int? totalChunks,
    String? status,
    Value<String?> errorMessage = const Value.absent(),
    Value<DateTime?> startedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    String? sourcePath,
    String? destinationPath,
    Value<String?> deliveryJson = const Value.absent(),
    String? checksum,
    Value<String?> runId = const Value.absent(),
  }) => FileTransfersTableData(
    id: id ?? this.id,
    scheduleId: scheduleId ?? this.scheduleId,
    fileName: fileName ?? this.fileName,
    fileSize: fileSize ?? this.fileSize,
    currentChunk: currentChunk ?? this.currentChunk,
    totalChunks: totalChunks ?? this.totalChunks,
    status: status ?? this.status,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    sourcePath: sourcePath ?? this.sourcePath,
    destinationPath: destinationPath ?? this.destinationPath,
    deliveryJson: deliveryJson.present ? deliveryJson.value : this.deliveryJson,
    checksum: checksum ?? this.checksum,
    runId: runId.present ? runId.value : this.runId,
  );
  FileTransfersTableData copyWithCompanion(FileTransfersTableCompanion data) {
    return FileTransfersTableData(
      id: data.id.present ? data.id.value : this.id,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      fileSize: data.fileSize.present ? data.fileSize.value : this.fileSize,
      currentChunk: data.currentChunk.present
          ? data.currentChunk.value
          : this.currentChunk,
      totalChunks: data.totalChunks.present
          ? data.totalChunks.value
          : this.totalChunks,
      status: data.status.present ? data.status.value : this.status,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      sourcePath: data.sourcePath.present
          ? data.sourcePath.value
          : this.sourcePath,
      destinationPath: data.destinationPath.present
          ? data.destinationPath.value
          : this.destinationPath,
      deliveryJson: data.deliveryJson.present
          ? data.deliveryJson.value
          : this.deliveryJson,
      checksum: data.checksum.present ? data.checksum.value : this.checksum,
      runId: data.runId.present ? data.runId.value : this.runId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FileTransfersTableData(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('fileName: $fileName, ')
          ..write('fileSize: $fileSize, ')
          ..write('currentChunk: $currentChunk, ')
          ..write('totalChunks: $totalChunks, ')
          ..write('status: $status, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('sourcePath: $sourcePath, ')
          ..write('destinationPath: $destinationPath, ')
          ..write('deliveryJson: $deliveryJson, ')
          ..write('checksum: $checksum, ')
          ..write('runId: $runId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scheduleId,
    fileName,
    fileSize,
    currentChunk,
    totalChunks,
    status,
    errorMessage,
    startedAt,
    completedAt,
    sourcePath,
    destinationPath,
    deliveryJson,
    checksum,
    runId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FileTransfersTableData &&
          other.id == this.id &&
          other.scheduleId == this.scheduleId &&
          other.fileName == this.fileName &&
          other.fileSize == this.fileSize &&
          other.currentChunk == this.currentChunk &&
          other.totalChunks == this.totalChunks &&
          other.status == this.status &&
          other.errorMessage == this.errorMessage &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.sourcePath == this.sourcePath &&
          other.destinationPath == this.destinationPath &&
          other.deliveryJson == this.deliveryJson &&
          other.checksum == this.checksum &&
          other.runId == this.runId);
}

class FileTransfersTableCompanion
    extends UpdateCompanion<FileTransfersTableData> {
  final Value<String> id;
  final Value<String> scheduleId;
  final Value<String> fileName;
  final Value<int> fileSize;
  final Value<int> currentChunk;
  final Value<int> totalChunks;
  final Value<String> status;
  final Value<String?> errorMessage;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> completedAt;
  final Value<String> sourcePath;
  final Value<String> destinationPath;
  final Value<String?> deliveryJson;
  final Value<String> checksum;
  final Value<String?> runId;
  final Value<int> rowid;
  const FileTransfersTableCompanion({
    this.id = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.fileName = const Value.absent(),
    this.fileSize = const Value.absent(),
    this.currentChunk = const Value.absent(),
    this.totalChunks = const Value.absent(),
    this.status = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.sourcePath = const Value.absent(),
    this.destinationPath = const Value.absent(),
    this.deliveryJson = const Value.absent(),
    this.checksum = const Value.absent(),
    this.runId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FileTransfersTableCompanion.insert({
    required String id,
    required String scheduleId,
    required String fileName,
    required int fileSize,
    required int currentChunk,
    required int totalChunks,
    required String status,
    this.errorMessage = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    required String sourcePath,
    required String destinationPath,
    this.deliveryJson = const Value.absent(),
    required String checksum,
    this.runId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       scheduleId = Value(scheduleId),
       fileName = Value(fileName),
       fileSize = Value(fileSize),
       currentChunk = Value(currentChunk),
       totalChunks = Value(totalChunks),
       status = Value(status),
       sourcePath = Value(sourcePath),
       destinationPath = Value(destinationPath),
       checksum = Value(checksum);
  static Insertable<FileTransfersTableData> custom({
    Expression<String>? id,
    Expression<String>? scheduleId,
    Expression<String>? fileName,
    Expression<int>? fileSize,
    Expression<int>? currentChunk,
    Expression<int>? totalChunks,
    Expression<String>? status,
    Expression<String>? errorMessage,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
    Expression<String>? sourcePath,
    Expression<String>? destinationPath,
    Expression<String>? deliveryJson,
    Expression<String>? checksum,
    Expression<String>? runId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (fileName != null) 'file_name': fileName,
      if (fileSize != null) 'file_size': fileSize,
      if (currentChunk != null) 'current_chunk': currentChunk,
      if (totalChunks != null) 'total_chunks': totalChunks,
      if (status != null) 'status': status,
      if (errorMessage != null) 'error_message': errorMessage,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (sourcePath != null) 'source_path': sourcePath,
      if (destinationPath != null) 'destination_path': destinationPath,
      if (deliveryJson != null) 'delivery_json': deliveryJson,
      if (checksum != null) 'checksum': checksum,
      if (runId != null) 'run_id': runId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FileTransfersTableCompanion copyWith({
    Value<String>? id,
    Value<String>? scheduleId,
    Value<String>? fileName,
    Value<int>? fileSize,
    Value<int>? currentChunk,
    Value<int>? totalChunks,
    Value<String>? status,
    Value<String?>? errorMessage,
    Value<DateTime?>? startedAt,
    Value<DateTime?>? completedAt,
    Value<String>? sourcePath,
    Value<String>? destinationPath,
    Value<String?>? deliveryJson,
    Value<String>? checksum,
    Value<String?>? runId,
    Value<int>? rowid,
  }) {
    return FileTransfersTableCompanion(
      id: id ?? this.id,
      scheduleId: scheduleId ?? this.scheduleId,
      fileName: fileName ?? this.fileName,
      fileSize: fileSize ?? this.fileSize,
      currentChunk: currentChunk ?? this.currentChunk,
      totalChunks: totalChunks ?? this.totalChunks,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      sourcePath: sourcePath ?? this.sourcePath,
      destinationPath: destinationPath ?? this.destinationPath,
      deliveryJson: deliveryJson ?? this.deliveryJson,
      checksum: checksum ?? this.checksum,
      runId: runId ?? this.runId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<String>(scheduleId.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (fileSize.present) {
      map['file_size'] = Variable<int>(fileSize.value);
    }
    if (currentChunk.present) {
      map['current_chunk'] = Variable<int>(currentChunk.value);
    }
    if (totalChunks.present) {
      map['total_chunks'] = Variable<int>(totalChunks.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (sourcePath.present) {
      map['source_path'] = Variable<String>(sourcePath.value);
    }
    if (destinationPath.present) {
      map['destination_path'] = Variable<String>(destinationPath.value);
    }
    if (deliveryJson.present) {
      map['delivery_json'] = Variable<String>(deliveryJson.value);
    }
    if (checksum.present) {
      map['checksum'] = Variable<String>(checksum.value);
    }
    if (runId.present) {
      map['run_id'] = Variable<String>(runId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FileTransfersTableCompanion(')
          ..write('id: $id, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('fileName: $fileName, ')
          ..write('fileSize: $fileSize, ')
          ..write('currentChunk: $currentChunk, ')
          ..write('totalChunks: $totalChunks, ')
          ..write('status: $status, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('sourcePath: $sourcePath, ')
          ..write('destinationPath: $destinationPath, ')
          ..write('deliveryJson: $deliveryJson, ')
          ..write('checksum: $checksum, ')
          ..write('runId: $runId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SqlServerConfigsTableTable sqlServerConfigsTable =
      $SqlServerConfigsTableTable(this);
  late final $SybaseConfigsTableTable sybaseConfigsTable =
      $SybaseConfigsTableTable(this);
  late final $PostgresConfigsTableTable postgresConfigsTable =
      $PostgresConfigsTableTable(this);
  late final $FirebirdConfigsTableTable firebirdConfigsTable =
      $FirebirdConfigsTableTable(this);
  late final $BackupDestinationsTableTable backupDestinationsTable =
      $BackupDestinationsTableTable(this);
  late final $SchedulesTableTable schedulesTable = $SchedulesTableTable(this);
  late final $ScheduleDestinationsTableTable scheduleDestinationsTable =
      $ScheduleDestinationsTableTable(this);
  late final $BackupHistoryTableTable backupHistoryTable =
      $BackupHistoryTableTable(this);
  late final $BackupLogsTableTable backupLogsTable = $BackupLogsTableTable(
    this,
  );
  late final $EmailConfigsTableTable emailConfigsTable =
      $EmailConfigsTableTable(this);
  late final $EmailNotificationTargetsTableTable emailNotificationTargetsTable =
      $EmailNotificationTargetsTableTable(this);
  late final $EmailTestAuditTableTable emailTestAuditTable =
      $EmailTestAuditTableTable(this);
  late final $LicensesTableTable licensesTable = $LicensesTableTable(this);
  late final $MachineSettingsTableTable machineSettingsTable =
      $MachineSettingsTableTable(this);
  late final $ExecutionQueueItemsTableTable executionQueueItemsTable =
      $ExecutionQueueItemsTableTable(this);
  late final $IdempotencyEntriesTableTable idempotencyEntriesTable =
      $IdempotencyEntriesTableTable(this);
  late final $MutableCommandAuditTableTable mutableCommandAuditTable =
      $MutableCommandAuditTableTable(this);
  late final $ServerCredentialsTableTable serverCredentialsTable =
      $ServerCredentialsTableTable(this);
  late final $ConnectionLogsTableTable connectionLogsTable =
      $ConnectionLogsTableTable(this);
  late final $ServerConnectionsTableTable serverConnectionsTable =
      $ServerConnectionsTableTable(this);
  late final $FileTransfersTableTable fileTransfersTable =
      $FileTransfersTableTable(this);
  late final SqlServerConfigDao sqlServerConfigDao = SqlServerConfigDao(
    this as AppDatabase,
  );
  late final SybaseConfigDao sybaseConfigDao = SybaseConfigDao(
    this as AppDatabase,
  );
  late final PostgresConfigDao postgresConfigDao = PostgresConfigDao(
    this as AppDatabase,
  );
  late final FirebirdConfigDao firebirdConfigDao = FirebirdConfigDao(
    this as AppDatabase,
  );
  late final BackupDestinationDao backupDestinationDao = BackupDestinationDao(
    this as AppDatabase,
  );
  late final ScheduleDestinationDao scheduleDestinationDao =
      ScheduleDestinationDao(this as AppDatabase);
  late final ScheduleDao scheduleDao = ScheduleDao(this as AppDatabase);
  late final BackupHistoryDao backupHistoryDao = BackupHistoryDao(
    this as AppDatabase,
  );
  late final BackupLogDao backupLogDao = BackupLogDao(this as AppDatabase);
  late final EmailConfigDao emailConfigDao = EmailConfigDao(
    this as AppDatabase,
  );
  late final EmailNotificationTargetDao emailNotificationTargetDao =
      EmailNotificationTargetDao(this as AppDatabase);
  late final EmailTestAuditDao emailTestAuditDao = EmailTestAuditDao(
    this as AppDatabase,
  );
  late final LicenseDao licenseDao = LicenseDao(this as AppDatabase);
  late final MachineSettingsDao machineSettingsDao = MachineSettingsDao(
    this as AppDatabase,
  );
  late final ExecutionQueueDao executionQueueDao = ExecutionQueueDao(
    this as AppDatabase,
  );
  late final IdempotencyDao idempotencyDao = IdempotencyDao(
    this as AppDatabase,
  );
  late final MutableCommandAuditDao mutableCommandAuditDao =
      MutableCommandAuditDao(this as AppDatabase);
  late final ServerCredentialDao serverCredentialDao = ServerCredentialDao(
    this as AppDatabase,
  );
  late final ConnectionLogDao connectionLogDao = ConnectionLogDao(
    this as AppDatabase,
  );
  late final ServerConnectionDao serverConnectionDao = ServerConnectionDao(
    this as AppDatabase,
  );
  late final FileTransferDao fileTransferDao = FileTransferDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sqlServerConfigsTable,
    sybaseConfigsTable,
    postgresConfigsTable,
    firebirdConfigsTable,
    backupDestinationsTable,
    schedulesTable,
    scheduleDestinationsTable,
    backupHistoryTable,
    backupLogsTable,
    emailConfigsTable,
    emailNotificationTargetsTable,
    emailTestAuditTable,
    licensesTable,
    machineSettingsTable,
    executionQueueItemsTable,
    idempotencyEntriesTable,
    mutableCommandAuditTable,
    serverCredentialsTable,
    connectionLogsTable,
    serverConnectionsTable,
    fileTransfersTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'schedules_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('schedule_destinations_table', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'email_configs_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate(
          'email_notification_targets_table',
          kind: UpdateKind.delete,
        ),
      ],
    ),
  ]);
}

typedef $$SqlServerConfigsTableTableCreateCompanionBuilder =
    SqlServerConfigsTableCompanion Function({
      required String id,
      required String name,
      required String server,
      required String database,
      required String username,
      required String password,
      Value<int> port,
      Value<bool> enabled,
      Value<bool> useWindowsAuth,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SqlServerConfigsTableTableUpdateCompanionBuilder =
    SqlServerConfigsTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> server,
      Value<String> database,
      Value<String> username,
      Value<String> password,
      Value<int> port,
      Value<bool> enabled,
      Value<bool> useWindowsAuth,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SqlServerConfigsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SqlServerConfigsTableTable> {
  $$SqlServerConfigsTableTableFilterComposer({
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

  ColumnFilters<String> get server => $composableBuilder(
    column: $table.server,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get database => $composableBuilder(
    column: $table.database,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get useWindowsAuth => $composableBuilder(
    column: $table.useWindowsAuth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SqlServerConfigsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SqlServerConfigsTableTable> {
  $$SqlServerConfigsTableTableOrderingComposer({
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

  ColumnOrderings<String> get server => $composableBuilder(
    column: $table.server,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get database => $composableBuilder(
    column: $table.database,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get useWindowsAuth => $composableBuilder(
    column: $table.useWindowsAuth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SqlServerConfigsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SqlServerConfigsTableTable> {
  $$SqlServerConfigsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get server =>
      $composableBuilder(column: $table.server, builder: (column) => column);

  GeneratedColumn<String> get database =>
      $composableBuilder(column: $table.database, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<int> get port =>
      $composableBuilder(column: $table.port, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<bool> get useWindowsAuth => $composableBuilder(
    column: $table.useWindowsAuth,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SqlServerConfigsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SqlServerConfigsTableTable,
          SqlServerConfigsTableData,
          $$SqlServerConfigsTableTableFilterComposer,
          $$SqlServerConfigsTableTableOrderingComposer,
          $$SqlServerConfigsTableTableAnnotationComposer,
          $$SqlServerConfigsTableTableCreateCompanionBuilder,
          $$SqlServerConfigsTableTableUpdateCompanionBuilder,
          (
            SqlServerConfigsTableData,
            BaseReferences<
              _$AppDatabase,
              $SqlServerConfigsTableTable,
              SqlServerConfigsTableData
            >,
          ),
          SqlServerConfigsTableData,
          PrefetchHooks Function()
        > {
  $$SqlServerConfigsTableTableTableManager(
    _$AppDatabase db,
    $SqlServerConfigsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SqlServerConfigsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SqlServerConfigsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SqlServerConfigsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> server = const Value.absent(),
                Value<String> database = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> useWindowsAuth = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SqlServerConfigsTableCompanion(
                id: id,
                name: name,
                server: server,
                database: database,
                username: username,
                password: password,
                port: port,
                enabled: enabled,
                useWindowsAuth: useWindowsAuth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String server,
                required String database,
                required String username,
                required String password,
                Value<int> port = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> useWindowsAuth = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SqlServerConfigsTableCompanion.insert(
                id: id,
                name: name,
                server: server,
                database: database,
                username: username,
                password: password,
                port: port,
                enabled: enabled,
                useWindowsAuth: useWindowsAuth,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $SqlServerConfigsTableTable,
                    SqlServerConfigsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SqlServerConfigsTableTable,
                    SqlServerConfigsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SqlServerConfigsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SqlServerConfigsTableTable,
      SqlServerConfigsTableData,
      $$SqlServerConfigsTableTableFilterComposer,
      $$SqlServerConfigsTableTableOrderingComposer,
      $$SqlServerConfigsTableTableAnnotationComposer,
      $$SqlServerConfigsTableTableCreateCompanionBuilder,
      $$SqlServerConfigsTableTableUpdateCompanionBuilder,
      (
        SqlServerConfigsTableData,
        BaseReferences<
          _$AppDatabase,
          $SqlServerConfigsTableTable,
          SqlServerConfigsTableData
        >,
      ),
      SqlServerConfigsTableData,
      PrefetchHooks Function()
    >;
typedef $$SybaseConfigsTableTableCreateCompanionBuilder =
    SybaseConfigsTableCompanion Function({
      required String id,
      required String name,
      required String serverName,
      required String databaseName,
      required String databaseFile,
      Value<int> port,
      required String username,
      required String password,
      Value<bool> enabled,
      Value<bool> isReplicationEnvironment,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SybaseConfigsTableTableUpdateCompanionBuilder =
    SybaseConfigsTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> serverName,
      Value<String> databaseName,
      Value<String> databaseFile,
      Value<int> port,
      Value<String> username,
      Value<String> password,
      Value<bool> enabled,
      Value<bool> isReplicationEnvironment,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SybaseConfigsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SybaseConfigsTableTable> {
  $$SybaseConfigsTableTableFilterComposer({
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

  ColumnFilters<String> get serverName => $composableBuilder(
    column: $table.serverName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get databaseName => $composableBuilder(
    column: $table.databaseName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get databaseFile => $composableBuilder(
    column: $table.databaseFile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReplicationEnvironment => $composableBuilder(
    column: $table.isReplicationEnvironment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SybaseConfigsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SybaseConfigsTableTable> {
  $$SybaseConfigsTableTableOrderingComposer({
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

  ColumnOrderings<String> get serverName => $composableBuilder(
    column: $table.serverName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get databaseName => $composableBuilder(
    column: $table.databaseName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get databaseFile => $composableBuilder(
    column: $table.databaseFile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReplicationEnvironment => $composableBuilder(
    column: $table.isReplicationEnvironment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SybaseConfigsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SybaseConfigsTableTable> {
  $$SybaseConfigsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get serverName => $composableBuilder(
    column: $table.serverName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get databaseName => $composableBuilder(
    column: $table.databaseName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get databaseFile => $composableBuilder(
    column: $table.databaseFile,
    builder: (column) => column,
  );

  GeneratedColumn<int> get port =>
      $composableBuilder(column: $table.port, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<bool> get isReplicationEnvironment => $composableBuilder(
    column: $table.isReplicationEnvironment,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SybaseConfigsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SybaseConfigsTableTable,
          SybaseConfigsTableData,
          $$SybaseConfigsTableTableFilterComposer,
          $$SybaseConfigsTableTableOrderingComposer,
          $$SybaseConfigsTableTableAnnotationComposer,
          $$SybaseConfigsTableTableCreateCompanionBuilder,
          $$SybaseConfigsTableTableUpdateCompanionBuilder,
          (
            SybaseConfigsTableData,
            BaseReferences<
              _$AppDatabase,
              $SybaseConfigsTableTable,
              SybaseConfigsTableData
            >,
          ),
          SybaseConfigsTableData,
          PrefetchHooks Function()
        > {
  $$SybaseConfigsTableTableTableManager(
    _$AppDatabase db,
    $SybaseConfigsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SybaseConfigsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SybaseConfigsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SybaseConfigsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> serverName = const Value.absent(),
                Value<String> databaseName = const Value.absent(),
                Value<String> databaseFile = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> isReplicationEnvironment = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SybaseConfigsTableCompanion(
                id: id,
                name: name,
                serverName: serverName,
                databaseName: databaseName,
                databaseFile: databaseFile,
                port: port,
                username: username,
                password: password,
                enabled: enabled,
                isReplicationEnvironment: isReplicationEnvironment,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String serverName,
                required String databaseName,
                required String databaseFile,
                Value<int> port = const Value.absent(),
                required String username,
                required String password,
                Value<bool> enabled = const Value.absent(),
                Value<bool> isReplicationEnvironment = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SybaseConfigsTableCompanion.insert(
                id: id,
                name: name,
                serverName: serverName,
                databaseName: databaseName,
                databaseFile: databaseFile,
                port: port,
                username: username,
                password: password,
                enabled: enabled,
                isReplicationEnvironment: isReplicationEnvironment,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SybaseConfigsTableTable, SybaseConfigsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $SybaseConfigsTableTable,
                    SybaseConfigsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SybaseConfigsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SybaseConfigsTableTable,
      SybaseConfigsTableData,
      $$SybaseConfigsTableTableFilterComposer,
      $$SybaseConfigsTableTableOrderingComposer,
      $$SybaseConfigsTableTableAnnotationComposer,
      $$SybaseConfigsTableTableCreateCompanionBuilder,
      $$SybaseConfigsTableTableUpdateCompanionBuilder,
      (
        SybaseConfigsTableData,
        BaseReferences<
          _$AppDatabase,
          $SybaseConfigsTableTable,
          SybaseConfigsTableData
        >,
      ),
      SybaseConfigsTableData,
      PrefetchHooks Function()
    >;
typedef $$PostgresConfigsTableTableCreateCompanionBuilder =
    PostgresConfigsTableCompanion Function({
      required String id,
      required String name,
      required String host,
      required String database,
      required String username,
      required String password,
      Value<int> port,
      Value<bool> enabled,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$PostgresConfigsTableTableUpdateCompanionBuilder =
    PostgresConfigsTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> host,
      Value<String> database,
      Value<String> username,
      Value<String> password,
      Value<int> port,
      Value<bool> enabled,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$PostgresConfigsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PostgresConfigsTableTable> {
  $$PostgresConfigsTableTableFilterComposer({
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

  ColumnFilters<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get database => $composableBuilder(
    column: $table.database,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PostgresConfigsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PostgresConfigsTableTable> {
  $$PostgresConfigsTableTableOrderingComposer({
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

  ColumnOrderings<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get database => $composableBuilder(
    column: $table.database,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PostgresConfigsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PostgresConfigsTableTable> {
  $$PostgresConfigsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get host =>
      $composableBuilder(column: $table.host, builder: (column) => column);

  GeneratedColumn<String> get database =>
      $composableBuilder(column: $table.database, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<int> get port =>
      $composableBuilder(column: $table.port, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PostgresConfigsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PostgresConfigsTableTable,
          PostgresConfigsTableData,
          $$PostgresConfigsTableTableFilterComposer,
          $$PostgresConfigsTableTableOrderingComposer,
          $$PostgresConfigsTableTableAnnotationComposer,
          $$PostgresConfigsTableTableCreateCompanionBuilder,
          $$PostgresConfigsTableTableUpdateCompanionBuilder,
          (
            PostgresConfigsTableData,
            BaseReferences<
              _$AppDatabase,
              $PostgresConfigsTableTable,
              PostgresConfigsTableData
            >,
          ),
          PostgresConfigsTableData,
          PrefetchHooks Function()
        > {
  $$PostgresConfigsTableTableTableManager(
    _$AppDatabase db,
    $PostgresConfigsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PostgresConfigsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PostgresConfigsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PostgresConfigsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> host = const Value.absent(),
                Value<String> database = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PostgresConfigsTableCompanion(
                id: id,
                name: name,
                host: host,
                database: database,
                username: username,
                password: password,
                port: port,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String host,
                required String database,
                required String username,
                required String password,
                Value<int> port = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PostgresConfigsTableCompanion.insert(
                id: id,
                name: name,
                host: host,
                database: database,
                username: username,
                password: password,
                port: port,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PostgresConfigsTableTable,
                    PostgresConfigsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PostgresConfigsTableTable,
                    PostgresConfigsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PostgresConfigsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PostgresConfigsTableTable,
      PostgresConfigsTableData,
      $$PostgresConfigsTableTableFilterComposer,
      $$PostgresConfigsTableTableOrderingComposer,
      $$PostgresConfigsTableTableAnnotationComposer,
      $$PostgresConfigsTableTableCreateCompanionBuilder,
      $$PostgresConfigsTableTableUpdateCompanionBuilder,
      (
        PostgresConfigsTableData,
        BaseReferences<
          _$AppDatabase,
          $PostgresConfigsTableTable,
          PostgresConfigsTableData
        >,
      ),
      PostgresConfigsTableData,
      PrefetchHooks Function()
    >;
typedef $$FirebirdConfigsTableTableCreateCompanionBuilder =
    FirebirdConfigsTableCompanion Function({
      required String id,
      required String name,
      required String host,
      Value<int> port,
      required String databaseFile,
      Value<String?> aliasName,
      Value<bool> useEmbedded,
      Value<String?> clientLibraryPath,
      Value<String> serverVersionHint,
      Value<String> serviceManagerMode,
      required String username,
      required String password,
      Value<String> cryptKey,
      Value<bool> enabled,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$FirebirdConfigsTableTableUpdateCompanionBuilder =
    FirebirdConfigsTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> host,
      Value<int> port,
      Value<String> databaseFile,
      Value<String?> aliasName,
      Value<bool> useEmbedded,
      Value<String?> clientLibraryPath,
      Value<String> serverVersionHint,
      Value<String> serviceManagerMode,
      Value<String> username,
      Value<String> password,
      Value<String> cryptKey,
      Value<bool> enabled,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$FirebirdConfigsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FirebirdConfigsTableTable> {
  $$FirebirdConfigsTableTableFilterComposer({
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

  ColumnFilters<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get databaseFile => $composableBuilder(
    column: $table.databaseFile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aliasName => $composableBuilder(
    column: $table.aliasName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get useEmbedded => $composableBuilder(
    column: $table.useEmbedded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientLibraryPath => $composableBuilder(
    column: $table.clientLibraryPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serverVersionHint => $composableBuilder(
    column: $table.serverVersionHint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serviceManagerMode => $composableBuilder(
    column: $table.serviceManagerMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cryptKey => $composableBuilder(
    column: $table.cryptKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FirebirdConfigsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FirebirdConfigsTableTable> {
  $$FirebirdConfigsTableTableOrderingComposer({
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

  ColumnOrderings<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get databaseFile => $composableBuilder(
    column: $table.databaseFile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aliasName => $composableBuilder(
    column: $table.aliasName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get useEmbedded => $composableBuilder(
    column: $table.useEmbedded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientLibraryPath => $composableBuilder(
    column: $table.clientLibraryPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverVersionHint => $composableBuilder(
    column: $table.serverVersionHint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serviceManagerMode => $composableBuilder(
    column: $table.serviceManagerMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cryptKey => $composableBuilder(
    column: $table.cryptKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FirebirdConfigsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FirebirdConfigsTableTable> {
  $$FirebirdConfigsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get host =>
      $composableBuilder(column: $table.host, builder: (column) => column);

  GeneratedColumn<int> get port =>
      $composableBuilder(column: $table.port, builder: (column) => column);

  GeneratedColumn<String> get databaseFile => $composableBuilder(
    column: $table.databaseFile,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aliasName =>
      $composableBuilder(column: $table.aliasName, builder: (column) => column);

  GeneratedColumn<bool> get useEmbedded => $composableBuilder(
    column: $table.useEmbedded,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientLibraryPath => $composableBuilder(
    column: $table.clientLibraryPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serverVersionHint => $composableBuilder(
    column: $table.serverVersionHint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serviceManagerMode => $composableBuilder(
    column: $table.serviceManagerMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<String> get cryptKey =>
      $composableBuilder(column: $table.cryptKey, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FirebirdConfigsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FirebirdConfigsTableTable,
          FirebirdConfigsTableData,
          $$FirebirdConfigsTableTableFilterComposer,
          $$FirebirdConfigsTableTableOrderingComposer,
          $$FirebirdConfigsTableTableAnnotationComposer,
          $$FirebirdConfigsTableTableCreateCompanionBuilder,
          $$FirebirdConfigsTableTableUpdateCompanionBuilder,
          (
            FirebirdConfigsTableData,
            BaseReferences<
              _$AppDatabase,
              $FirebirdConfigsTableTable,
              FirebirdConfigsTableData
            >,
          ),
          FirebirdConfigsTableData,
          PrefetchHooks Function()
        > {
  $$FirebirdConfigsTableTableTableManager(
    _$AppDatabase db,
    $FirebirdConfigsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FirebirdConfigsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FirebirdConfigsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FirebirdConfigsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> host = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<String> databaseFile = const Value.absent(),
                Value<String?> aliasName = const Value.absent(),
                Value<bool> useEmbedded = const Value.absent(),
                Value<String?> clientLibraryPath = const Value.absent(),
                Value<String> serverVersionHint = const Value.absent(),
                Value<String> serviceManagerMode = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<String> cryptKey = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FirebirdConfigsTableCompanion(
                id: id,
                name: name,
                host: host,
                port: port,
                databaseFile: databaseFile,
                aliasName: aliasName,
                useEmbedded: useEmbedded,
                clientLibraryPath: clientLibraryPath,
                serverVersionHint: serverVersionHint,
                serviceManagerMode: serviceManagerMode,
                username: username,
                password: password,
                cryptKey: cryptKey,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String host,
                Value<int> port = const Value.absent(),
                required String databaseFile,
                Value<String?> aliasName = const Value.absent(),
                Value<bool> useEmbedded = const Value.absent(),
                Value<String?> clientLibraryPath = const Value.absent(),
                Value<String> serverVersionHint = const Value.absent(),
                Value<String> serviceManagerMode = const Value.absent(),
                required String username,
                required String password,
                Value<String> cryptKey = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FirebirdConfigsTableCompanion.insert(
                id: id,
                name: name,
                host: host,
                port: port,
                databaseFile: databaseFile,
                aliasName: aliasName,
                useEmbedded: useEmbedded,
                clientLibraryPath: clientLibraryPath,
                serverVersionHint: serverVersionHint,
                serviceManagerMode: serviceManagerMode,
                username: username,
                password: password,
                cryptKey: cryptKey,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $FirebirdConfigsTableTable,
                    FirebirdConfigsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FirebirdConfigsTableTable,
                    FirebirdConfigsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FirebirdConfigsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FirebirdConfigsTableTable,
      FirebirdConfigsTableData,
      $$FirebirdConfigsTableTableFilterComposer,
      $$FirebirdConfigsTableTableOrderingComposer,
      $$FirebirdConfigsTableTableAnnotationComposer,
      $$FirebirdConfigsTableTableCreateCompanionBuilder,
      $$FirebirdConfigsTableTableUpdateCompanionBuilder,
      (
        FirebirdConfigsTableData,
        BaseReferences<
          _$AppDatabase,
          $FirebirdConfigsTableTable,
          FirebirdConfigsTableData
        >,
      ),
      FirebirdConfigsTableData,
      PrefetchHooks Function()
    >;
typedef $$BackupDestinationsTableTableCreateCompanionBuilder =
    BackupDestinationsTableCompanion Function({
      required String id,
      required String name,
      required String type,
      required String config,
      Value<bool> enabled,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$BackupDestinationsTableTableUpdateCompanionBuilder =
    BackupDestinationsTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> type,
      Value<String> config,
      Value<bool> enabled,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$BackupDestinationsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $BackupDestinationsTableTable,
          BackupDestinationsTableData
        > {
  $$BackupDestinationsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ScheduleDestinationsTableTable,
    List<ScheduleDestinationsTableData>
  >
  _scheduleDestinationsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.scheduleDestinationsTable,
        aliasName: 'backup_destinations_table__id__schedule_destinations_table__destination_id',
      );

  $$ScheduleDestinationsTableTableProcessedTableManager
  get scheduleDestinationsTableRefs {
    final manager = $$ScheduleDestinationsTableTableTableManager(
      $_db,
      $_db.scheduleDestinationsTable,
    ).filter((f) => f.destinationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _scheduleDestinationsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BackupDestinationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $BackupDestinationsTableTable> {
  $$BackupDestinationsTableTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get config => $composableBuilder(
    column: $table.config,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> scheduleDestinationsTableRefs(
    Expression<bool> Function($$ScheduleDestinationsTableTableFilterComposer f)
    f,
  ) {
    final $$ScheduleDestinationsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.scheduleDestinationsTable,
          getReferencedColumn: (t) => t.destinationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScheduleDestinationsTableTableFilterComposer(
                $db: $db,
                $table: $db.scheduleDestinationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$BackupDestinationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $BackupDestinationsTableTable> {
  $$BackupDestinationsTableTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get config => $composableBuilder(
    column: $table.config,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BackupDestinationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $BackupDestinationsTableTable> {
  $$BackupDestinationsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get config =>
      $composableBuilder(column: $table.config, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> scheduleDestinationsTableRefs<T extends Object>(
    Expression<T> Function($$ScheduleDestinationsTableTableAnnotationComposer a)
    f,
  ) {
    final $$ScheduleDestinationsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.scheduleDestinationsTable,
          getReferencedColumn: (t) => t.destinationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScheduleDestinationsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.scheduleDestinationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$BackupDestinationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BackupDestinationsTableTable,
          BackupDestinationsTableData,
          $$BackupDestinationsTableTableFilterComposer,
          $$BackupDestinationsTableTableOrderingComposer,
          $$BackupDestinationsTableTableAnnotationComposer,
          $$BackupDestinationsTableTableCreateCompanionBuilder,
          $$BackupDestinationsTableTableUpdateCompanionBuilder,
          (
            BackupDestinationsTableData,
            $$BackupDestinationsTableTableReferences,
          ),
          BackupDestinationsTableData,
          PrefetchHooks Function({bool scheduleDestinationsTableRefs})
        > {
  $$BackupDestinationsTableTableTableManager(
    _$AppDatabase db,
    $BackupDestinationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupDestinationsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$BackupDestinationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$BackupDestinationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> config = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BackupDestinationsTableCompanion(
                id: id,
                name: name,
                type: type,
                config: config,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String type,
                required String config,
                Value<bool> enabled = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => BackupDestinationsTableCompanion.insert(
                id: id,
                name: name,
                type: type,
                config: config,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $BackupDestinationsTableTable,
                    BackupDestinationsTableData
                  >(table),
                  $$BackupDestinationsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scheduleDestinationsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (scheduleDestinationsTableRefs) db.scheduleDestinationsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (scheduleDestinationsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      BackupDestinationsTableData,
                      $BackupDestinationsTableTable,
                      ScheduleDestinationsTableData,
                      $ScheduleDestinationsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$BackupDestinationsTableTableReferences
                          ._scheduleDestinationsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$BackupDestinationsTableTableReferences(
                            db,
                            table,
                            p0,
                          ).scheduleDestinationsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'destination_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$BackupDestinationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BackupDestinationsTableTable,
      BackupDestinationsTableData,
      $$BackupDestinationsTableTableFilterComposer,
      $$BackupDestinationsTableTableOrderingComposer,
      $$BackupDestinationsTableTableAnnotationComposer,
      $$BackupDestinationsTableTableCreateCompanionBuilder,
      $$BackupDestinationsTableTableUpdateCompanionBuilder,
      (BackupDestinationsTableData, $$BackupDestinationsTableTableReferences),
      BackupDestinationsTableData,
      PrefetchHooks Function({bool scheduleDestinationsTableRefs})
    >;
typedef $$SchedulesTableTableCreateCompanionBuilder =
    SchedulesTableCompanion Function({
      required String id,
      required String name,
      required String databaseConfigId,
      required String databaseType,
      required String scheduleType,
      required String scheduleConfig,
      required String destinationIds,
      Value<String> backupFolder,
      Value<String> backupType,
      Value<bool> truncateLog,
      Value<bool> compressBackup,
      Value<String> compressionFormat,
      Value<bool> enabled,
      Value<bool> enableChecksum,
      Value<bool> verifyAfterBackup,
      Value<String?> postBackupScript,
      Value<DateTime?> lastRunAt,
      Value<DateTime?> nextRunAt,
      Value<int> backupTimeoutSeconds,
      Value<int> verifyTimeoutSeconds,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SchedulesTableTableUpdateCompanionBuilder =
    SchedulesTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> databaseConfigId,
      Value<String> databaseType,
      Value<String> scheduleType,
      Value<String> scheduleConfig,
      Value<String> destinationIds,
      Value<String> backupFolder,
      Value<String> backupType,
      Value<bool> truncateLog,
      Value<bool> compressBackup,
      Value<String> compressionFormat,
      Value<bool> enabled,
      Value<bool> enableChecksum,
      Value<bool> verifyAfterBackup,
      Value<String?> postBackupScript,
      Value<DateTime?> lastRunAt,
      Value<DateTime?> nextRunAt,
      Value<int> backupTimeoutSeconds,
      Value<int> verifyTimeoutSeconds,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$SchedulesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SchedulesTableTable,
          SchedulesTableData
        > {
  $$SchedulesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ScheduleDestinationsTableTable,
    List<ScheduleDestinationsTableData>
  >
  _scheduleDestinationsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.scheduleDestinationsTable,
        aliasName:
            'schedules_table__id__schedule_destinations_table__schedule_id',
      );

  $$ScheduleDestinationsTableTableProcessedTableManager
  get scheduleDestinationsTableRefs {
    final manager = $$ScheduleDestinationsTableTableTableManager(
      $_db,
      $_db.scheduleDestinationsTable,
    ).filter((f) => f.scheduleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _scheduleDestinationsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SchedulesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SchedulesTableTable> {
  $$SchedulesTableTableFilterComposer({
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

  ColumnFilters<String> get databaseConfigId => $composableBuilder(
    column: $table.databaseConfigId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get databaseType => $composableBuilder(
    column: $table.databaseType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleConfig => $composableBuilder(
    column: $table.scheduleConfig,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationIds => $composableBuilder(
    column: $table.destinationIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupFolder => $composableBuilder(
    column: $table.backupFolder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupType => $composableBuilder(
    column: $table.backupType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get truncateLog => $composableBuilder(
    column: $table.truncateLog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get compressBackup => $composableBuilder(
    column: $table.compressBackup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get compressionFormat => $composableBuilder(
    column: $table.compressionFormat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enableChecksum => $composableBuilder(
    column: $table.enableChecksum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get verifyAfterBackup => $composableBuilder(
    column: $table.verifyAfterBackup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get postBackupScript => $composableBuilder(
    column: $table.postBackupScript,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastRunAt => $composableBuilder(
    column: $table.lastRunAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextRunAt => $composableBuilder(
    column: $table.nextRunAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get backupTimeoutSeconds => $composableBuilder(
    column: $table.backupTimeoutSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get verifyTimeoutSeconds => $composableBuilder(
    column: $table.verifyTimeoutSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> scheduleDestinationsTableRefs(
    Expression<bool> Function($$ScheduleDestinationsTableTableFilterComposer f)
    f,
  ) {
    final $$ScheduleDestinationsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.scheduleDestinationsTable,
          getReferencedColumn: (t) => t.scheduleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScheduleDestinationsTableTableFilterComposer(
                $db: $db,
                $table: $db.scheduleDestinationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SchedulesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SchedulesTableTable> {
  $$SchedulesTableTableOrderingComposer({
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

  ColumnOrderings<String> get databaseConfigId => $composableBuilder(
    column: $table.databaseConfigId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get databaseType => $composableBuilder(
    column: $table.databaseType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleConfig => $composableBuilder(
    column: $table.scheduleConfig,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationIds => $composableBuilder(
    column: $table.destinationIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupFolder => $composableBuilder(
    column: $table.backupFolder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupType => $composableBuilder(
    column: $table.backupType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get truncateLog => $composableBuilder(
    column: $table.truncateLog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get compressBackup => $composableBuilder(
    column: $table.compressBackup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get compressionFormat => $composableBuilder(
    column: $table.compressionFormat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enableChecksum => $composableBuilder(
    column: $table.enableChecksum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get verifyAfterBackup => $composableBuilder(
    column: $table.verifyAfterBackup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get postBackupScript => $composableBuilder(
    column: $table.postBackupScript,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastRunAt => $composableBuilder(
    column: $table.lastRunAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextRunAt => $composableBuilder(
    column: $table.nextRunAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get backupTimeoutSeconds => $composableBuilder(
    column: $table.backupTimeoutSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get verifyTimeoutSeconds => $composableBuilder(
    column: $table.verifyTimeoutSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SchedulesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SchedulesTableTable> {
  $$SchedulesTableTableAnnotationComposer({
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

  GeneratedColumn<String> get databaseConfigId => $composableBuilder(
    column: $table.databaseConfigId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get databaseType => $composableBuilder(
    column: $table.databaseType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleConfig => $composableBuilder(
    column: $table.scheduleConfig,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationIds => $composableBuilder(
    column: $table.destinationIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backupFolder => $composableBuilder(
    column: $table.backupFolder,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backupType => $composableBuilder(
    column: $table.backupType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get truncateLog => $composableBuilder(
    column: $table.truncateLog,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get compressBackup => $composableBuilder(
    column: $table.compressBackup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get compressionFormat => $composableBuilder(
    column: $table.compressionFormat,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<bool> get enableChecksum => $composableBuilder(
    column: $table.enableChecksum,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get verifyAfterBackup => $composableBuilder(
    column: $table.verifyAfterBackup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get postBackupScript => $composableBuilder(
    column: $table.postBackupScript,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastRunAt =>
      $composableBuilder(column: $table.lastRunAt, builder: (column) => column);

  GeneratedColumn<DateTime> get nextRunAt =>
      $composableBuilder(column: $table.nextRunAt, builder: (column) => column);

  GeneratedColumn<int> get backupTimeoutSeconds => $composableBuilder(
    column: $table.backupTimeoutSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get verifyTimeoutSeconds => $composableBuilder(
    column: $table.verifyTimeoutSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> scheduleDestinationsTableRefs<T extends Object>(
    Expression<T> Function($$ScheduleDestinationsTableTableAnnotationComposer a)
    f,
  ) {
    final $$ScheduleDestinationsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.scheduleDestinationsTable,
          getReferencedColumn: (t) => t.scheduleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScheduleDestinationsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.scheduleDestinationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SchedulesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SchedulesTableTable,
          SchedulesTableData,
          $$SchedulesTableTableFilterComposer,
          $$SchedulesTableTableOrderingComposer,
          $$SchedulesTableTableAnnotationComposer,
          $$SchedulesTableTableCreateCompanionBuilder,
          $$SchedulesTableTableUpdateCompanionBuilder,
          (SchedulesTableData, $$SchedulesTableTableReferences),
          SchedulesTableData,
          PrefetchHooks Function({bool scheduleDestinationsTableRefs})
        > {
  $$SchedulesTableTableTableManager(
    _$AppDatabase db,
    $SchedulesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SchedulesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SchedulesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SchedulesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> databaseConfigId = const Value.absent(),
                Value<String> databaseType = const Value.absent(),
                Value<String> scheduleType = const Value.absent(),
                Value<String> scheduleConfig = const Value.absent(),
                Value<String> destinationIds = const Value.absent(),
                Value<String> backupFolder = const Value.absent(),
                Value<String> backupType = const Value.absent(),
                Value<bool> truncateLog = const Value.absent(),
                Value<bool> compressBackup = const Value.absent(),
                Value<String> compressionFormat = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> enableChecksum = const Value.absent(),
                Value<bool> verifyAfterBackup = const Value.absent(),
                Value<String?> postBackupScript = const Value.absent(),
                Value<DateTime?> lastRunAt = const Value.absent(),
                Value<DateTime?> nextRunAt = const Value.absent(),
                Value<int> backupTimeoutSeconds = const Value.absent(),
                Value<int> verifyTimeoutSeconds = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SchedulesTableCompanion(
                id: id,
                name: name,
                databaseConfigId: databaseConfigId,
                databaseType: databaseType,
                scheduleType: scheduleType,
                scheduleConfig: scheduleConfig,
                destinationIds: destinationIds,
                backupFolder: backupFolder,
                backupType: backupType,
                truncateLog: truncateLog,
                compressBackup: compressBackup,
                compressionFormat: compressionFormat,
                enabled: enabled,
                enableChecksum: enableChecksum,
                verifyAfterBackup: verifyAfterBackup,
                postBackupScript: postBackupScript,
                lastRunAt: lastRunAt,
                nextRunAt: nextRunAt,
                backupTimeoutSeconds: backupTimeoutSeconds,
                verifyTimeoutSeconds: verifyTimeoutSeconds,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String databaseConfigId,
                required String databaseType,
                required String scheduleType,
                required String scheduleConfig,
                required String destinationIds,
                Value<String> backupFolder = const Value.absent(),
                Value<String> backupType = const Value.absent(),
                Value<bool> truncateLog = const Value.absent(),
                Value<bool> compressBackup = const Value.absent(),
                Value<String> compressionFormat = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> enableChecksum = const Value.absent(),
                Value<bool> verifyAfterBackup = const Value.absent(),
                Value<String?> postBackupScript = const Value.absent(),
                Value<DateTime?> lastRunAt = const Value.absent(),
                Value<DateTime?> nextRunAt = const Value.absent(),
                Value<int> backupTimeoutSeconds = const Value.absent(),
                Value<int> verifyTimeoutSeconds = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SchedulesTableCompanion.insert(
                id: id,
                name: name,
                databaseConfigId: databaseConfigId,
                databaseType: databaseType,
                scheduleType: scheduleType,
                scheduleConfig: scheduleConfig,
                destinationIds: destinationIds,
                backupFolder: backupFolder,
                backupType: backupType,
                truncateLog: truncateLog,
                compressBackup: compressBackup,
                compressionFormat: compressionFormat,
                enabled: enabled,
                enableChecksum: enableChecksum,
                verifyAfterBackup: verifyAfterBackup,
                postBackupScript: postBackupScript,
                lastRunAt: lastRunAt,
                nextRunAt: nextRunAt,
                backupTimeoutSeconds: backupTimeoutSeconds,
                verifyTimeoutSeconds: verifyTimeoutSeconds,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SchedulesTableTable, SchedulesTableData>(table),
                  $$SchedulesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scheduleDestinationsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (scheduleDestinationsTableRefs) db.scheduleDestinationsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (scheduleDestinationsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      SchedulesTableData,
                      $SchedulesTableTable,
                      ScheduleDestinationsTableData,
                      $ScheduleDestinationsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$SchedulesTableTableReferences
                          ._scheduleDestinationsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SchedulesTableTableReferences(
                            db,
                            table,
                            p0,
                          ).scheduleDestinationsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'schedule_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SchedulesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SchedulesTableTable,
      SchedulesTableData,
      $$SchedulesTableTableFilterComposer,
      $$SchedulesTableTableOrderingComposer,
      $$SchedulesTableTableAnnotationComposer,
      $$SchedulesTableTableCreateCompanionBuilder,
      $$SchedulesTableTableUpdateCompanionBuilder,
      (SchedulesTableData, $$SchedulesTableTableReferences),
      SchedulesTableData,
      PrefetchHooks Function({bool scheduleDestinationsTableRefs})
    >;
typedef $$ScheduleDestinationsTableTableCreateCompanionBuilder =
    ScheduleDestinationsTableCompanion Function({
      required String id,
      required String scheduleId,
      required String destinationId,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ScheduleDestinationsTableTableUpdateCompanionBuilder =
    ScheduleDestinationsTableCompanion Function({
      Value<String> id,
      Value<String> scheduleId,
      Value<String> destinationId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ScheduleDestinationsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ScheduleDestinationsTableTable,
          ScheduleDestinationsTableData
        > {
  $$ScheduleDestinationsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SchedulesTableTable _scheduleIdTable(_$AppDatabase db) =>
      db.schedulesTable.createAlias(
        'schedule_destinations_table__schedule_id__schedules_table__id',
      );

  $$SchedulesTableTableProcessedTableManager get scheduleId {
    final $_column = $_itemColumn<String>('schedule_id')!;

    final manager = $$SchedulesTableTableTableManager(
      $_db,
      $_db.schedulesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scheduleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BackupDestinationsTableTable _destinationIdTable(_$AppDatabase db) =>
      db.backupDestinationsTable.createAlias(
        'schedule_destinations_table__destination_id__backup_destinations_table__id',
      );

  $$BackupDestinationsTableTableProcessedTableManager get destinationId {
    final $_column = $_itemColumn<String>('destination_id')!;

    final manager = $$BackupDestinationsTableTableTableManager(
      $_db,
      $_db.backupDestinationsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_destinationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScheduleDestinationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ScheduleDestinationsTableTable> {
  $$ScheduleDestinationsTableTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SchedulesTableTableFilterComposer get scheduleId {
    final $$SchedulesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableFilterComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BackupDestinationsTableTableFilterComposer get destinationId {
    final $$BackupDestinationsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.destinationId,
          referencedTable: $db.backupDestinationsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BackupDestinationsTableTableFilterComposer(
                $db: $db,
                $table: $db.backupDestinationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ScheduleDestinationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ScheduleDestinationsTableTable> {
  $$ScheduleDestinationsTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SchedulesTableTableOrderingComposer get scheduleId {
    final $$SchedulesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableOrderingComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BackupDestinationsTableTableOrderingComposer get destinationId {
    final $$BackupDestinationsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.destinationId,
          referencedTable: $db.backupDestinationsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BackupDestinationsTableTableOrderingComposer(
                $db: $db,
                $table: $db.backupDestinationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ScheduleDestinationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScheduleDestinationsTableTable> {
  $$ScheduleDestinationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SchedulesTableTableAnnotationComposer get scheduleId {
    final $$SchedulesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scheduleId,
      referencedTable: $db.schedulesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.schedulesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BackupDestinationsTableTableAnnotationComposer get destinationId {
    final $$BackupDestinationsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.destinationId,
          referencedTable: $db.backupDestinationsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BackupDestinationsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.backupDestinationsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ScheduleDestinationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScheduleDestinationsTableTable,
          ScheduleDestinationsTableData,
          $$ScheduleDestinationsTableTableFilterComposer,
          $$ScheduleDestinationsTableTableOrderingComposer,
          $$ScheduleDestinationsTableTableAnnotationComposer,
          $$ScheduleDestinationsTableTableCreateCompanionBuilder,
          $$ScheduleDestinationsTableTableUpdateCompanionBuilder,
          (
            ScheduleDestinationsTableData,
            $$ScheduleDestinationsTableTableReferences,
          ),
          ScheduleDestinationsTableData,
          PrefetchHooks Function({bool scheduleId, bool destinationId})
        > {
  $$ScheduleDestinationsTableTableTableManager(
    _$AppDatabase db,
    $ScheduleDestinationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScheduleDestinationsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ScheduleDestinationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ScheduleDestinationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> scheduleId = const Value.absent(),
                Value<String> destinationId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScheduleDestinationsTableCompanion(
                id: id,
                scheduleId: scheduleId,
                destinationId: destinationId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String scheduleId,
                required String destinationId,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ScheduleDestinationsTableCompanion.insert(
                id: id,
                scheduleId: scheduleId,
                destinationId: destinationId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ScheduleDestinationsTableTable,
                    ScheduleDestinationsTableData
                  >(table),
                  $$ScheduleDestinationsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scheduleId = false, destinationId = false}) {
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
                    if (scheduleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.scheduleId,
                        referencedTable:
                            $$ScheduleDestinationsTableTableReferences
                                ._scheduleIdTable(db),
                        referencedColumn:
                            $$ScheduleDestinationsTableTableReferences
                                ._scheduleIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (destinationId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.destinationId,
                        referencedTable:
                            $$ScheduleDestinationsTableTableReferences
                                ._destinationIdTable(db),
                        referencedColumn:
                            $$ScheduleDestinationsTableTableReferences
                                ._destinationIdTable(db)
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

typedef $$ScheduleDestinationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScheduleDestinationsTableTable,
      ScheduleDestinationsTableData,
      $$ScheduleDestinationsTableTableFilterComposer,
      $$ScheduleDestinationsTableTableOrderingComposer,
      $$ScheduleDestinationsTableTableAnnotationComposer,
      $$ScheduleDestinationsTableTableCreateCompanionBuilder,
      $$ScheduleDestinationsTableTableUpdateCompanionBuilder,
      (
        ScheduleDestinationsTableData,
        $$ScheduleDestinationsTableTableReferences,
      ),
      ScheduleDestinationsTableData,
      PrefetchHooks Function({bool scheduleId, bool destinationId})
    >;
typedef $$BackupHistoryTableTableCreateCompanionBuilder =
    BackupHistoryTableCompanion Function({
      required String id,
      Value<String?> runId,
      Value<String?> scheduleId,
      required String databaseName,
      Value<DateTime?> lastProgressAt,
      required String databaseType,
      required String backupPath,
      required int fileSize,
      Value<String> backupType,
      required String status,
      Value<String?> errorMessage,
      required DateTime startedAt,
      Value<DateTime?> finishedAt,
      Value<int?> durationSeconds,
      Value<String?> metrics,
      Value<int> rowid,
    });
typedef $$BackupHistoryTableTableUpdateCompanionBuilder =
    BackupHistoryTableCompanion Function({
      Value<String> id,
      Value<String?> runId,
      Value<String?> scheduleId,
      Value<String> databaseName,
      Value<DateTime?> lastProgressAt,
      Value<String> databaseType,
      Value<String> backupPath,
      Value<int> fileSize,
      Value<String> backupType,
      Value<String> status,
      Value<String?> errorMessage,
      Value<DateTime> startedAt,
      Value<DateTime?> finishedAt,
      Value<int?> durationSeconds,
      Value<String?> metrics,
      Value<int> rowid,
    });

class $$BackupHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $BackupHistoryTableTable> {
  $$BackupHistoryTableTableFilterComposer({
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

  ColumnFilters<String> get runId => $composableBuilder(
    column: $table.runId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get databaseName => $composableBuilder(
    column: $table.databaseName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastProgressAt => $composableBuilder(
    column: $table.lastProgressAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get databaseType => $composableBuilder(
    column: $table.databaseType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupPath => $composableBuilder(
    column: $table.backupPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupType => $composableBuilder(
    column: $table.backupType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metrics => $composableBuilder(
    column: $table.metrics,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BackupHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $BackupHistoryTableTable> {
  $$BackupHistoryTableTableOrderingComposer({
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

  ColumnOrderings<String> get runId => $composableBuilder(
    column: $table.runId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get databaseName => $composableBuilder(
    column: $table.databaseName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastProgressAt => $composableBuilder(
    column: $table.lastProgressAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get databaseType => $composableBuilder(
    column: $table.databaseType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupPath => $composableBuilder(
    column: $table.backupPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupType => $composableBuilder(
    column: $table.backupType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metrics => $composableBuilder(
    column: $table.metrics,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BackupHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $BackupHistoryTableTable> {
  $$BackupHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get runId =>
      $composableBuilder(column: $table.runId, builder: (column) => column);

  GeneratedColumn<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get databaseName => $composableBuilder(
    column: $table.databaseName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastProgressAt => $composableBuilder(
    column: $table.lastProgressAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get databaseType => $composableBuilder(
    column: $table.databaseType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backupPath => $composableBuilder(
    column: $table.backupPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fileSize =>
      $composableBuilder(column: $table.fileSize, builder: (column) => column);

  GeneratedColumn<String> get backupType => $composableBuilder(
    column: $table.backupType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get metrics =>
      $composableBuilder(column: $table.metrics, builder: (column) => column);
}

class $$BackupHistoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BackupHistoryTableTable,
          BackupHistoryTableData,
          $$BackupHistoryTableTableFilterComposer,
          $$BackupHistoryTableTableOrderingComposer,
          $$BackupHistoryTableTableAnnotationComposer,
          $$BackupHistoryTableTableCreateCompanionBuilder,
          $$BackupHistoryTableTableUpdateCompanionBuilder,
          (
            BackupHistoryTableData,
            BaseReferences<
              _$AppDatabase,
              $BackupHistoryTableTable,
              BackupHistoryTableData
            >,
          ),
          BackupHistoryTableData,
          PrefetchHooks Function()
        > {
  $$BackupHistoryTableTableTableManager(
    _$AppDatabase db,
    $BackupHistoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupHistoryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackupHistoryTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BackupHistoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> runId = const Value.absent(),
                Value<String?> scheduleId = const Value.absent(),
                Value<String> databaseName = const Value.absent(),
                Value<DateTime?> lastProgressAt = const Value.absent(),
                Value<String> databaseType = const Value.absent(),
                Value<String> backupPath = const Value.absent(),
                Value<int> fileSize = const Value.absent(),
                Value<String> backupType = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<String?> metrics = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BackupHistoryTableCompanion(
                id: id,
                runId: runId,
                scheduleId: scheduleId,
                databaseName: databaseName,
                lastProgressAt: lastProgressAt,
                databaseType: databaseType,
                backupPath: backupPath,
                fileSize: fileSize,
                backupType: backupType,
                status: status,
                errorMessage: errorMessage,
                startedAt: startedAt,
                finishedAt: finishedAt,
                durationSeconds: durationSeconds,
                metrics: metrics,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> runId = const Value.absent(),
                Value<String?> scheduleId = const Value.absent(),
                required String databaseName,
                Value<DateTime?> lastProgressAt = const Value.absent(),
                required String databaseType,
                required String backupPath,
                required int fileSize,
                Value<String> backupType = const Value.absent(),
                required String status,
                Value<String?> errorMessage = const Value.absent(),
                required DateTime startedAt,
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<String?> metrics = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BackupHistoryTableCompanion.insert(
                id: id,
                runId: runId,
                scheduleId: scheduleId,
                databaseName: databaseName,
                lastProgressAt: lastProgressAt,
                databaseType: databaseType,
                backupPath: backupPath,
                fileSize: fileSize,
                backupType: backupType,
                status: status,
                errorMessage: errorMessage,
                startedAt: startedAt,
                finishedAt: finishedAt,
                durationSeconds: durationSeconds,
                metrics: metrics,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BackupHistoryTableTable, BackupHistoryTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $BackupHistoryTableTable,
                    BackupHistoryTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackupHistoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BackupHistoryTableTable,
      BackupHistoryTableData,
      $$BackupHistoryTableTableFilterComposer,
      $$BackupHistoryTableTableOrderingComposer,
      $$BackupHistoryTableTableAnnotationComposer,
      $$BackupHistoryTableTableCreateCompanionBuilder,
      $$BackupHistoryTableTableUpdateCompanionBuilder,
      (
        BackupHistoryTableData,
        BaseReferences<
          _$AppDatabase,
          $BackupHistoryTableTable,
          BackupHistoryTableData
        >,
      ),
      BackupHistoryTableData,
      PrefetchHooks Function()
    >;
typedef $$BackupLogsTableTableCreateCompanionBuilder =
    BackupLogsTableCompanion Function({
      required String id,
      Value<String?> backupHistoryId,
      required String level,
      required String category,
      required String message,
      Value<String?> details,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$BackupLogsTableTableUpdateCompanionBuilder =
    BackupLogsTableCompanion Function({
      Value<String> id,
      Value<String?> backupHistoryId,
      Value<String> level,
      Value<String> category,
      Value<String> message,
      Value<String?> details,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$BackupLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $BackupLogsTableTable> {
  $$BackupLogsTableTableFilterComposer({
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

  ColumnFilters<String> get backupHistoryId => $composableBuilder(
    column: $table.backupHistoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BackupLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $BackupLogsTableTable> {
  $$BackupLogsTableTableOrderingComposer({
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

  ColumnOrderings<String> get backupHistoryId => $composableBuilder(
    column: $table.backupHistoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BackupLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $BackupLogsTableTable> {
  $$BackupLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get backupHistoryId => $composableBuilder(
    column: $table.backupHistoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BackupLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BackupLogsTableTable,
          BackupLogsTableData,
          $$BackupLogsTableTableFilterComposer,
          $$BackupLogsTableTableOrderingComposer,
          $$BackupLogsTableTableAnnotationComposer,
          $$BackupLogsTableTableCreateCompanionBuilder,
          $$BackupLogsTableTableUpdateCompanionBuilder,
          (
            BackupLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $BackupLogsTableTable,
              BackupLogsTableData
            >,
          ),
          BackupLogsTableData,
          PrefetchHooks Function()
        > {
  $$BackupLogsTableTableTableManager(
    _$AppDatabase db,
    $BackupLogsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackupLogsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BackupLogsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> backupHistoryId = const Value.absent(),
                Value<String> level = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<String?> details = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BackupLogsTableCompanion(
                id: id,
                backupHistoryId: backupHistoryId,
                level: level,
                category: category,
                message: message,
                details: details,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> backupHistoryId = const Value.absent(),
                required String level,
                required String category,
                required String message,
                Value<String?> details = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => BackupLogsTableCompanion.insert(
                id: id,
                backupHistoryId: backupHistoryId,
                level: level,
                category: category,
                message: message,
                details: details,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BackupLogsTableTable, BackupLogsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $BackupLogsTableTable,
                    BackupLogsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackupLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BackupLogsTableTable,
      BackupLogsTableData,
      $$BackupLogsTableTableFilterComposer,
      $$BackupLogsTableTableOrderingComposer,
      $$BackupLogsTableTableAnnotationComposer,
      $$BackupLogsTableTableCreateCompanionBuilder,
      $$BackupLogsTableTableUpdateCompanionBuilder,
      (
        BackupLogsTableData,
        BaseReferences<
          _$AppDatabase,
          $BackupLogsTableTable,
          BackupLogsTableData
        >,
      ),
      BackupLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$EmailConfigsTableTableCreateCompanionBuilder =
    EmailConfigsTableCompanion Function({
      required String id,
      Value<String> configName,
      Value<String> senderName,
      Value<String> fromEmail,
      Value<String> fromName,
      Value<String> smtpServer,
      Value<int> smtpPort,
      Value<String> username,
      Value<String> password,
      Value<String> smtpPasswordKey,
      Value<bool> useSsl,
      Value<String> authMode,
      Value<String?> oauthProvider,
      Value<String?> oauthAccountEmail,
      Value<String?> oauthTokenKey,
      Value<DateTime?> oauthConnectedAt,
      Value<String> recipients,
      Value<bool> notifyOnSuccess,
      Value<bool> notifyOnError,
      Value<bool> notifyOnWarning,
      Value<bool> attachLog,
      Value<bool> enabled,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$EmailConfigsTableTableUpdateCompanionBuilder =
    EmailConfigsTableCompanion Function({
      Value<String> id,
      Value<String> configName,
      Value<String> senderName,
      Value<String> fromEmail,
      Value<String> fromName,
      Value<String> smtpServer,
      Value<int> smtpPort,
      Value<String> username,
      Value<String> password,
      Value<String> smtpPasswordKey,
      Value<bool> useSsl,
      Value<String> authMode,
      Value<String?> oauthProvider,
      Value<String?> oauthAccountEmail,
      Value<String?> oauthTokenKey,
      Value<DateTime?> oauthConnectedAt,
      Value<String> recipients,
      Value<bool> notifyOnSuccess,
      Value<bool> notifyOnError,
      Value<bool> notifyOnWarning,
      Value<bool> attachLog,
      Value<bool> enabled,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$EmailConfigsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EmailConfigsTableTable,
          EmailConfigsTableData
        > {
  $$EmailConfigsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $EmailNotificationTargetsTableTable,
    List<EmailNotificationTargetsTableData>
  >
  _emailNotificationTargetsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.emailNotificationTargetsTable,
        aliasName: 'email_configs_table__id__email_notification_targets_table__email_config_id',
      );

  $$EmailNotificationTargetsTableTableProcessedTableManager
  get emailNotificationTargetsTableRefs {
    final manager = $$EmailNotificationTargetsTableTableTableManager(
      $_db,
      $_db.emailNotificationTargetsTable,
    ).filter((f) => f.emailConfigId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _emailNotificationTargetsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EmailConfigsTableTableFilterComposer
    extends Composer<_$AppDatabase, $EmailConfigsTableTable> {
  $$EmailConfigsTableTableFilterComposer({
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

  ColumnFilters<String> get configName => $composableBuilder(
    column: $table.configName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get senderName => $composableBuilder(
    column: $table.senderName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromEmail => $composableBuilder(
    column: $table.fromEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get smtpServer => $composableBuilder(
    column: $table.smtpServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get smtpPort => $composableBuilder(
    column: $table.smtpPort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get smtpPasswordKey => $composableBuilder(
    column: $table.smtpPasswordKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get useSsl => $composableBuilder(
    column: $table.useSsl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authMode => $composableBuilder(
    column: $table.authMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oauthProvider => $composableBuilder(
    column: $table.oauthProvider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oauthAccountEmail => $composableBuilder(
    column: $table.oauthAccountEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oauthTokenKey => $composableBuilder(
    column: $table.oauthTokenKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get oauthConnectedAt => $composableBuilder(
    column: $table.oauthConnectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipients => $composableBuilder(
    column: $table.recipients,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnSuccess => $composableBuilder(
    column: $table.notifyOnSuccess,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnError => $composableBuilder(
    column: $table.notifyOnError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnWarning => $composableBuilder(
    column: $table.notifyOnWarning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get attachLog => $composableBuilder(
    column: $table.attachLog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> emailNotificationTargetsTableRefs(
    Expression<bool> Function(
      $$EmailNotificationTargetsTableTableFilterComposer f,
    )
    f,
  ) {
    final $$EmailNotificationTargetsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.emailNotificationTargetsTable,
          getReferencedColumn: (t) => t.emailConfigId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EmailNotificationTargetsTableTableFilterComposer(
                $db: $db,
                $table: $db.emailNotificationTargetsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$EmailConfigsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EmailConfigsTableTable> {
  $$EmailConfigsTableTableOrderingComposer({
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

  ColumnOrderings<String> get configName => $composableBuilder(
    column: $table.configName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get senderName => $composableBuilder(
    column: $table.senderName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromEmail => $composableBuilder(
    column: $table.fromEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get smtpServer => $composableBuilder(
    column: $table.smtpServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get smtpPort => $composableBuilder(
    column: $table.smtpPort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get smtpPasswordKey => $composableBuilder(
    column: $table.smtpPasswordKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get useSsl => $composableBuilder(
    column: $table.useSsl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authMode => $composableBuilder(
    column: $table.authMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oauthProvider => $composableBuilder(
    column: $table.oauthProvider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oauthAccountEmail => $composableBuilder(
    column: $table.oauthAccountEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oauthTokenKey => $composableBuilder(
    column: $table.oauthTokenKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get oauthConnectedAt => $composableBuilder(
    column: $table.oauthConnectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipients => $composableBuilder(
    column: $table.recipients,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnSuccess => $composableBuilder(
    column: $table.notifyOnSuccess,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnError => $composableBuilder(
    column: $table.notifyOnError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnWarning => $composableBuilder(
    column: $table.notifyOnWarning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get attachLog => $composableBuilder(
    column: $table.attachLog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmailConfigsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmailConfigsTableTable> {
  $$EmailConfigsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get configName => $composableBuilder(
    column: $table.configName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get senderName => $composableBuilder(
    column: $table.senderName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fromEmail =>
      $composableBuilder(column: $table.fromEmail, builder: (column) => column);

  GeneratedColumn<String> get fromName =>
      $composableBuilder(column: $table.fromName, builder: (column) => column);

  GeneratedColumn<String> get smtpServer => $composableBuilder(
    column: $table.smtpServer,
    builder: (column) => column,
  );

  GeneratedColumn<int> get smtpPort =>
      $composableBuilder(column: $table.smtpPort, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<String> get smtpPasswordKey => $composableBuilder(
    column: $table.smtpPasswordKey,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get useSsl =>
      $composableBuilder(column: $table.useSsl, builder: (column) => column);

  GeneratedColumn<String> get authMode =>
      $composableBuilder(column: $table.authMode, builder: (column) => column);

  GeneratedColumn<String> get oauthProvider => $composableBuilder(
    column: $table.oauthProvider,
    builder: (column) => column,
  );

  GeneratedColumn<String> get oauthAccountEmail => $composableBuilder(
    column: $table.oauthAccountEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get oauthTokenKey => $composableBuilder(
    column: $table.oauthTokenKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get oauthConnectedAt => $composableBuilder(
    column: $table.oauthConnectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recipients => $composableBuilder(
    column: $table.recipients,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOnSuccess => $composableBuilder(
    column: $table.notifyOnSuccess,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOnError => $composableBuilder(
    column: $table.notifyOnError,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOnWarning => $composableBuilder(
    column: $table.notifyOnWarning,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get attachLog =>
      $composableBuilder(column: $table.attachLog, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> emailNotificationTargetsTableRefs<T extends Object>(
    Expression<T> Function(
      $$EmailNotificationTargetsTableTableAnnotationComposer a,
    )
    f,
  ) {
    final $$EmailNotificationTargetsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.emailNotificationTargetsTable,
          getReferencedColumn: (t) => t.emailConfigId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EmailNotificationTargetsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.emailNotificationTargetsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$EmailConfigsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmailConfigsTableTable,
          EmailConfigsTableData,
          $$EmailConfigsTableTableFilterComposer,
          $$EmailConfigsTableTableOrderingComposer,
          $$EmailConfigsTableTableAnnotationComposer,
          $$EmailConfigsTableTableCreateCompanionBuilder,
          $$EmailConfigsTableTableUpdateCompanionBuilder,
          (EmailConfigsTableData, $$EmailConfigsTableTableReferences),
          EmailConfigsTableData,
          PrefetchHooks Function({bool emailNotificationTargetsTableRefs})
        > {
  $$EmailConfigsTableTableTableManager(
    _$AppDatabase db,
    $EmailConfigsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmailConfigsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmailConfigsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmailConfigsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> configName = const Value.absent(),
                Value<String> senderName = const Value.absent(),
                Value<String> fromEmail = const Value.absent(),
                Value<String> fromName = const Value.absent(),
                Value<String> smtpServer = const Value.absent(),
                Value<int> smtpPort = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<String> smtpPasswordKey = const Value.absent(),
                Value<bool> useSsl = const Value.absent(),
                Value<String> authMode = const Value.absent(),
                Value<String?> oauthProvider = const Value.absent(),
                Value<String?> oauthAccountEmail = const Value.absent(),
                Value<String?> oauthTokenKey = const Value.absent(),
                Value<DateTime?> oauthConnectedAt = const Value.absent(),
                Value<String> recipients = const Value.absent(),
                Value<bool> notifyOnSuccess = const Value.absent(),
                Value<bool> notifyOnError = const Value.absent(),
                Value<bool> notifyOnWarning = const Value.absent(),
                Value<bool> attachLog = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmailConfigsTableCompanion(
                id: id,
                configName: configName,
                senderName: senderName,
                fromEmail: fromEmail,
                fromName: fromName,
                smtpServer: smtpServer,
                smtpPort: smtpPort,
                username: username,
                password: password,
                smtpPasswordKey: smtpPasswordKey,
                useSsl: useSsl,
                authMode: authMode,
                oauthProvider: oauthProvider,
                oauthAccountEmail: oauthAccountEmail,
                oauthTokenKey: oauthTokenKey,
                oauthConnectedAt: oauthConnectedAt,
                recipients: recipients,
                notifyOnSuccess: notifyOnSuccess,
                notifyOnError: notifyOnError,
                notifyOnWarning: notifyOnWarning,
                attachLog: attachLog,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> configName = const Value.absent(),
                Value<String> senderName = const Value.absent(),
                Value<String> fromEmail = const Value.absent(),
                Value<String> fromName = const Value.absent(),
                Value<String> smtpServer = const Value.absent(),
                Value<int> smtpPort = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<String> smtpPasswordKey = const Value.absent(),
                Value<bool> useSsl = const Value.absent(),
                Value<String> authMode = const Value.absent(),
                Value<String?> oauthProvider = const Value.absent(),
                Value<String?> oauthAccountEmail = const Value.absent(),
                Value<String?> oauthTokenKey = const Value.absent(),
                Value<DateTime?> oauthConnectedAt = const Value.absent(),
                Value<String> recipients = const Value.absent(),
                Value<bool> notifyOnSuccess = const Value.absent(),
                Value<bool> notifyOnError = const Value.absent(),
                Value<bool> notifyOnWarning = const Value.absent(),
                Value<bool> attachLog = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => EmailConfigsTableCompanion.insert(
                id: id,
                configName: configName,
                senderName: senderName,
                fromEmail: fromEmail,
                fromName: fromName,
                smtpServer: smtpServer,
                smtpPort: smtpPort,
                username: username,
                password: password,
                smtpPasswordKey: smtpPasswordKey,
                useSsl: useSsl,
                authMode: authMode,
                oauthProvider: oauthProvider,
                oauthAccountEmail: oauthAccountEmail,
                oauthTokenKey: oauthTokenKey,
                oauthConnectedAt: oauthConnectedAt,
                recipients: recipients,
                notifyOnSuccess: notifyOnSuccess,
                notifyOnError: notifyOnError,
                notifyOnWarning: notifyOnWarning,
                attachLog: attachLog,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EmailConfigsTableTable, EmailConfigsTableData>(
                    table,
                  ),
                  $$EmailConfigsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({emailNotificationTargetsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (emailNotificationTargetsTableRefs)
                  db.emailNotificationTargetsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (emailNotificationTargetsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      EmailConfigsTableData,
                      $EmailConfigsTableTable,
                      EmailNotificationTargetsTableData,
                      $EmailNotificationTargetsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$EmailConfigsTableTableReferences
                          ._emailNotificationTargetsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$EmailConfigsTableTableReferences(
                            db,
                            table,
                            p0,
                          ).emailNotificationTargetsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'email_config_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$EmailConfigsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmailConfigsTableTable,
      EmailConfigsTableData,
      $$EmailConfigsTableTableFilterComposer,
      $$EmailConfigsTableTableOrderingComposer,
      $$EmailConfigsTableTableAnnotationComposer,
      $$EmailConfigsTableTableCreateCompanionBuilder,
      $$EmailConfigsTableTableUpdateCompanionBuilder,
      (EmailConfigsTableData, $$EmailConfigsTableTableReferences),
      EmailConfigsTableData,
      PrefetchHooks Function({bool emailNotificationTargetsTableRefs})
    >;
typedef $$EmailNotificationTargetsTableTableCreateCompanionBuilder =
    EmailNotificationTargetsTableCompanion Function({
      required String id,
      required String emailConfigId,
      required String recipientEmail,
      Value<bool> notifyOnSuccess,
      Value<bool> notifyOnError,
      Value<bool> notifyOnWarning,
      Value<bool> enabled,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$EmailNotificationTargetsTableTableUpdateCompanionBuilder =
    EmailNotificationTargetsTableCompanion Function({
      Value<String> id,
      Value<String> emailConfigId,
      Value<String> recipientEmail,
      Value<bool> notifyOnSuccess,
      Value<bool> notifyOnError,
      Value<bool> notifyOnWarning,
      Value<bool> enabled,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$EmailNotificationTargetsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EmailNotificationTargetsTableTable,
          EmailNotificationTargetsTableData
        > {
  $$EmailNotificationTargetsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EmailConfigsTableTable _emailConfigIdTable(_$AppDatabase db) =>
      db.emailConfigsTable.createAlias(
        'email_notification_targets_table__email_config_id__email_configs_table__id',
      );

  $$EmailConfigsTableTableProcessedTableManager get emailConfigId {
    final $_column = $_itemColumn<String>('email_config_id')!;

    final manager = $$EmailConfigsTableTableTableManager(
      $_db,
      $_db.emailConfigsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_emailConfigIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EmailNotificationTargetsTableTableFilterComposer
    extends Composer<_$AppDatabase, $EmailNotificationTargetsTableTable> {
  $$EmailNotificationTargetsTableTableFilterComposer({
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

  ColumnFilters<String> get recipientEmail => $composableBuilder(
    column: $table.recipientEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnSuccess => $composableBuilder(
    column: $table.notifyOnSuccess,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnError => $composableBuilder(
    column: $table.notifyOnError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyOnWarning => $composableBuilder(
    column: $table.notifyOnWarning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EmailConfigsTableTableFilterComposer get emailConfigId {
    final $$EmailConfigsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.emailConfigId,
      referencedTable: $db.emailConfigsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmailConfigsTableTableFilterComposer(
            $db: $db,
            $table: $db.emailConfigsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmailNotificationTargetsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EmailNotificationTargetsTableTable> {
  $$EmailNotificationTargetsTableTableOrderingComposer({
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

  ColumnOrderings<String> get recipientEmail => $composableBuilder(
    column: $table.recipientEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnSuccess => $composableBuilder(
    column: $table.notifyOnSuccess,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnError => $composableBuilder(
    column: $table.notifyOnError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyOnWarning => $composableBuilder(
    column: $table.notifyOnWarning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EmailConfigsTableTableOrderingComposer get emailConfigId {
    final $$EmailConfigsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.emailConfigId,
      referencedTable: $db.emailConfigsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmailConfigsTableTableOrderingComposer(
            $db: $db,
            $table: $db.emailConfigsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmailNotificationTargetsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmailNotificationTargetsTableTable> {
  $$EmailNotificationTargetsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get recipientEmail => $composableBuilder(
    column: $table.recipientEmail,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOnSuccess => $composableBuilder(
    column: $table.notifyOnSuccess,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOnError => $composableBuilder(
    column: $table.notifyOnError,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyOnWarning => $composableBuilder(
    column: $table.notifyOnWarning,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$EmailConfigsTableTableAnnotationComposer get emailConfigId {
    final $$EmailConfigsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.emailConfigId,
          referencedTable: $db.emailConfigsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EmailConfigsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.emailConfigsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$EmailNotificationTargetsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmailNotificationTargetsTableTable,
          EmailNotificationTargetsTableData,
          $$EmailNotificationTargetsTableTableFilterComposer,
          $$EmailNotificationTargetsTableTableOrderingComposer,
          $$EmailNotificationTargetsTableTableAnnotationComposer,
          $$EmailNotificationTargetsTableTableCreateCompanionBuilder,
          $$EmailNotificationTargetsTableTableUpdateCompanionBuilder,
          (
            EmailNotificationTargetsTableData,
            $$EmailNotificationTargetsTableTableReferences,
          ),
          EmailNotificationTargetsTableData,
          PrefetchHooks Function({bool emailConfigId})
        > {
  $$EmailNotificationTargetsTableTableTableManager(
    _$AppDatabase db,
    $EmailNotificationTargetsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmailNotificationTargetsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$EmailNotificationTargetsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EmailNotificationTargetsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> emailConfigId = const Value.absent(),
                Value<String> recipientEmail = const Value.absent(),
                Value<bool> notifyOnSuccess = const Value.absent(),
                Value<bool> notifyOnError = const Value.absent(),
                Value<bool> notifyOnWarning = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmailNotificationTargetsTableCompanion(
                id: id,
                emailConfigId: emailConfigId,
                recipientEmail: recipientEmail,
                notifyOnSuccess: notifyOnSuccess,
                notifyOnError: notifyOnError,
                notifyOnWarning: notifyOnWarning,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String emailConfigId,
                required String recipientEmail,
                Value<bool> notifyOnSuccess = const Value.absent(),
                Value<bool> notifyOnError = const Value.absent(),
                Value<bool> notifyOnWarning = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => EmailNotificationTargetsTableCompanion.insert(
                id: id,
                emailConfigId: emailConfigId,
                recipientEmail: recipientEmail,
                notifyOnSuccess: notifyOnSuccess,
                notifyOnError: notifyOnError,
                notifyOnWarning: notifyOnWarning,
                enabled: enabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $EmailNotificationTargetsTableTable,
                    EmailNotificationTargetsTableData
                  >(table),
                  $$EmailNotificationTargetsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({emailConfigId = false}) {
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
                    if (emailConfigId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.emailConfigId,
                        referencedTable:
                            $$EmailNotificationTargetsTableTableReferences
                                ._emailConfigIdTable(db),
                        referencedColumn:
                            $$EmailNotificationTargetsTableTableReferences
                                ._emailConfigIdTable(db)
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

typedef $$EmailNotificationTargetsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmailNotificationTargetsTableTable,
      EmailNotificationTargetsTableData,
      $$EmailNotificationTargetsTableTableFilterComposer,
      $$EmailNotificationTargetsTableTableOrderingComposer,
      $$EmailNotificationTargetsTableTableAnnotationComposer,
      $$EmailNotificationTargetsTableTableCreateCompanionBuilder,
      $$EmailNotificationTargetsTableTableUpdateCompanionBuilder,
      (
        EmailNotificationTargetsTableData,
        $$EmailNotificationTargetsTableTableReferences,
      ),
      EmailNotificationTargetsTableData,
      PrefetchHooks Function({bool emailConfigId})
    >;
typedef $$EmailTestAuditTableTableCreateCompanionBuilder =
    EmailTestAuditTableCompanion Function({
      required String id,
      required String configId,
      required String correlationId,
      required String recipientEmail,
      required String senderEmail,
      required String smtpServer,
      required int smtpPort,
      required String status,
      Value<String?> errorType,
      Value<String?> errorMessage,
      Value<int> attempts,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$EmailTestAuditTableTableUpdateCompanionBuilder =
    EmailTestAuditTableCompanion Function({
      Value<String> id,
      Value<String> configId,
      Value<String> correlationId,
      Value<String> recipientEmail,
      Value<String> senderEmail,
      Value<String> smtpServer,
      Value<int> smtpPort,
      Value<String> status,
      Value<String?> errorType,
      Value<String?> errorMessage,
      Value<int> attempts,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$EmailTestAuditTableTableFilterComposer
    extends Composer<_$AppDatabase, $EmailTestAuditTableTable> {
  $$EmailTestAuditTableTableFilterComposer({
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

  ColumnFilters<String> get configId => $composableBuilder(
    column: $table.configId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get correlationId => $composableBuilder(
    column: $table.correlationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipientEmail => $composableBuilder(
    column: $table.recipientEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get senderEmail => $composableBuilder(
    column: $table.senderEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get smtpServer => $composableBuilder(
    column: $table.smtpServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get smtpPort => $composableBuilder(
    column: $table.smtpPort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EmailTestAuditTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EmailTestAuditTableTable> {
  $$EmailTestAuditTableTableOrderingComposer({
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

  ColumnOrderings<String> get configId => $composableBuilder(
    column: $table.configId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correlationId => $composableBuilder(
    column: $table.correlationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipientEmail => $composableBuilder(
    column: $table.recipientEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get senderEmail => $composableBuilder(
    column: $table.senderEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get smtpServer => $composableBuilder(
    column: $table.smtpServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get smtpPort => $composableBuilder(
    column: $table.smtpPort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmailTestAuditTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmailTestAuditTableTable> {
  $$EmailTestAuditTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get configId =>
      $composableBuilder(column: $table.configId, builder: (column) => column);

  GeneratedColumn<String> get correlationId => $composableBuilder(
    column: $table.correlationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recipientEmail => $composableBuilder(
    column: $table.recipientEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get senderEmail => $composableBuilder(
    column: $table.senderEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get smtpServer => $composableBuilder(
    column: $table.smtpServer,
    builder: (column) => column,
  );

  GeneratedColumn<int> get smtpPort =>
      $composableBuilder(column: $table.smtpPort, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get errorType =>
      $composableBuilder(column: $table.errorType, builder: (column) => column);

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$EmailTestAuditTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmailTestAuditTableTable,
          EmailTestAuditTableData,
          $$EmailTestAuditTableTableFilterComposer,
          $$EmailTestAuditTableTableOrderingComposer,
          $$EmailTestAuditTableTableAnnotationComposer,
          $$EmailTestAuditTableTableCreateCompanionBuilder,
          $$EmailTestAuditTableTableUpdateCompanionBuilder,
          (
            EmailTestAuditTableData,
            BaseReferences<
              _$AppDatabase,
              $EmailTestAuditTableTable,
              EmailTestAuditTableData
            >,
          ),
          EmailTestAuditTableData,
          PrefetchHooks Function()
        > {
  $$EmailTestAuditTableTableTableManager(
    _$AppDatabase db,
    $EmailTestAuditTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmailTestAuditTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmailTestAuditTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EmailTestAuditTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> configId = const Value.absent(),
                Value<String> correlationId = const Value.absent(),
                Value<String> recipientEmail = const Value.absent(),
                Value<String> senderEmail = const Value.absent(),
                Value<String> smtpServer = const Value.absent(),
                Value<int> smtpPort = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> errorType = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmailTestAuditTableCompanion(
                id: id,
                configId: configId,
                correlationId: correlationId,
                recipientEmail: recipientEmail,
                senderEmail: senderEmail,
                smtpServer: smtpServer,
                smtpPort: smtpPort,
                status: status,
                errorType: errorType,
                errorMessage: errorMessage,
                attempts: attempts,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String configId,
                required String correlationId,
                required String recipientEmail,
                required String senderEmail,
                required String smtpServer,
                required int smtpPort,
                required String status,
                Value<String?> errorType = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => EmailTestAuditTableCompanion.insert(
                id: id,
                configId: configId,
                correlationId: correlationId,
                recipientEmail: recipientEmail,
                senderEmail: senderEmail,
                smtpServer: smtpServer,
                smtpPort: smtpPort,
                status: status,
                errorType: errorType,
                errorMessage: errorMessage,
                attempts: attempts,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $EmailTestAuditTableTable,
                    EmailTestAuditTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $EmailTestAuditTableTable,
                    EmailTestAuditTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EmailTestAuditTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmailTestAuditTableTable,
      EmailTestAuditTableData,
      $$EmailTestAuditTableTableFilterComposer,
      $$EmailTestAuditTableTableOrderingComposer,
      $$EmailTestAuditTableTableAnnotationComposer,
      $$EmailTestAuditTableTableCreateCompanionBuilder,
      $$EmailTestAuditTableTableUpdateCompanionBuilder,
      (
        EmailTestAuditTableData,
        BaseReferences<
          _$AppDatabase,
          $EmailTestAuditTableTable,
          EmailTestAuditTableData
        >,
      ),
      EmailTestAuditTableData,
      PrefetchHooks Function()
    >;
typedef $$LicensesTableTableCreateCompanionBuilder =
    LicensesTableCompanion Function({
      required String id,
      required String deviceKey,
      required String licenseKey,
      Value<DateTime?> expiresAt,
      Value<DateTime?> notBefore,
      Value<String> allowedFeatures,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$LicensesTableTableUpdateCompanionBuilder =
    LicensesTableCompanion Function({
      Value<String> id,
      Value<String> deviceKey,
      Value<String> licenseKey,
      Value<DateTime?> expiresAt,
      Value<DateTime?> notBefore,
      Value<String> allowedFeatures,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LicensesTableTableFilterComposer
    extends Composer<_$AppDatabase, $LicensesTableTable> {
  $$LicensesTableTableFilterComposer({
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

  ColumnFilters<String> get deviceKey => $composableBuilder(
    column: $table.deviceKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseKey => $composableBuilder(
    column: $table.licenseKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get notBefore => $composableBuilder(
    column: $table.notBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allowedFeatures => $composableBuilder(
    column: $table.allowedFeatures,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LicensesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LicensesTableTable> {
  $$LicensesTableTableOrderingComposer({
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

  ColumnOrderings<String> get deviceKey => $composableBuilder(
    column: $table.deviceKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseKey => $composableBuilder(
    column: $table.licenseKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get notBefore => $composableBuilder(
    column: $table.notBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allowedFeatures => $composableBuilder(
    column: $table.allowedFeatures,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LicensesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LicensesTableTable> {
  $$LicensesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceKey =>
      $composableBuilder(column: $table.deviceKey, builder: (column) => column);

  GeneratedColumn<String> get licenseKey => $composableBuilder(
    column: $table.licenseKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<DateTime> get notBefore =>
      $composableBuilder(column: $table.notBefore, builder: (column) => column);

  GeneratedColumn<String> get allowedFeatures => $composableBuilder(
    column: $table.allowedFeatures,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LicensesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LicensesTableTable,
          LicensesTableData,
          $$LicensesTableTableFilterComposer,
          $$LicensesTableTableOrderingComposer,
          $$LicensesTableTableAnnotationComposer,
          $$LicensesTableTableCreateCompanionBuilder,
          $$LicensesTableTableUpdateCompanionBuilder,
          (
            LicensesTableData,
            BaseReferences<
              _$AppDatabase,
              $LicensesTableTable,
              LicensesTableData
            >,
          ),
          LicensesTableData,
          PrefetchHooks Function()
        > {
  $$LicensesTableTableTableManager(_$AppDatabase db, $LicensesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LicensesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LicensesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LicensesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deviceKey = const Value.absent(),
                Value<String> licenseKey = const Value.absent(),
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<DateTime?> notBefore = const Value.absent(),
                Value<String> allowedFeatures = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LicensesTableCompanion(
                id: id,
                deviceKey: deviceKey,
                licenseKey: licenseKey,
                expiresAt: expiresAt,
                notBefore: notBefore,
                allowedFeatures: allowedFeatures,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deviceKey,
                required String licenseKey,
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<DateTime?> notBefore = const Value.absent(),
                Value<String> allowedFeatures = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LicensesTableCompanion.insert(
                id: id,
                deviceKey: deviceKey,
                licenseKey: licenseKey,
                expiresAt: expiresAt,
                notBefore: notBefore,
                allowedFeatures: allowedFeatures,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LicensesTableTable, LicensesTableData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LicensesTableTable,
                    LicensesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LicensesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LicensesTableTable,
      LicensesTableData,
      $$LicensesTableTableFilterComposer,
      $$LicensesTableTableOrderingComposer,
      $$LicensesTableTableAnnotationComposer,
      $$LicensesTableTableCreateCompanionBuilder,
      $$LicensesTableTableUpdateCompanionBuilder,
      (
        LicensesTableData,
        BaseReferences<_$AppDatabase, $LicensesTableTable, LicensesTableData>,
      ),
      LicensesTableData,
      PrefetchHooks Function()
    >;
typedef $$MachineSettingsTableTableCreateCompanionBuilder =
    MachineSettingsTableCompanion Function({
      Value<int> id,
      Value<bool> startWithWindows,
      Value<bool> startMinimized,
      Value<String?> customTempDownloadsPath,
      Value<String?> receivedBackupsDefaultPath,
      Value<String?> scheduleTransferDestinationsJson,
    });
typedef $$MachineSettingsTableTableUpdateCompanionBuilder =
    MachineSettingsTableCompanion Function({
      Value<int> id,
      Value<bool> startWithWindows,
      Value<bool> startMinimized,
      Value<String?> customTempDownloadsPath,
      Value<String?> receivedBackupsDefaultPath,
      Value<String?> scheduleTransferDestinationsJson,
    });

class $$MachineSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $MachineSettingsTableTable> {
  $$MachineSettingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get startWithWindows => $composableBuilder(
    column: $table.startWithWindows,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get startMinimized => $composableBuilder(
    column: $table.startMinimized,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customTempDownloadsPath => $composableBuilder(
    column: $table.customTempDownloadsPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receivedBackupsDefaultPath => $composableBuilder(
    column: $table.receivedBackupsDefaultPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleTransferDestinationsJson =>
      $composableBuilder(
        column: $table.scheduleTransferDestinationsJson,
        builder: (column) => ColumnFilters(column),
      );
}

class $$MachineSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MachineSettingsTableTable> {
  $$MachineSettingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get startWithWindows => $composableBuilder(
    column: $table.startWithWindows,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get startMinimized => $composableBuilder(
    column: $table.startMinimized,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customTempDownloadsPath => $composableBuilder(
    column: $table.customTempDownloadsPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receivedBackupsDefaultPath => $composableBuilder(
    column: $table.receivedBackupsDefaultPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleTransferDestinationsJson =>
      $composableBuilder(
        column: $table.scheduleTransferDestinationsJson,
        builder: (column) => ColumnOrderings(column),
      );
}

class $$MachineSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MachineSettingsTableTable> {
  $$MachineSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get startWithWindows => $composableBuilder(
    column: $table.startWithWindows,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get startMinimized => $composableBuilder(
    column: $table.startMinimized,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customTempDownloadsPath => $composableBuilder(
    column: $table.customTempDownloadsPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receivedBackupsDefaultPath => $composableBuilder(
    column: $table.receivedBackupsDefaultPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleTransferDestinationsJson =>
      $composableBuilder(
        column: $table.scheduleTransferDestinationsJson,
        builder: (column) => column,
      );
}

class $$MachineSettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MachineSettingsTableTable,
          MachineSettingsTableData,
          $$MachineSettingsTableTableFilterComposer,
          $$MachineSettingsTableTableOrderingComposer,
          $$MachineSettingsTableTableAnnotationComposer,
          $$MachineSettingsTableTableCreateCompanionBuilder,
          $$MachineSettingsTableTableUpdateCompanionBuilder,
          (
            MachineSettingsTableData,
            BaseReferences<
              _$AppDatabase,
              $MachineSettingsTableTable,
              MachineSettingsTableData
            >,
          ),
          MachineSettingsTableData,
          PrefetchHooks Function()
        > {
  $$MachineSettingsTableTableTableManager(
    _$AppDatabase db,
    $MachineSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MachineSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MachineSettingsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MachineSettingsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> startWithWindows = const Value.absent(),
                Value<bool> startMinimized = const Value.absent(),
                Value<String?> customTempDownloadsPath = const Value.absent(),
                Value<String?> receivedBackupsDefaultPath =
                    const Value.absent(),
                Value<String?> scheduleTransferDestinationsJson =
                    const Value.absent(),
              }) => MachineSettingsTableCompanion(
                id: id,
                startWithWindows: startWithWindows,
                startMinimized: startMinimized,
                customTempDownloadsPath: customTempDownloadsPath,
                receivedBackupsDefaultPath: receivedBackupsDefaultPath,
                scheduleTransferDestinationsJson:
                    scheduleTransferDestinationsJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> startWithWindows = const Value.absent(),
                Value<bool> startMinimized = const Value.absent(),
                Value<String?> customTempDownloadsPath = const Value.absent(),
                Value<String?> receivedBackupsDefaultPath =
                    const Value.absent(),
                Value<String?> scheduleTransferDestinationsJson =
                    const Value.absent(),
              }) => MachineSettingsTableCompanion.insert(
                id: id,
                startWithWindows: startWithWindows,
                startMinimized: startMinimized,
                customTempDownloadsPath: customTempDownloadsPath,
                receivedBackupsDefaultPath: receivedBackupsDefaultPath,
                scheduleTransferDestinationsJson:
                    scheduleTransferDestinationsJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MachineSettingsTableTable,
                    MachineSettingsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MachineSettingsTableTable,
                    MachineSettingsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MachineSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MachineSettingsTableTable,
      MachineSettingsTableData,
      $$MachineSettingsTableTableFilterComposer,
      $$MachineSettingsTableTableOrderingComposer,
      $$MachineSettingsTableTableAnnotationComposer,
      $$MachineSettingsTableTableCreateCompanionBuilder,
      $$MachineSettingsTableTableUpdateCompanionBuilder,
      (
        MachineSettingsTableData,
        BaseReferences<
          _$AppDatabase,
          $MachineSettingsTableTable,
          MachineSettingsTableData
        >,
      ),
      MachineSettingsTableData,
      PrefetchHooks Function()
    >;
typedef $$ExecutionQueueItemsTableTableCreateCompanionBuilder =
    ExecutionQueueItemsTableCompanion Function({
      Value<int> id,
      required String runId,
      required String scheduleId,
      required String clientId,
      required int requestId,
      required String requestedBy,
      required int queuedAtMicros,
      Value<int?> expiresAtMicros,
    });
typedef $$ExecutionQueueItemsTableTableUpdateCompanionBuilder =
    ExecutionQueueItemsTableCompanion Function({
      Value<int> id,
      Value<String> runId,
      Value<String> scheduleId,
      Value<String> clientId,
      Value<int> requestId,
      Value<String> requestedBy,
      Value<int> queuedAtMicros,
      Value<int?> expiresAtMicros,
    });

class $$ExecutionQueueItemsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ExecutionQueueItemsTableTable> {
  $$ExecutionQueueItemsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get runId => $composableBuilder(
    column: $table.runId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestedBy => $composableBuilder(
    column: $table.requestedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get queuedAtMicros => $composableBuilder(
    column: $table.queuedAtMicros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expiresAtMicros => $composableBuilder(
    column: $table.expiresAtMicros,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExecutionQueueItemsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ExecutionQueueItemsTableTable> {
  $$ExecutionQueueItemsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get runId => $composableBuilder(
    column: $table.runId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestedBy => $composableBuilder(
    column: $table.requestedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get queuedAtMicros => $composableBuilder(
    column: $table.queuedAtMicros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expiresAtMicros => $composableBuilder(
    column: $table.expiresAtMicros,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExecutionQueueItemsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExecutionQueueItemsTableTable> {
  $$ExecutionQueueItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get runId =>
      $composableBuilder(column: $table.runId, builder: (column) => column);

  GeneratedColumn<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<int> get requestId =>
      $composableBuilder(column: $table.requestId, builder: (column) => column);

  GeneratedColumn<String> get requestedBy => $composableBuilder(
    column: $table.requestedBy,
    builder: (column) => column,
  );

  GeneratedColumn<int> get queuedAtMicros => $composableBuilder(
    column: $table.queuedAtMicros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expiresAtMicros => $composableBuilder(
    column: $table.expiresAtMicros,
    builder: (column) => column,
  );
}

class $$ExecutionQueueItemsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExecutionQueueItemsTableTable,
          ExecutionQueueItemsTableData,
          $$ExecutionQueueItemsTableTableFilterComposer,
          $$ExecutionQueueItemsTableTableOrderingComposer,
          $$ExecutionQueueItemsTableTableAnnotationComposer,
          $$ExecutionQueueItemsTableTableCreateCompanionBuilder,
          $$ExecutionQueueItemsTableTableUpdateCompanionBuilder,
          (
            ExecutionQueueItemsTableData,
            BaseReferences<
              _$AppDatabase,
              $ExecutionQueueItemsTableTable,
              ExecutionQueueItemsTableData
            >,
          ),
          ExecutionQueueItemsTableData,
          PrefetchHooks Function()
        > {
  $$ExecutionQueueItemsTableTableTableManager(
    _$AppDatabase db,
    $ExecutionQueueItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExecutionQueueItemsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ExecutionQueueItemsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExecutionQueueItemsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> runId = const Value.absent(),
                Value<String> scheduleId = const Value.absent(),
                Value<String> clientId = const Value.absent(),
                Value<int> requestId = const Value.absent(),
                Value<String> requestedBy = const Value.absent(),
                Value<int> queuedAtMicros = const Value.absent(),
                Value<int?> expiresAtMicros = const Value.absent(),
              }) => ExecutionQueueItemsTableCompanion(
                id: id,
                runId: runId,
                scheduleId: scheduleId,
                clientId: clientId,
                requestId: requestId,
                requestedBy: requestedBy,
                queuedAtMicros: queuedAtMicros,
                expiresAtMicros: expiresAtMicros,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String runId,
                required String scheduleId,
                required String clientId,
                required int requestId,
                required String requestedBy,
                required int queuedAtMicros,
                Value<int?> expiresAtMicros = const Value.absent(),
              }) => ExecutionQueueItemsTableCompanion.insert(
                id: id,
                runId: runId,
                scheduleId: scheduleId,
                clientId: clientId,
                requestId: requestId,
                requestedBy: requestedBy,
                queuedAtMicros: queuedAtMicros,
                expiresAtMicros: expiresAtMicros,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ExecutionQueueItemsTableTable,
                    ExecutionQueueItemsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ExecutionQueueItemsTableTable,
                    ExecutionQueueItemsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExecutionQueueItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExecutionQueueItemsTableTable,
      ExecutionQueueItemsTableData,
      $$ExecutionQueueItemsTableTableFilterComposer,
      $$ExecutionQueueItemsTableTableOrderingComposer,
      $$ExecutionQueueItemsTableTableAnnotationComposer,
      $$ExecutionQueueItemsTableTableCreateCompanionBuilder,
      $$ExecutionQueueItemsTableTableUpdateCompanionBuilder,
      (
        ExecutionQueueItemsTableData,
        BaseReferences<
          _$AppDatabase,
          $ExecutionQueueItemsTableTable,
          ExecutionQueueItemsTableData
        >,
      ),
      ExecutionQueueItemsTableData,
      PrefetchHooks Function()
    >;
typedef $$IdempotencyEntriesTableTableCreateCompanionBuilder =
    IdempotencyEntriesTableCompanion Function({
      required String idempotencyKey,
      required String responseJson,
      required int createdAtMicros,
      required int expiresAtMicros,
      Value<int> rowid,
    });
typedef $$IdempotencyEntriesTableTableUpdateCompanionBuilder =
    IdempotencyEntriesTableCompanion Function({
      Value<String> idempotencyKey,
      Value<String> responseJson,
      Value<int> createdAtMicros,
      Value<int> expiresAtMicros,
      Value<int> rowid,
    });

class $$IdempotencyEntriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $IdempotencyEntriesTableTable> {
  $$IdempotencyEntriesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseJson => $composableBuilder(
    column: $table.responseJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMicros => $composableBuilder(
    column: $table.createdAtMicros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expiresAtMicros => $composableBuilder(
    column: $table.expiresAtMicros,
    builder: (column) => ColumnFilters(column),
  );
}

class $$IdempotencyEntriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $IdempotencyEntriesTableTable> {
  $$IdempotencyEntriesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseJson => $composableBuilder(
    column: $table.responseJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMicros => $composableBuilder(
    column: $table.createdAtMicros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expiresAtMicros => $composableBuilder(
    column: $table.expiresAtMicros,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IdempotencyEntriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $IdempotencyEntriesTableTable> {
  $$IdempotencyEntriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get responseJson => $composableBuilder(
    column: $table.responseJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtMicros => $composableBuilder(
    column: $table.createdAtMicros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expiresAtMicros => $composableBuilder(
    column: $table.expiresAtMicros,
    builder: (column) => column,
  );
}

class $$IdempotencyEntriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IdempotencyEntriesTableTable,
          IdempotencyEntriesTableData,
          $$IdempotencyEntriesTableTableFilterComposer,
          $$IdempotencyEntriesTableTableOrderingComposer,
          $$IdempotencyEntriesTableTableAnnotationComposer,
          $$IdempotencyEntriesTableTableCreateCompanionBuilder,
          $$IdempotencyEntriesTableTableUpdateCompanionBuilder,
          (
            IdempotencyEntriesTableData,
            BaseReferences<
              _$AppDatabase,
              $IdempotencyEntriesTableTable,
              IdempotencyEntriesTableData
            >,
          ),
          IdempotencyEntriesTableData,
          PrefetchHooks Function()
        > {
  $$IdempotencyEntriesTableTableTableManager(
    _$AppDatabase db,
    $IdempotencyEntriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IdempotencyEntriesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$IdempotencyEntriesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$IdempotencyEntriesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> idempotencyKey = const Value.absent(),
                Value<String> responseJson = const Value.absent(),
                Value<int> createdAtMicros = const Value.absent(),
                Value<int> expiresAtMicros = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IdempotencyEntriesTableCompanion(
                idempotencyKey: idempotencyKey,
                responseJson: responseJson,
                createdAtMicros: createdAtMicros,
                expiresAtMicros: expiresAtMicros,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String idempotencyKey,
                required String responseJson,
                required int createdAtMicros,
                required int expiresAtMicros,
                Value<int> rowid = const Value.absent(),
              }) => IdempotencyEntriesTableCompanion.insert(
                idempotencyKey: idempotencyKey,
                responseJson: responseJson,
                createdAtMicros: createdAtMicros,
                expiresAtMicros: expiresAtMicros,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $IdempotencyEntriesTableTable,
                    IdempotencyEntriesTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $IdempotencyEntriesTableTable,
                    IdempotencyEntriesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$IdempotencyEntriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IdempotencyEntriesTableTable,
      IdempotencyEntriesTableData,
      $$IdempotencyEntriesTableTableFilterComposer,
      $$IdempotencyEntriesTableTableOrderingComposer,
      $$IdempotencyEntriesTableTableAnnotationComposer,
      $$IdempotencyEntriesTableTableCreateCompanionBuilder,
      $$IdempotencyEntriesTableTableUpdateCompanionBuilder,
      (
        IdempotencyEntriesTableData,
        BaseReferences<
          _$AppDatabase,
          $IdempotencyEntriesTableTable,
          IdempotencyEntriesTableData
        >,
      ),
      IdempotencyEntriesTableData,
      PrefetchHooks Function()
    >;
typedef $$MutableCommandAuditTableTableCreateCompanionBuilder =
    MutableCommandAuditTableCompanion Function({
      required String id,
      required String clientId,
      required String commandType,
      Value<int?> requestId,
      Value<String?> runId,
      Value<String?> idempotencyKey,
      required String result,
      Value<int?> durationMs,
      required int timestampUtcMicros,
      Value<int> rowid,
    });
typedef $$MutableCommandAuditTableTableUpdateCompanionBuilder =
    MutableCommandAuditTableCompanion Function({
      Value<String> id,
      Value<String> clientId,
      Value<String> commandType,
      Value<int?> requestId,
      Value<String?> runId,
      Value<String?> idempotencyKey,
      Value<String> result,
      Value<int?> durationMs,
      Value<int> timestampUtcMicros,
      Value<int> rowid,
    });

class $$MutableCommandAuditTableTableFilterComposer
    extends Composer<_$AppDatabase, $MutableCommandAuditTableTable> {
  $$MutableCommandAuditTableTableFilterComposer({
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

  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commandType => $composableBuilder(
    column: $table.commandType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get runId => $composableBuilder(
    column: $table.runId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampUtcMicros => $composableBuilder(
    column: $table.timestampUtcMicros,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MutableCommandAuditTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MutableCommandAuditTableTable> {
  $$MutableCommandAuditTableTableOrderingComposer({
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

  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commandType => $composableBuilder(
    column: $table.commandType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get runId => $composableBuilder(
    column: $table.runId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampUtcMicros => $composableBuilder(
    column: $table.timestampUtcMicros,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MutableCommandAuditTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MutableCommandAuditTableTable> {
  $$MutableCommandAuditTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<String> get commandType => $composableBuilder(
    column: $table.commandType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get requestId =>
      $composableBuilder(column: $table.requestId, builder: (column) => column);

  GeneratedColumn<String> get runId =>
      $composableBuilder(column: $table.runId, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timestampUtcMicros => $composableBuilder(
    column: $table.timestampUtcMicros,
    builder: (column) => column,
  );
}

class $$MutableCommandAuditTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MutableCommandAuditTableTable,
          MutableCommandAuditTableData,
          $$MutableCommandAuditTableTableFilterComposer,
          $$MutableCommandAuditTableTableOrderingComposer,
          $$MutableCommandAuditTableTableAnnotationComposer,
          $$MutableCommandAuditTableTableCreateCompanionBuilder,
          $$MutableCommandAuditTableTableUpdateCompanionBuilder,
          (
            MutableCommandAuditTableData,
            BaseReferences<
              _$AppDatabase,
              $MutableCommandAuditTableTable,
              MutableCommandAuditTableData
            >,
          ),
          MutableCommandAuditTableData,
          PrefetchHooks Function()
        > {
  $$MutableCommandAuditTableTableTableManager(
    _$AppDatabase db,
    $MutableCommandAuditTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MutableCommandAuditTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MutableCommandAuditTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MutableCommandAuditTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> clientId = const Value.absent(),
                Value<String> commandType = const Value.absent(),
                Value<int?> requestId = const Value.absent(),
                Value<String?> runId = const Value.absent(),
                Value<String?> idempotencyKey = const Value.absent(),
                Value<String> result = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<int> timestampUtcMicros = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MutableCommandAuditTableCompanion(
                id: id,
                clientId: clientId,
                commandType: commandType,
                requestId: requestId,
                runId: runId,
                idempotencyKey: idempotencyKey,
                result: result,
                durationMs: durationMs,
                timestampUtcMicros: timestampUtcMicros,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String clientId,
                required String commandType,
                Value<int?> requestId = const Value.absent(),
                Value<String?> runId = const Value.absent(),
                Value<String?> idempotencyKey = const Value.absent(),
                required String result,
                Value<int?> durationMs = const Value.absent(),
                required int timestampUtcMicros,
                Value<int> rowid = const Value.absent(),
              }) => MutableCommandAuditTableCompanion.insert(
                id: id,
                clientId: clientId,
                commandType: commandType,
                requestId: requestId,
                runId: runId,
                idempotencyKey: idempotencyKey,
                result: result,
                durationMs: durationMs,
                timestampUtcMicros: timestampUtcMicros,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MutableCommandAuditTableTable,
                    MutableCommandAuditTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MutableCommandAuditTableTable,
                    MutableCommandAuditTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MutableCommandAuditTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MutableCommandAuditTableTable,
      MutableCommandAuditTableData,
      $$MutableCommandAuditTableTableFilterComposer,
      $$MutableCommandAuditTableTableOrderingComposer,
      $$MutableCommandAuditTableTableAnnotationComposer,
      $$MutableCommandAuditTableTableCreateCompanionBuilder,
      $$MutableCommandAuditTableTableUpdateCompanionBuilder,
      (
        MutableCommandAuditTableData,
        BaseReferences<
          _$AppDatabase,
          $MutableCommandAuditTableTable,
          MutableCommandAuditTableData
        >,
      ),
      MutableCommandAuditTableData,
      PrefetchHooks Function()
    >;
typedef $$ServerCredentialsTableTableCreateCompanionBuilder =
    ServerCredentialsTableCompanion Function({
      required String id,
      required String serverId,
      required String passwordHash,
      required String name,
      Value<bool> isActive,
      required DateTime createdAt,
      Value<DateTime?> lastUsedAt,
      Value<String?> description,
      Value<int> rowid,
    });
typedef $$ServerCredentialsTableTableUpdateCompanionBuilder =
    ServerCredentialsTableCompanion Function({
      Value<String> id,
      Value<String> serverId,
      Value<String> passwordHash,
      Value<String> name,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime?> lastUsedAt,
      Value<String?> description,
      Value<int> rowid,
    });

class $$ServerCredentialsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ServerCredentialsTableTable> {
  $$ServerCredentialsTableTableFilterComposer({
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

  ColumnFilters<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ServerCredentialsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ServerCredentialsTableTable> {
  $$ServerCredentialsTableTableOrderingComposer({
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

  ColumnOrderings<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServerCredentialsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServerCredentialsTableTable> {
  $$ServerCredentialsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$ServerCredentialsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServerCredentialsTableTable,
          ServerCredentialsTableData,
          $$ServerCredentialsTableTableFilterComposer,
          $$ServerCredentialsTableTableOrderingComposer,
          $$ServerCredentialsTableTableAnnotationComposer,
          $$ServerCredentialsTableTableCreateCompanionBuilder,
          $$ServerCredentialsTableTableUpdateCompanionBuilder,
          (
            ServerCredentialsTableData,
            BaseReferences<
              _$AppDatabase,
              $ServerCredentialsTableTable,
              ServerCredentialsTableData
            >,
          ),
          ServerCredentialsTableData,
          PrefetchHooks Function()
        > {
  $$ServerCredentialsTableTableTableManager(
    _$AppDatabase db,
    $ServerCredentialsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServerCredentialsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ServerCredentialsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ServerCredentialsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> serverId = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> lastUsedAt = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServerCredentialsTableCompanion(
                id: id,
                serverId: serverId,
                passwordHash: passwordHash,
                name: name,
                isActive: isActive,
                createdAt: createdAt,
                lastUsedAt: lastUsedAt,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String serverId,
                required String passwordHash,
                required String name,
                Value<bool> isActive = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> lastUsedAt = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServerCredentialsTableCompanion.insert(
                id: id,
                serverId: serverId,
                passwordHash: passwordHash,
                name: name,
                isActive: isActive,
                createdAt: createdAt,
                lastUsedAt: lastUsedAt,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ServerCredentialsTableTable,
                    ServerCredentialsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ServerCredentialsTableTable,
                    ServerCredentialsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ServerCredentialsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServerCredentialsTableTable,
      ServerCredentialsTableData,
      $$ServerCredentialsTableTableFilterComposer,
      $$ServerCredentialsTableTableOrderingComposer,
      $$ServerCredentialsTableTableAnnotationComposer,
      $$ServerCredentialsTableTableCreateCompanionBuilder,
      $$ServerCredentialsTableTableUpdateCompanionBuilder,
      (
        ServerCredentialsTableData,
        BaseReferences<
          _$AppDatabase,
          $ServerCredentialsTableTable,
          ServerCredentialsTableData
        >,
      ),
      ServerCredentialsTableData,
      PrefetchHooks Function()
    >;
typedef $$ConnectionLogsTableTableCreateCompanionBuilder =
    ConnectionLogsTableCompanion Function({
      required String id,
      required String clientHost,
      Value<String?> serverId,
      required bool success,
      Value<String?> errorMessage,
      required DateTime timestamp,
      Value<String?> clientId,
      Value<int> rowid,
    });
typedef $$ConnectionLogsTableTableUpdateCompanionBuilder =
    ConnectionLogsTableCompanion Function({
      Value<String> id,
      Value<String> clientHost,
      Value<String?> serverId,
      Value<bool> success,
      Value<String?> errorMessage,
      Value<DateTime> timestamp,
      Value<String?> clientId,
      Value<int> rowid,
    });

class $$ConnectionLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ConnectionLogsTableTable> {
  $$ConnectionLogsTableTableFilterComposer({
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

  ColumnFilters<String> get clientHost => $composableBuilder(
    column: $table.clientHost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get success => $composableBuilder(
    column: $table.success,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConnectionLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ConnectionLogsTableTable> {
  $$ConnectionLogsTableTableOrderingComposer({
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

  ColumnOrderings<String> get clientHost => $composableBuilder(
    column: $table.clientHost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get success => $composableBuilder(
    column: $table.success,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConnectionLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConnectionLogsTableTable> {
  $$ConnectionLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clientHost => $composableBuilder(
    column: $table.clientHost,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<bool> get success =>
      $composableBuilder(column: $table.success, builder: (column) => column);

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);
}

class $$ConnectionLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConnectionLogsTableTable,
          ConnectionLogsTableData,
          $$ConnectionLogsTableTableFilterComposer,
          $$ConnectionLogsTableTableOrderingComposer,
          $$ConnectionLogsTableTableAnnotationComposer,
          $$ConnectionLogsTableTableCreateCompanionBuilder,
          $$ConnectionLogsTableTableUpdateCompanionBuilder,
          (
            ConnectionLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $ConnectionLogsTableTable,
              ConnectionLogsTableData
            >,
          ),
          ConnectionLogsTableData,
          PrefetchHooks Function()
        > {
  $$ConnectionLogsTableTableTableManager(
    _$AppDatabase db,
    $ConnectionLogsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConnectionLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConnectionLogsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ConnectionLogsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> clientHost = const Value.absent(),
                Value<String?> serverId = const Value.absent(),
                Value<bool> success = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<String?> clientId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConnectionLogsTableCompanion(
                id: id,
                clientHost: clientHost,
                serverId: serverId,
                success: success,
                errorMessage: errorMessage,
                timestamp: timestamp,
                clientId: clientId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String clientHost,
                Value<String?> serverId = const Value.absent(),
                required bool success,
                Value<String?> errorMessage = const Value.absent(),
                required DateTime timestamp,
                Value<String?> clientId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConnectionLogsTableCompanion.insert(
                id: id,
                clientHost: clientHost,
                serverId: serverId,
                success: success,
                errorMessage: errorMessage,
                timestamp: timestamp,
                clientId: clientId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ConnectionLogsTableTable,
                    ConnectionLogsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ConnectionLogsTableTable,
                    ConnectionLogsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConnectionLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConnectionLogsTableTable,
      ConnectionLogsTableData,
      $$ConnectionLogsTableTableFilterComposer,
      $$ConnectionLogsTableTableOrderingComposer,
      $$ConnectionLogsTableTableAnnotationComposer,
      $$ConnectionLogsTableTableCreateCompanionBuilder,
      $$ConnectionLogsTableTableUpdateCompanionBuilder,
      (
        ConnectionLogsTableData,
        BaseReferences<
          _$AppDatabase,
          $ConnectionLogsTableTable,
          ConnectionLogsTableData
        >,
      ),
      ConnectionLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$ServerConnectionsTableTableCreateCompanionBuilder =
    ServerConnectionsTableCompanion Function({
      required String id,
      required String name,
      required String serverId,
      required String host,
      Value<int> port,
      required String password,
      Value<bool> isOnline,
      Value<DateTime?> lastConnectedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ServerConnectionsTableTableUpdateCompanionBuilder =
    ServerConnectionsTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> serverId,
      Value<String> host,
      Value<int> port,
      Value<String> password,
      Value<bool> isOnline,
      Value<DateTime?> lastConnectedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ServerConnectionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ServerConnectionsTableTable> {
  $$ServerConnectionsTableTableFilterComposer({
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

  ColumnFilters<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOnline => $composableBuilder(
    column: $table.isOnline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastConnectedAt => $composableBuilder(
    column: $table.lastConnectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ServerConnectionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ServerConnectionsTableTable> {
  $$ServerConnectionsTableTableOrderingComposer({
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

  ColumnOrderings<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get host => $composableBuilder(
    column: $table.host,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get port => $composableBuilder(
    column: $table.port,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOnline => $composableBuilder(
    column: $table.isOnline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastConnectedAt => $composableBuilder(
    column: $table.lastConnectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServerConnectionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServerConnectionsTableTable> {
  $$ServerConnectionsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get host =>
      $composableBuilder(column: $table.host, builder: (column) => column);

  GeneratedColumn<int> get port =>
      $composableBuilder(column: $table.port, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<bool> get isOnline =>
      $composableBuilder(column: $table.isOnline, builder: (column) => column);

  GeneratedColumn<DateTime> get lastConnectedAt => $composableBuilder(
    column: $table.lastConnectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ServerConnectionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServerConnectionsTableTable,
          ServerConnectionsTableData,
          $$ServerConnectionsTableTableFilterComposer,
          $$ServerConnectionsTableTableOrderingComposer,
          $$ServerConnectionsTableTableAnnotationComposer,
          $$ServerConnectionsTableTableCreateCompanionBuilder,
          $$ServerConnectionsTableTableUpdateCompanionBuilder,
          (
            ServerConnectionsTableData,
            BaseReferences<
              _$AppDatabase,
              $ServerConnectionsTableTable,
              ServerConnectionsTableData
            >,
          ),
          ServerConnectionsTableData,
          PrefetchHooks Function()
        > {
  $$ServerConnectionsTableTableTableManager(
    _$AppDatabase db,
    $ServerConnectionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServerConnectionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ServerConnectionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ServerConnectionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> serverId = const Value.absent(),
                Value<String> host = const Value.absent(),
                Value<int> port = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<bool> isOnline = const Value.absent(),
                Value<DateTime?> lastConnectedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServerConnectionsTableCompanion(
                id: id,
                name: name,
                serverId: serverId,
                host: host,
                port: port,
                password: password,
                isOnline: isOnline,
                lastConnectedAt: lastConnectedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String serverId,
                required String host,
                Value<int> port = const Value.absent(),
                required String password,
                Value<bool> isOnline = const Value.absent(),
                Value<DateTime?> lastConnectedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ServerConnectionsTableCompanion.insert(
                id: id,
                name: name,
                serverId: serverId,
                host: host,
                port: port,
                password: password,
                isOnline: isOnline,
                lastConnectedAt: lastConnectedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ServerConnectionsTableTable,
                    ServerConnectionsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ServerConnectionsTableTable,
                    ServerConnectionsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ServerConnectionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServerConnectionsTableTable,
      ServerConnectionsTableData,
      $$ServerConnectionsTableTableFilterComposer,
      $$ServerConnectionsTableTableOrderingComposer,
      $$ServerConnectionsTableTableAnnotationComposer,
      $$ServerConnectionsTableTableCreateCompanionBuilder,
      $$ServerConnectionsTableTableUpdateCompanionBuilder,
      (
        ServerConnectionsTableData,
        BaseReferences<
          _$AppDatabase,
          $ServerConnectionsTableTable,
          ServerConnectionsTableData
        >,
      ),
      ServerConnectionsTableData,
      PrefetchHooks Function()
    >;
typedef $$FileTransfersTableTableCreateCompanionBuilder =
    FileTransfersTableCompanion Function({
      required String id,
      required String scheduleId,
      required String fileName,
      required int fileSize,
      required int currentChunk,
      required int totalChunks,
      required String status,
      Value<String?> errorMessage,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      required String sourcePath,
      required String destinationPath,
      Value<String?> deliveryJson,
      required String checksum,
      Value<String?> runId,
      Value<int> rowid,
    });
typedef $$FileTransfersTableTableUpdateCompanionBuilder =
    FileTransfersTableCompanion Function({
      Value<String> id,
      Value<String> scheduleId,
      Value<String> fileName,
      Value<int> fileSize,
      Value<int> currentChunk,
      Value<int> totalChunks,
      Value<String> status,
      Value<String?> errorMessage,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      Value<String> sourcePath,
      Value<String> destinationPath,
      Value<String?> deliveryJson,
      Value<String> checksum,
      Value<String?> runId,
      Value<int> rowid,
    });

class $$FileTransfersTableTableFilterComposer
    extends Composer<_$AppDatabase, $FileTransfersTableTable> {
  $$FileTransfersTableTableFilterComposer({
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

  ColumnFilters<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentChunk => $composableBuilder(
    column: $table.currentChunk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalChunks => $composableBuilder(
    column: $table.totalChunks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourcePath => $composableBuilder(
    column: $table.sourcePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationPath => $composableBuilder(
    column: $table.destinationPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveryJson => $composableBuilder(
    column: $table.deliveryJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get runId => $composableBuilder(
    column: $table.runId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FileTransfersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FileTransfersTableTable> {
  $$FileTransfersTableTableOrderingComposer({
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

  ColumnOrderings<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentChunk => $composableBuilder(
    column: $table.currentChunk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalChunks => $composableBuilder(
    column: $table.totalChunks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourcePath => $composableBuilder(
    column: $table.sourcePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationPath => $composableBuilder(
    column: $table.destinationPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveryJson => $composableBuilder(
    column: $table.deliveryJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get runId => $composableBuilder(
    column: $table.runId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FileTransfersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FileTransfersTableTable> {
  $$FileTransfersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<int> get fileSize =>
      $composableBuilder(column: $table.fileSize, builder: (column) => column);

  GeneratedColumn<int> get currentChunk => $composableBuilder(
    column: $table.currentChunk,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalChunks => $composableBuilder(
    column: $table.totalChunks,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourcePath => $composableBuilder(
    column: $table.sourcePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationPath => $composableBuilder(
    column: $table.destinationPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deliveryJson => $composableBuilder(
    column: $table.deliveryJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checksum =>
      $composableBuilder(column: $table.checksum, builder: (column) => column);

  GeneratedColumn<String> get runId =>
      $composableBuilder(column: $table.runId, builder: (column) => column);
}

class $$FileTransfersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FileTransfersTableTable,
          FileTransfersTableData,
          $$FileTransfersTableTableFilterComposer,
          $$FileTransfersTableTableOrderingComposer,
          $$FileTransfersTableTableAnnotationComposer,
          $$FileTransfersTableTableCreateCompanionBuilder,
          $$FileTransfersTableTableUpdateCompanionBuilder,
          (
            FileTransfersTableData,
            BaseReferences<
              _$AppDatabase,
              $FileTransfersTableTable,
              FileTransfersTableData
            >,
          ),
          FileTransfersTableData,
          PrefetchHooks Function()
        > {
  $$FileTransfersTableTableTableManager(
    _$AppDatabase db,
    $FileTransfersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FileTransfersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FileTransfersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FileTransfersTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> scheduleId = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<int> fileSize = const Value.absent(),
                Value<int> currentChunk = const Value.absent(),
                Value<int> totalChunks = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String> sourcePath = const Value.absent(),
                Value<String> destinationPath = const Value.absent(),
                Value<String?> deliveryJson = const Value.absent(),
                Value<String> checksum = const Value.absent(),
                Value<String?> runId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FileTransfersTableCompanion(
                id: id,
                scheduleId: scheduleId,
                fileName: fileName,
                fileSize: fileSize,
                currentChunk: currentChunk,
                totalChunks: totalChunks,
                status: status,
                errorMessage: errorMessage,
                startedAt: startedAt,
                completedAt: completedAt,
                sourcePath: sourcePath,
                destinationPath: destinationPath,
                deliveryJson: deliveryJson,
                checksum: checksum,
                runId: runId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String scheduleId,
                required String fileName,
                required int fileSize,
                required int currentChunk,
                required int totalChunks,
                required String status,
                Value<String?> errorMessage = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required String sourcePath,
                required String destinationPath,
                Value<String?> deliveryJson = const Value.absent(),
                required String checksum,
                Value<String?> runId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FileTransfersTableCompanion.insert(
                id: id,
                scheduleId: scheduleId,
                fileName: fileName,
                fileSize: fileSize,
                currentChunk: currentChunk,
                totalChunks: totalChunks,
                status: status,
                errorMessage: errorMessage,
                startedAt: startedAt,
                completedAt: completedAt,
                sourcePath: sourcePath,
                destinationPath: destinationPath,
                deliveryJson: deliveryJson,
                checksum: checksum,
                runId: runId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FileTransfersTableTable, FileTransfersTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $FileTransfersTableTable,
                    FileTransfersTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FileTransfersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FileTransfersTableTable,
      FileTransfersTableData,
      $$FileTransfersTableTableFilterComposer,
      $$FileTransfersTableTableOrderingComposer,
      $$FileTransfersTableTableAnnotationComposer,
      $$FileTransfersTableTableCreateCompanionBuilder,
      $$FileTransfersTableTableUpdateCompanionBuilder,
      (
        FileTransfersTableData,
        BaseReferences<
          _$AppDatabase,
          $FileTransfersTableTable,
          FileTransfersTableData
        >,
      ),
      FileTransfersTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SqlServerConfigsTableTableTableManager get sqlServerConfigsTable =>
      $$SqlServerConfigsTableTableTableManager(_db, _db.sqlServerConfigsTable);
  $$SybaseConfigsTableTableTableManager get sybaseConfigsTable =>
      $$SybaseConfigsTableTableTableManager(_db, _db.sybaseConfigsTable);
  $$PostgresConfigsTableTableTableManager get postgresConfigsTable =>
      $$PostgresConfigsTableTableTableManager(_db, _db.postgresConfigsTable);
  $$FirebirdConfigsTableTableTableManager get firebirdConfigsTable =>
      $$FirebirdConfigsTableTableTableManager(_db, _db.firebirdConfigsTable);
  $$BackupDestinationsTableTableTableManager get backupDestinationsTable =>
      $$BackupDestinationsTableTableTableManager(
        _db,
        _db.backupDestinationsTable,
      );
  $$SchedulesTableTableTableManager get schedulesTable =>
      $$SchedulesTableTableTableManager(_db, _db.schedulesTable);
  $$ScheduleDestinationsTableTableTableManager get scheduleDestinationsTable =>
      $$ScheduleDestinationsTableTableTableManager(
        _db,
        _db.scheduleDestinationsTable,
      );
  $$BackupHistoryTableTableTableManager get backupHistoryTable =>
      $$BackupHistoryTableTableTableManager(_db, _db.backupHistoryTable);
  $$BackupLogsTableTableTableManager get backupLogsTable =>
      $$BackupLogsTableTableTableManager(_db, _db.backupLogsTable);
  $$EmailConfigsTableTableTableManager get emailConfigsTable =>
      $$EmailConfigsTableTableTableManager(_db, _db.emailConfigsTable);
  $$EmailNotificationTargetsTableTableTableManager
  get emailNotificationTargetsTable =>
      $$EmailNotificationTargetsTableTableTableManager(
        _db,
        _db.emailNotificationTargetsTable,
      );
  $$EmailTestAuditTableTableTableManager get emailTestAuditTable =>
      $$EmailTestAuditTableTableTableManager(_db, _db.emailTestAuditTable);
  $$LicensesTableTableTableManager get licensesTable =>
      $$LicensesTableTableTableManager(_db, _db.licensesTable);
  $$MachineSettingsTableTableTableManager get machineSettingsTable =>
      $$MachineSettingsTableTableTableManager(_db, _db.machineSettingsTable);
  $$ExecutionQueueItemsTableTableTableManager get executionQueueItemsTable =>
      $$ExecutionQueueItemsTableTableTableManager(
        _db,
        _db.executionQueueItemsTable,
      );
  $$IdempotencyEntriesTableTableTableManager get idempotencyEntriesTable =>
      $$IdempotencyEntriesTableTableTableManager(
        _db,
        _db.idempotencyEntriesTable,
      );
  $$MutableCommandAuditTableTableTableManager get mutableCommandAuditTable =>
      $$MutableCommandAuditTableTableTableManager(
        _db,
        _db.mutableCommandAuditTable,
      );
  $$ServerCredentialsTableTableTableManager get serverCredentialsTable =>
      $$ServerCredentialsTableTableTableManager(
        _db,
        _db.serverCredentialsTable,
      );
  $$ConnectionLogsTableTableTableManager get connectionLogsTable =>
      $$ConnectionLogsTableTableTableManager(_db, _db.connectionLogsTable);
  $$ServerConnectionsTableTableTableManager get serverConnectionsTable =>
      $$ServerConnectionsTableTableTableManager(
        _db,
        _db.serverConnectionsTable,
      );
  $$FileTransfersTableTableTableManager get fileTransfersTable =>
      $$FileTransfersTableTableTableManager(_db, _db.fileTransfersTable);
}
