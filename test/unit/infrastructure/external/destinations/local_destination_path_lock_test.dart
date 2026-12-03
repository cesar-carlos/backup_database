import 'package:backup_database/infrastructure/external/destinations/local/local_destination_path_lock.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LocalDestinationPathLock.lockKey', () {
    test('treats Windows path aliases as the same destination', () {
      expect(
        LocalDestinationPathLock.lockKey(r'D:\Backups\'),
        LocalDestinationPathLock.lockKey(r'D:\backups'),
      );
      expect(
        LocalDestinationPathLock.lockKey('D:/Backups'),
        LocalDestinationPathLock.lockKey(r'D:\backups'),
      );
    });

    test('keeps distinct roots distinct', () {
      expect(
        LocalDestinationPathLock.lockKey(r'D:\backups'),
        isNot(LocalDestinationPathLock.lockKey(r'E:\backups')),
      );
    });
  });
}
