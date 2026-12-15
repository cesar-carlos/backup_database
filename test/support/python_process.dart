import 'dart:io';

/// Use the Windows launcher when installed, or a standalone Python 3.
Future<Process> startPython(List<String> arguments) async {
  if (!Platform.isWindows) return Process.start('python3', arguments);
  try {
    return await Process.start('py', ['-3', ...arguments]);
  } on ProcessException catch (error) {
    if (error.errorCode != 2) rethrow;
    return Process.start('python', arguments);
  }
}
