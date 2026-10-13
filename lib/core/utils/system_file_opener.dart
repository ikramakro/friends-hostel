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
      if (Platform.isMacOS) {
        var result = await Process.run('open', [path]);
        if (result.exitCode != 0) {
          result = await Process.run('open', ['-a', 'Preview', path]);
        }
        return _failed(result, 'Could not open the file');
      }
      if (Platform.isWindows) {
        final result = await Process.run('cmd', ['/c', 'start', '', path]);
        return _failed(result, 'Could not open the file');
      }
      final result = await Process.run('xdg-open', [path]);
      return _failed(result, 'Could not open the file');
    } catch (e) {
      return 'Could not open the file: $e';
    }
  }

  /// Sends [path] to the system print dialog / default printer.
  static Future<String?> printFile(String path) async {
    if (!File(path).existsSync()) {
      return 'File no longer exists at:\n$path';
    }
    try {
      if (Platform.isMacOS) {
        var result = await Process.run('open', ['-p', path]);
        if (result.exitCode != 0) {
          result = await Process.run('open', ['-a', 'Preview', path]);
          if (result.exitCode != 0) {
            return _failed(result, 'Could not print the file') ??
                'Could not print the file.';
          }
          return null;
        }
        return null;
      }
      if (Platform.isWindows) {
        final escaped = path.replaceAll("'", "''");
        final result = await Process.run('powershell', [
          '-NoProfile',
          '-NonInteractive',
          '-Command',
          "Start-Process -LiteralPath '$escaped' -Verb Print",
        ]);
        if (result.exitCode != 0) {
          return await open(path);
        }
        return null;
      }
      var result = await Process.run('lp', [path]);
      if (result.exitCode != 0) {
        result = await Process.run('xdg-open', [path]);
        return _failed(result, 'Could not print the file');
      }
      return null;
    } catch (e) {
      return 'Could not print the file: $e';
    }
  }

  /// Opens an http(s) URL in the default browser. Returns null on success.
  static Future<String?> openUri(String uri) async {
    final parsed = Uri.tryParse(uri.trim());
    if (parsed == null ||
        !(parsed.isScheme('http') || parsed.isScheme('https'))) {
      return 'Not a valid web link.';
    }
    try {
      final ProcessResult result;
      if (Platform.isMacOS) {
        result = await Process.run('open', [parsed.toString()]);
      } else if (Platform.isWindows) {
        result = await Process.run(
          'cmd',
          ['/c', 'start', '', parsed.toString()],
        );
      } else {
        result = await Process.run('xdg-open', [parsed.toString()]);
      }
      return _failed(result, 'Could not open the link');
    } catch (e) {
      return 'Could not open the link: $e';
    }
  }

  static String? _failed(ProcessResult result, String prefix) {
    if (result.exitCode == 0) return null;
    final detail = '${result.stderr}'.trim();
    if (detail.isEmpty) {
      return '$prefix (exit ${result.exitCode}).';
    }
    return '$prefix (exit ${result.exitCode}): $detail';
  }
}
