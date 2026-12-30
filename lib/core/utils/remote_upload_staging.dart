import 'package:uuid/uuid.dart';

class RemoteUploadStaging {
  RemoteUploadStaging._();

  static const suffix = '.uploading';

  static String nameFor(String finalName) =>
      '$finalName.${const Uuid().v4()}$suffix';

  static bool isStagingName(String name) => name.toLowerCase().endsWith(suffix);
}
