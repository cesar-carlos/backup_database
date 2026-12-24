import 'package:backup_database/domain/entities/remote/error_codes.dart';

/// Tipos de banco suportados na sondagem remota. Strings padronizadas
/// no protocolo para nao depender de ordem de enum (wire-compat).
enum RemoteDatabaseType {
  sybase('sybase'),
  sqlServer('sqlServer'),
  postgres('postgres'),
  firebird('firebird');

  final String wireName;
  const RemoteDatabaseType(this.wireName);

  static RemoteDatabaseType? fromWire(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    for (final t in values) {
      if (t.wireName == raw) return t;
    }
    return null;
  }
}

/// Snapshot tipado da resposta de teste de conexao, util para exposicao
/// no `ConnectionManager` e UI.
class TestDatabaseConnectionResult {
  const TestDatabaseConnectionResult({
    required this.connected,
    required this.latencyMs,
    required this.serverTimeUtc,
    this.error,
    this.errorCode,
    this.details,
  });

  final bool connected;
  final int latencyMs;
  final DateTime serverTimeUtc;
  final String? error;
  final ErrorCode? errorCode;
  final Map<String, dynamic>? details;

  bool get isSuccess => connected;
  bool get isFailure => !connected;
}

/// Snapshot tipado da resposta de listagem.
class DatabaseConfigListResult {
  const DatabaseConfigListResult({
    required this.databaseType,
    required this.configs,
    required this.serverTimeUtc,
  });

  final RemoteDatabaseType databaseType;
  final List<Map<String, dynamic>> configs;
  final DateTime serverTimeUtc;

  bool get isEmpty => configs.isEmpty;
  int get count => configs.length;
}

class DatabaseConfigMutationResult {
  const DatabaseConfigMutationResult({
    required this.operation,
    required this.databaseType,
    required this.configId,
    this.config,
  });

  final String operation;
  final RemoteDatabaseType databaseType;
  final String configId;
  final Map<String, dynamic>? config;

  bool get isCreated => operation == 'created';
  bool get isUpdated => operation == 'updated';
  bool get isDeleted => operation == 'deleted';
}
