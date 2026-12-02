import 'dart:async';

import 'package:backup_database/application/providers/windows_service_provider.dart';
import 'package:backup_database/core/constants/route_names.dart';
import 'package:backup_database/core/constants/windows_service_constants.dart';
import 'package:backup_database/core/l10n/app_locale_string.dart';
import 'package:backup_database/core/theme/tokens/tokens.dart';
import 'package:backup_database/presentation/widgets/common/common.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AdministrativeExecutorBanner extends StatefulWidget {
  const AdministrativeExecutorBanner({super.key});

  @override
  State<AdministrativeExecutorBanner> createState() =>
      _AdministrativeExecutorBannerState();
}

class _AdministrativeExecutorBannerState
    extends State<AdministrativeExecutorBanner> {
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_refreshStatus());
      _schedulePoll();
    });
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }

  WindowsServiceProvider? _windowsServiceProvider({required bool listen}) {
    try {
      return Provider.of<WindowsServiceProvider>(context, listen: listen);
    } on ProviderNotFoundException {
      return null;
    }
  }

  Future<void> _refreshStatus() async {
    final provider = _windowsServiceProvider(listen: false);
    if (provider == null || provider.isLoading) return;
    await provider.checkStatus(forceRefresh: true);
  }

  void _schedulePoll() {
    _pollTimer?.cancel();
    if (!mounted) return;
    final provider = _windowsServiceProvider(listen: false);
    final interval =
        provider != null && (provider.isStartPending || provider.isStarting)
        ? WindowsServiceConstants.uiStartingPollInterval
        : WindowsServiceConstants.uiStatusPollInterval;
    _pollTimer = Timer(interval, () async {
      if (!mounted) return;
      await _refreshStatus();
      if (mounted) _schedulePoll();
    });
  }

  Future<void> _startService() async {
    final provider = _windowsServiceProvider(listen: false);
    if (provider == null) return;
    final started = await provider.startService();
    if (!mounted) return;
    _schedulePoll();
    if (started) return;
    context.go(RouteNames.settingsWindowsService);
  }

  @override
  Widget build(BuildContext context) {
    final provider = _windowsServiceProvider(listen: true);
    final status = provider?.status;
    final isInstalled = status?.isInstalled ?? false;
    final isRunning = provider?.isRunning ?? false;
    final isStartPending = provider?.isStartPending ?? false;
    final isStarting = provider?.isStarting ?? false;
    final isWaitingForUac = provider?.isWaitingForUac ?? false;
    final showStopped = status != null && isInstalled && !isRunning;
    final canStart =
        provider != null &&
        showStopped &&
        !isStartPending &&
        !isStarting &&
        !provider.isLoading;

    final InfoBarSeverity severity;
    final String title;
    final String content;
    final Widget? action;
    if (showStopped && (isStartPending || isStarting || isWaitingForUac)) {
      severity = InfoBarSeverity.warning;
      title = appLocaleString(
        context,
        'Serviço Windows iniciando',
        'Windows service is starting',
      );
      content = appLocaleString(
        context,
        'Aguarde o serviço ficar em execução antes de iniciar um backup.',
        'Wait until the service is running before starting a backup.',
      );
      action = null;
    } else if (showStopped) {
      severity = InfoBarSeverity.error;
      title = appLocaleString(
        context,
        'Serviço Windows parado',
        'Windows service is stopped',
      );
      final startError = provider?.error;
      content = startError != null && startError.isNotEmpty
          ? startError
          : appLocaleString(
              context,
              'Os backups não serão executados enquanto o serviço estiver '
                  'parado. Use Iniciar ou abra Configurações > Serviço Windows.',
              'Backups will not run while the service is stopped. Use Start '
                  'or open Settings > Windows service.',
            );
      action = AppButton.primary(
        label: appLocaleString(context, 'Iniciar', 'Start'),
        onPressed: canStart ? () => unawaited(_startService()) : null,
        isLoading: isStarting || isWaitingForUac,
        loadingLabel: appLocaleString(context, 'Iniciando', 'Starting'),
      );
    } else {
      severity = InfoBarSeverity.info;
      title = appLocaleString(
        context,
        'Interface administrativa',
        'Administrative interface',
      );
      content = appLocaleString(
        context,
        'Os backups são executados pelo serviço do Windows. '
            'Fechar esta janela não interrompe o serviço.',
        'Backups run in the Windows service. '
            'Closing this window does not stop the service.',
      );
      action = null;
    }

    return Padding(
      padding: AppSpacing.paddingSm,
      child: InfoBar(
        title: Text(title),
        content: Text(content),
        severity: severity,
        action: action,
      ),
    );
  }
}
