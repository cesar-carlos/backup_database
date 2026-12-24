import 'dart:async';

import 'package:backup_database/domain/entities/connection/connected_client.dart';
import 'package:backup_database/domain/services/i_client_administration.dart';
import 'package:backup_database/infrastructure/protocol/message.dart';

abstract class SocketServerService implements IClientAdministration {
  @override
  Future<void> start({int port = 9527});
  @override
  Future<void> stop();
  Future<void> restart();
  @override
  bool get isRunning;
  @override
  int get port;
  Stream<Message> get messageStream;
  @override
  Future<List<ConnectedClient>> getConnectedClients();
  @override
  Future<void> disconnectClient(String clientId);
  Future<void> broadcastToAll(Message message);
  Future<void> sendToClient(String clientId, Message message);
}
