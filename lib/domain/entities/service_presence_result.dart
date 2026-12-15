enum WindowsServicePresence { absent, installed, unknown }

class ServicePresenceResult {
  const ServicePresenceResult(this.presence, {this.errorCode});

  /// Only OpenService's ERROR_SERVICE_DOES_NOT_EXIST proves absence.
  /// In particular, access denied and marked-for-delete are not absence.
  factory ServicePresenceResult.fromOpenServiceError(int errorCode) =>
      ServicePresenceResult(
        errorCode == 1060
            ? WindowsServicePresence.absent
            : WindowsServicePresence.unknown,
        errorCode: errorCode,
      );

  final WindowsServicePresence presence;
  final int? errorCode;
}
