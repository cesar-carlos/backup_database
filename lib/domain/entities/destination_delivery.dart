/// A single destination in a backup run. No credentials or remote URLs.
class DestinationDelivery {
  const DestinationDelivery({
    required this.id,
    required this.name,
    required this.attempts,
    required this.elapsedMs,
    required this.confirmed,
    required this.bytes,
    this.revision,
    this.destinationKey,
  });

  final String id;
  final String name;
  final int attempts;
  final int elapsedMs;
  final bool confirmed;
  final int bytes;
  final int? revision;
  final String? destinationKey;

  double? get mbPerSecond => !confirmed || elapsedMs <= 0 || bytes <= 0
      ? null
      : bytes * 1000 / (elapsedMs * 1024 * 1024);

  Map<String, Object> toJson() => {
    'id': id,
    'name': name,
    'attempts': attempts,
    'elapsedMs': elapsedMs,
    'confirmed': confirmed,
    'bytes': bytes,
    'revision': ?revision,
    'destinationKey': ?destinationKey,
  };

  static List<DestinationDelivery> parseList(Object? value) {
    if (value is! List) return const [];
    return [
      for (final row in value)
        if (row case {
          'id': final String id,
          'name': final String name,
          'attempts': final int attempts,
          'elapsedMs': final int elapsedMs,
          'confirmed': final bool confirmed,
          'bytes': final int bytes,
        })
          DestinationDelivery(
            id: id,
            name: name,
            attempts: attempts,
            elapsedMs: elapsedMs,
            confirmed: confirmed,
            bytes: bytes,
            destinationKey: row['destinationKey'] is String
                ? row['destinationKey'] as String
                : null,
            revision: row['revision'] is int ? row['revision'] as int : null,
          ),
    ];
  }
}
