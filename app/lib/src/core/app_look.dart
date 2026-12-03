import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'app_locale.dart';

/// The app's looks. Light is the default; the others match the versions of the site.
enum Look { light, desert, terminal, field, arctic }

/// The chosen look, remembered in a small file in the app's private directory, like the language.
class AppLook {
  AppLook._();

  static final ValueNotifier<Look> current = ValueNotifier<Look>(Look.light);

  /// The look's name as the settings show it.
  static String label(Look look) => switch (look) {
        Look.light => AppLocale.pick('Light', 'Светлое'),
        Look.desert => AppLocale.pick('Desert', 'Пустыня'),
        Look.terminal => AppLocale.pick('Terminal', 'Терминал'),
        Look.field => AppLocale.pick('Field', 'Полевое'),
        Look.arctic => AppLocale.pick('Arctic', 'Арктика'),
      };

  /// One line under the name in the picker.
  static String hint(Look look) => switch (look) {
        Look.light => AppLocale.pick('White and silver, blue accent', 'Белое и серебро, синий акцент'),
        Look.desert => AppLocale.pick('Sepia pixel art', 'Сепия, пиксельная графика'),
        Look.terminal => AppLocale.pick('Dark, green phosphor, monospaced', 'Тёмное, зелёный люминофор'),
        Look.field => AppLocale.pick('Khaki and olive, signal orange', 'Хаки и олива, сигнальный оранжевый'),
        Look.arctic => AppLocale.pick('Snow and ice, signal red', 'Снег и лёд, красный сигнал'),
      };

  static Future<File> _file() async =>
      File('${(await getApplicationSupportDirectory()).path}/look');

  /// Restore the saved choice. Any failure keeps the light look: it must never block startup.
  static Future<void> load() async {
    try {
      final name = (await (await _file()).readAsString()).trim();
      current.value = Look.values.firstWhere((l) => l.name == name, orElse: () => Look.light);
    } catch (_) {}
  }

  static Future<void> set(Look look) async {
    current.value = look;
    try {
      await (await _file()).writeAsString(look.name);
    } catch (_) {}
  }
}
