class RemoteUploadStaging {
  RemoteUploadStaging._();

  static const suffix = '.uploading';

  static String nameFor(String finalName) => '$finalName$suffix';

  static bool isStagingName(String name) => name.toLowerCase().endsWith(suffix);
}
