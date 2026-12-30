import 'package:uuid/uuid.dart';

class RemoteUploadStaging {
  RemoteUploadStaging._();

  static const suffix = '.uploading';

  static String nameFor(String finalName) =>
      '$finalName.${const Uuid().v4()}$suffix';

  // The same Dropbox checkpoint must resolve to the same remote file
  // even if finish succeeded and the process died before publication.
  static String resumableName(String finalName, String contentHash) {
    final id = const Uuid().v5(
      Namespace.url.value,
      '${finalName.toLowerCase()}:$contentHash',
    );
    return '$finalName.$id$suffix';
  }

  static bool isStagingName(String name) => name.toLowerCase().endsWith(suffix);
}
