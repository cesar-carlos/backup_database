import 'dart:async';

/// Locks por path de destino para evitar que `cleanOldBackups` apague
/// arquivos `.tmp` em uso por um upload concorrente, ou que dois
/// uploads para o mesmo destino se atropelem.
///
/// Usamos um `Completer<void>` por path: enquanto o lock está mantido,
/// outras chamadas aguardam o `future`.
class LocalDestinationPathLock {
  static final Map<String, Future<void>> _destinationLocks = {};

  Future<T> withLock<T>(
    String destinationPath,
    Future<T> Function() operation,
  ) async {
    final key = lockKey(destinationPath);
    while (_destinationLocks.containsKey(key)) {
      try {
        await _destinationLocks[key];
      } on Object catch (_) {
        // Erro do owner anterior — não é problema do próximo na fila.
      }
    }
    final completer = Completer<void>();
    _destinationLocks[key] = completer.future;
    try {
      return await operation();
    } finally {
      unawaited(
        _destinationLocks.remove(key) ?? Future<void>.value(),
      );
      if (!completer.isCompleted) completer.complete();
    }
  }

  /// Windows treats `D:\Backups`, `D:\backups\` and `D:/backups` as the
  /// same folder. Using the raw string as the lock key allowed upload
  /// and cleanup to overlap on those aliases.
  static String lockKey(String path) {
    var key = path.trim().replaceAll('/', r'\');
    while (key.length > 3 && key.endsWith(r'\')) {
      key = key.substring(0, key.length - 1);
    }
    return key.toLowerCase();
  }
}
