import 'dart:io';

import 'package:backup_database/core/utils/logger_service.dart';
import 'package:sqlite3/sqlite3.dart';

/// Applied in the background database isolate, before Drift opens/migrates.
/// WAL permits UI reads during service writes; busy_timeout serializes writers.
void configureSharedDatabase(
  Database database, {
  bool synchronizeWindowsPermissions = false,
  void Function(String) synchronizeSidecarAccess =
      synchronizeDatabaseSidecarAccess,
  void Function(String) grantInteractiveWriteAccess =
      grantInteractiveSqliteWriteAccess,
}) {
  database.execute('PRAGMA busy_timeout = 5000');
  if (Platform.isLinux) {
    // The native sleep can return early under the Flutter Linux runtime.
    // Bound retries by elapsed time rather than SQLite's accumulated delays.
    Stopwatch? wait;
    database.busyHandler = (count) {
      if (count == 0) wait = Stopwatch()..start();
      final remaining = 5000 - wait!.elapsedMilliseconds;
      if (remaining <= 0) return false;
      sleep(Duration(milliseconds: remaining < 20 ? remaining : 20));
      return wait!.elapsedMilliseconds < 5000;
    };
  }
  database.execute('PRAGMA journal_mode = WAL');
  if (!Platform.isWindows || !synchronizeWindowsPermissions) return;
  final path =
      database
              .select('PRAGMA database_list')
              .firstWhere((row) => row['name'] == 'main')['file']
          as String;
  if (path.isEmpty) return;
  // Materialize WAL/SHM under the executor account before aligning ACLs.
  // Authenticated Users get Modify so the administrative UI (non-elevated)
  // can write the machine-scope database. Owner/SACL are never copied, and
  // Everyone is never added.
  database.execute('BEGIN IMMEDIATE');
  try {
    try {
      grantInteractiveWriteAccess(path);
      synchronizeSidecarAccess(path);
    } on Object catch (error, stackTrace) {
      // ACL alignment improves UI access, but is not a prerequisite for the
      // executor to keep backing up. Retain existing permissions on failure.
      LoggerService.warning(
        'Não foi possível alinhar as permissões SQLite da interface. '
        'O serviço continuará; a interface pode ter acesso negado.',
        error,
        stackTrace,
      );
    }
  } finally {
    database.execute('ROLLBACK');
  }
}

/// Grants Authenticated Users Modify on the database file and its directory.
///
/// ProgramData defaults give `BUILTIN\Users` only Read & Execute on files
/// created by LocalSystem. The administrative UI then opens the SQLite file
/// and fails on the first write with `SqliteException(8)` (readonly).
void grantInteractiveSqliteWriteAccess(String databasePath) {
  final result = Process.runSync(
    'powershell.exe',
    [
      '-NoProfile',
      '-NonInteractive',
      '-WindowStyle',
      'Hidden',
      '-Command',
      r'''
$ErrorActionPreference = 'Stop'
$path = $env:BACKUP_DATABASE_ACL_SOURCE
$authUsers = New-Object System.Security.Principal.SecurityIdentifier 'S-1-5-11'
$modify = [System.Security.AccessControl.FileSystemRights]::Modify
$allow = [System.Security.AccessControl.AccessControlType]::Allow
$inherit = [System.Security.AccessControl.InheritanceFlags]::ContainerInherit -bor [System.Security.AccessControl.InheritanceFlags]::ObjectInherit
$propagate = [System.Security.AccessControl.PropagationFlags]::None

function Test-HasModify($acl) {
  foreach ($rule in $acl.GetAccessRules($true, $true, [System.Security.Principal.SecurityIdentifier])) {
    if ($rule.IdentityReference -ne $authUsers) { continue }
    if ($rule.AccessControlType -ne $allow) { continue }
    if (($rule.FileSystemRights -band $modify) -eq $modify) { return $true }
  }
  return $false
}

function Grant-FileModify([string]$target) {
  if (-not [System.IO.File]::Exists($target)) { return }
  $acl = [System.IO.File]::GetAccessControl($target)
  if (Test-HasModify $acl) { return }
  $rule = New-Object System.Security.AccessControl.FileSystemAccessRule($authUsers, $modify, $allow)
  $acl.AddAccessRule($rule) | Out-Null
  [System.IO.File]::SetAccessControl($target, $acl)
}

function Grant-DirectoryModify([string]$target) {
  if (-not [System.IO.Directory]::Exists($target)) { return }
  $acl = [System.IO.Directory]::GetAccessControl($target)
  if (Test-HasModify $acl) { return }
  $rule = New-Object System.Security.AccessControl.FileSystemAccessRule($authUsers, $modify, $inherit, $propagate, $allow)
  $acl.AddAccessRule($rule) | Out-Null
  [System.IO.Directory]::SetAccessControl($target, $acl)
}

Grant-FileModify $path
$dir = [System.IO.Path]::GetDirectoryName($path)
if ($dir) { Grant-DirectoryModify $dir }
''',
    ],
    environment: {'BACKUP_DATABASE_ACL_SOURCE': databasePath},
  );
  if (result.exitCode != 0) {
    throw StateError(
      'Não foi possível conceder escrita SQLite à interface: ${result.stderr}',
    );
  }
}

void synchronizeDatabaseSidecarAccess(String databasePath) {
  final result = Process.runSync(
    'powershell.exe',
    [
      '-NoProfile',
      '-NonInteractive',
      '-WindowStyle',
      'Hidden',
      '-Command',
      r'''
$ErrorActionPreference = 'Stop'
$path = $env:BACKUP_DATABASE_ACL_SOURCE
$section = [System.Security.AccessControl.AccessControlSections]::Access
$source = ([System.IO.File]::GetAccessControl($path)).GetSecurityDescriptorSddlForm($section)
foreach ($suffix in @('-wal', '-shm')) {
  $target = $path + $suffix
  if ([System.IO.File]::Exists($target)) {
    $acl = [System.IO.File]::GetAccessControl($target)
    if ($acl.GetSecurityDescriptorSddlForm($section) -ne $source) {
      $acl.SetSecurityDescriptorSddlForm($source, $section)
      [System.IO.File]::SetAccessControl($target, $acl)
    }
  }
}
''',
    ],
    environment: {'BACKUP_DATABASE_ACL_SOURCE': databasePath},
  );
  if (result.exitCode != 0) {
    throw StateError(
      'Não foi possível preservar as permissões dos arquivos SQLite auxiliares: ${result.stderr}',
    );
  }
}
