import 'dart:async';
import 'dart:io';

import 'package:backup_database/infrastructure/protocol/file_transfer_messages.dart';
import 'package:backup_database/infrastructure/socket/client/client_rpc_transport.dart';
import 'package:backup_database/infrastructure/socket/client/file_transfer_resume_metadata_store.dart';
import 'package:backup_database/infrastructure/socket/client/remote_file_transfer_client.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

class _DelayedStore extends FileTransferResumeMetadataStore {
  _DelayedStore(this.locked);
  final bool locked;
  final started = Completer<void>();
  final release = Completer<void>();
  bool written = false;
  bool deletedWhileWriting = false;

  @override
  Future<void> write(
    String outputPath,
    FileTransferResumeMetadata metadata,
  ) async {
    started.complete();
    await release.future;
    await super.write(outputPath, metadata);
    written = true;
  }

  @override
  Future<void> delete(String outputPath) async {
    if (started.isCompleted) {
      deletedWhileWriting = !written;
      if (locked || !written) {
        throw FileSystemException(
          'sharing violation',
          outputPath,
          const OSError('busy', 32),
        );
      }
    }
    await super.delete(outputPath);
  }
}

void main() {
  for (final locked in [false, true]) {
    test(
      'should finish a verified download after pending metadata writes, locked=$locked',
      () async {
        final root = await Directory.systemTemp.createTemp('transfer_order_');
        addTearDown(() => root.delete(recursive: true));
        final output = File(p.join(root.path, 'backup.bak'));
        final store = _DelayedStore(locked);
        final sent = Completer<int>();
        final client = RemoteFileTransferClient(
          rpc: ClientRpcTransport(),
          isConnected: () => true,
          send: (message) async => sent.complete(message.header.requestId),
          isResumeSupported: () => true,
          resumeMetadataStore: store,
          idleTimeout: const Duration(seconds: 10),
        );
        final download = client.requestFile(
          filePath: 'remote/run/backup.bak',
          outputPath: output.path,
        );
        final id = await sent.future;
        final state = client.transferFor(id)!;
        final bytes = [1, 2, 3];
        final writing = client.handleMessage(
          id,
          createFileTransferStartMetadataMessage(
            requestId: id,
            fileName: 'backup.bak',
            fileSize: bytes.length,
            totalChunks: 1,
            hash: sha256.convert(bytes).toString(),
          ),
          state,
        );
        await store.started.future;
        state.fileSink.add(bytes);
        await client.handleMessage(
          id,
          createFileTransferCompleteMessage(requestId: id),
          state,
        );
        try {
          for (var i = 0; i < 200 && !await output.exists(); i++) {
            await Future<void>.delayed(const Duration(milliseconds: 10));
          }
          expect(await output.readAsBytes(), bytes);
          expect(state.completer.isCompleted, isFalse);
        } finally {
          store.release.complete();
          await writing;
        }
        expect((await download).isSuccess(), isTrue);
        expect(store.deletedWhileWriting, isFalse);
        expect(await store.read(output.path), locked ? isNotNull : isNull);
        expect(client.hasActiveTransfers, isFalse);
      },
    );
  }
}
