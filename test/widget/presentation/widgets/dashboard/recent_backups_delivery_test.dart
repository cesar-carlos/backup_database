import 'dart:convert';

import 'package:backup_database/core/theme/app_theme.dart';
import 'package:backup_database/domain/entities/backup_history.dart';
import 'package:backup_database/domain/entities/backup_metrics.dart';
import 'package:backup_database/domain/entities/destination_delivery.dart';
import 'package:backup_database/presentation/widgets/dashboard/recent_backups_list.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final compact in [true, false]) {
    testWidgets(
      'shows each saved destination and effective speed, compact=$compact',
      (tester) async {
        await tester.binding.setSurfaceSize(
          compact ? const Size(800, 600) : const Size(1440, 900),
        );
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final metrics =
            BackupMetrics.forDelivery(
              backupType: 'full',
              fileSize: 2097152,
            ).copyWith(
              deliveries: const [
                DestinationDelivery(
                  id: 'a',
                  name: 'Destination A',
                  attempts: 2,
                  elapsedMs: 1000,
                  confirmed: true,
                  bytes: 2097152,
                ),
                DestinationDelivery(
                  id: 'b',
                  name: 'Destination B',
                  attempts: 3,
                  elapsedMs: 200,
                  confirmed: false,
                  bytes: 2097152,
                ),
              ],
            );
        final backup = BackupHistory(
          databaseName: 'Sample',
          databaseType: 'sqlServer',
          backupPath: 'sample.bak',
          fileSize: 2097152,
          status: BackupStatus.error,
          startedAt: DateTime(2026),
          metrics: BackupMetrics.fromJson(jsonEncode(metrics.toJson())),
        );
        await tester.pumpWidget(
          FluentApp(
            theme: compact
                ? AppTheme.lightFluentTheme
                : AppTheme.darkFluentTheme,
            home: Builder(
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(compact ? 1.4 : 1)),
                child: RecentBackupsList(backups: [backup]),
              ),
            ),
          ),
        );
        expect(find.textContaining('Destination A'), findsOneWidget);
        expect(find.textContaining('Destination B'), findsOneWidget);
        expect(find.textContaining('2.00 MB/s'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
