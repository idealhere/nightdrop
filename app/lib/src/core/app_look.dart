import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// The app's look: the light one, or Desert, the sepia pixel version. Remembered in a small file
/// in the app's private directory, like the language.
class AppLook {
  AppLook._();

  static final ValueNotifier<bool> desert = ValueNotifier<bool>(false);

  static Future<File> _file() async =>
      File('${(await getApplicationSupportDirectory()).path}/look');

  /// Restore the saved choice. Any failure keeps the light look: it must never block startup.
  static Future<void> load() async {
    try {
      desert.value = (await (await _file()).readAsString()).trim() == 'desert';
    } catch (_) {}
  }

  static Future<void> setDesert(bool on) async {
    desert.value = on;
    try {
      await (await _file()).writeAsString(on ? 'desert' : 'light');
    } catch (_) {}
  }
}
