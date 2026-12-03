import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:night_drop/src/core/app_look.dart';
import 'package:night_drop/src/theme/cyberdog.dart';
import 'package:night_drop/src/theme/theme.dart';

/// WCAG contrast ratio between two opaque colours.
double _contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  tearDown(() => AppLook.current.value = Look.light);

  test('the light look is the default', () {
    expect(AppLook.current.value, Look.light);
    expect(CyberDog.panel, const Color(0xFFFFFFFF));
    expect(CyberDog.square, isFalse);
  });

  for (final look in Look.values) {
    test('${look.name}: text and controls stay readable', () {
      AppLook.current.value = look;
      final scheme = nightdropTheme().colorScheme;
      expect(_contrast(scheme.onSurface, scheme.surface), greaterThan(7), reason: 'body text');
      expect(_contrast(scheme.onSurface, CyberDog.panel), greaterThan(7), reason: 'text on panels');
      expect(_contrast(scheme.onSurfaceVariant, CyberDog.panel), greaterThan(4.5), reason: 'secondary text');
      // Button labels are short and bold: 4:1 is enough for them.
      expect(_contrast(scheme.onPrimary, scheme.primary), greaterThan(4), reason: 'buttons');
      expect(_contrast(Colors.white, CyberDog.outgoing.colors.last), greaterThan(4.5), reason: 'own messages');
      // Icons are graphics, for which 3:1 is the line.
      expect(_contrast(CyberDog.accentLight, CyberDog.panel), greaterThan(3), reason: 'icons');
    });
  }

  test('each look but the light one is square and has its own colours', () {
    final panels = <Color>{};
    for (final look in Look.values) {
      AppLook.current.value = look;
      expect(CyberDog.square, look != Look.light);
      panels.add(CyberDog.accent);
    }
    expect(panels.length, Look.values.length, reason: 'no two looks share an accent');
  });

  test('Terminal is the dark look', () {
    AppLook.current.value = Look.terminal;
    expect(nightdropTheme().colorScheme.brightness, Brightness.dark);
  });

  testWidgets('a look draws square avatars with its own logo', (tester) async {
    AppLook.current.value = Look.field;
    await tester.pumpWidget(MaterialApp(
      theme: nightdropTheme(),
      home: const Center(child: CyberDogAvatar(seed: 'x', label: 'karlson')),
    ));
    final box = tester.widget<Container>(find.descendant(
        of: find.byType(CyberDogAvatar), matching: find.byType(Container)).first);
    expect((box.decoration! as BoxDecoration).shape, BoxShape.rectangle);
    final logo = tester.widget<Image>(find.byType(Image));
    expect((logo.image as AssetImage).assetName, 'assets/brand/logo-icon-field.png');
  });
}
