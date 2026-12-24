import 'package:backup_database/core/di/service_locator.dart';
import 'package:backup_database/domain/services/i_process_runner.dart';
import 'package:backup_database/domain/services/i_scheduler_service.dart';
import 'package:backup_database/domain/services/i_single_instance_ipc_client.dart';
import 'package:backup_database/domain/services/i_single_instance_service.dart';
import 'package:backup_database/domain/services/i_windows_message_box.dart';
import 'package:backup_database/infrastructure/external/process/process_service.dart';
import 'package:backup_database/infrastructure/external/system/single_instance_ipc_client.dart';
import 'package:backup_database/infrastructure/external/system/single_instance_service.dart';
import 'package:backup_database/infrastructure/external/system/windows_message_box.dart';
import 'package:backup_database/infrastructure/external/system/windows_service/windows_service_presence_probe.dart';
import 'package:backup_database/infrastructure/socket/client/connection_manager.dart';
import 'package:backup_database/infrastructure/socket/server/socket_server_service.dart';

/// Composição usada antes do registro no GetIt e durante o encerramento parcial.
abstract final class BootRuntime {
  static ISingleInstanceService get instance => SingleInstanceService();
  static void selectAdministrativeUi() =>
      SingleInstanceService.selectAdministrativeUi();
  static ISingleInstanceIpcClient get ipcClient =>
      SingleInstanceIpcClient(ipc: SingleInstanceService().ipcService);
  static IWindowsMessageBox get messageBox => const WindowsMessageBox();

  static Future<(ServicePresenceResult, List<String>)> probeService() async {
    final probe = WindowsServicePresenceProbe();
    final result = await probe.resolve();
    return (result, List.of(probe.diagnostics));
  }

  static ISchedulerService? get scheduler =>
      SingleInstanceService().ipcService.scheduler;
  static set scheduler(ISchedulerService? value) {
    SingleInstanceService().ipcService.scheduler = value;
  }

  static IProcessRunner get processRunner => getIt<ProcessService>();

  static Future<void> Function()? captureReconnectAction() =>
      getIt.isRegistered<ConnectionManager>()
      ? getIt<ConnectionManager>().captureReconnectAction()
      : null;

  static Future<void> stopServer() async {
    if (getIt.isRegistered<SocketServerService>()) {
      await getIt<SocketServerService>().stop();
    }
  }

  static Future<void> disconnect() async {
    if (getIt.isRegistered<ConnectionManager>()) {
      await getIt<ConnectionManager>().disconnect();
    }
  }
}
