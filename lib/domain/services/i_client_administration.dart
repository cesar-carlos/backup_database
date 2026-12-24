import 'package:backup_database/domain/entities/connection/connected_client.dart';
import 'package:backup_database/domain/services/i_socket_server_lifecycle.dart';

abstract interface class IClientAdministration
    implements ISocketServerLifecycle {
  Future<void> stop();
  Future<List<ConnectedClient>> getConnectedClients();
  Future<void> disconnectClient(String clientId);
}
