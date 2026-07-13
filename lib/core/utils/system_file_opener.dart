import 'dart:io';

/// Opens a file with the operating system's default application.
///
/// Uses the platform launcher (`open` on macOS, `explorer` on Windows,
/// `xdg-open` on Linux) so no extra plugin dependency is required for a
/// desktop-only app.
class SystemFileOpener {
  SystemFileOpener._();

  /// Returns null on success, or an error message describing why it failed.
  static Future<String?> open(String path) async {
    if (!File(path).existsSync()) {
      return 'File no longer exists at:\n$path';
    }
    try {
      final ProcessResult result;
      if (Platform.isMacOS) {
        result = await Process.run('open', [path]);
      } else if (Platform.isWindows) {
        result = await Process.run('cmd', ['/c', 'start', '', path]);
      } else {
        result = await Process.run('xdg-open', [path]);
      }
      if (result.exitCode != 0) {
        return 'Could not open the file (exit ${result.exitCode}).';
      }
      return null;
    } catch (e) {
      return 'Could not open the file: $e';
    }
  }
}
