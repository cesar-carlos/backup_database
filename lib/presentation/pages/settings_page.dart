import 'package:backup_database/core/config/app_mode_policy.dart';
import 'package:backup_database/core/constants/route_names.dart';
import 'package:backup_database/core/l10n/app_locale_string.dart';
import 'package:backup_database/presentation/widgets/common/common.dart';
import 'package:backup_database/presentation/widgets/settings/general_settings_tab.dart';
import 'package:backup_database/presentation/widgets/settings/license_settings_tab.dart';
import 'package:backup_database/presentation/widgets/settings/service_settings_tab.dart';
import 'package:backup_database/presentation/widgets/settings/system_settings_tab.dart';
import 'package:fluent_ui/fluent_ui.dart';

const int _systemTabIndex = 0;
const int _serviceTabIndex = 2;

class SettingsPage extends StatefulWidget {
  const SettingsPage({this.initialTab, super.key});

  final String? initialTab;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late int _selectedTabIndex = _indexForTab(
    widget.initialTab,
    showServiceTab: !AppModePolicy.isClient,
  );

  static int _indexForTab(String? tab, {required bool showServiceTab}) {
    if (tab == RouteNames.settingsWindowsServiceTab && showServiceTab) {
      return _serviceTabIndex;
    }
    return _systemTabIndex;
  }

  @override
  Widget build(BuildContext context) {
    final showServiceTab = !AppModePolicy.isClient;
    final tabs = <Tab>[
      Tab(
        icon: const Icon(FluentIcons.system),
        text: Text(
          appLocaleString(context, 'Sistema', 'System'),
        ),
        body: const SystemSettingsTab(),
      ),
      Tab(
        icon: const Icon(FluentIcons.settings),
        text: Text(
          appLocaleString(context, 'Atualizacoes', 'Updates'),
        ),
        body: const GeneralSettingsTab(),
      ),
      if (showServiceTab)
        Tab(
          icon: const Icon(FluentIcons.server),
          text: Text(
            appLocaleString(
              context,
              'Serviço Windows',
              'Windows service',
            ),
          ),
          body: const ServiceSettingsTab(),
        ),
      Tab(
        icon: const Icon(FluentIcons.lock),
        text: Text(
          appLocaleString(context, 'Licenciamento', 'Licensing'),
        ),
        body: const LicenseSettingsTab(),
      ),
    ];
    final safeIndex = _selectedTabIndex.clamp(0, tabs.length - 1);

    return AppPageScaffold(
      title: appLocaleString(context, 'Configurações', 'Settings'),
      body: TabView(
        currentIndex: safeIndex,
        onChanged: (index) {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        tabs: tabs,
      ),
    );
  }
}
