class RouteNames {
  static const String dashboard = '/';
  static const String sqlServerConfig = '/sql-server';
  static const String sybaseConfig = '/sybase';
  static const String destinations = '/destinations';
  static const String schedules = '/schedules';
  static const String logs = '/logs';
  static const String notifications = '/notifications';
  static const String settings = '/settings';
  static const String settingsTabQueryKey = 'tab';
  static const String settingsWindowsServiceTab = 'windows-service';
  static String get settingsWindowsService =>
      '$settings?$settingsTabQueryKey=$settingsWindowsServiceTab';
  static const String serverSettings = '/server-settings';
  static const String serverLogin = '/server-login';
  static const String remoteSchedules = '/remote-schedules';
  static const String remoteDatabaseConfigs = '/remote-databases';
  static const String connectionLogs = '/connection-logs';

  static const String dashboardName = 'dashboard';
  static const String sqlServerConfigName = 'sql-server-config';
  static const String sybaseConfigName = 'sybase-config';
  static const String destinationsName = 'destinations';
  static const String schedulesName = 'schedules';
  static const String logsName = 'logs';
  static const String notificationsName = 'notifications';
  static const String settingsName = 'settings';
  static const String serverSettingsName = 'server-settings';
  static const String serverLoginName = 'server-login';
  static const String remoteSchedulesName = 'remote-schedules';
  static const String remoteDatabaseConfigsName = 'remote-databases';
  static const String connectionLogsName = 'connection-logs';
}
