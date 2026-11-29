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
  tearDown(() => AppLook.desert.value = false);

  test('the light look is the default', () {
    expect(AppLook.desert.value, isFalse);
    expect(CyberDog.panel, const Color(0xFFFFFFFF));
  });

  test('Desert turns the tokens and the theme sepia, and keeps text readable', () {
    AppLook.desert.value = true;
    final scheme = nightdropTheme().colorScheme;
    expect(CyberDog.panel, const Color(0xFFF6ECD6));
    expect(scheme.surface, const Color(0xFFEBDCBC));
    expect(_contrast(scheme.onSurface, scheme.surface), greaterThan(7));
    expect(_contrast(scheme.onSurfaceVariant, CyberDog.panel), greaterThan(4.5));
    expect(_contrast(scheme.onPrimary, scheme.primary), greaterThan(4.5));
    expect(_contrast(Colors.white, CyberDog.outgoing.colors.last), greaterThan(4.5));
    expect(_contrast(CyberDog.accentLight, CyberDog.panel), greaterThan(4.5));
  });

  testWidgets('Desert draws square avatars with its own picture', (tester) async {
    AppLook.desert.value = true;
    await tester.pumpWidget(MaterialApp(
      theme: nightdropTheme(),
      home: const Center(child: CyberDogAvatar(seed: 'x', label: 'karlson')),
    ));
    final box = tester.widget<Container>(find.descendant(
        of: find.byType(CyberDogAvatar), matching: find.byType(Container)).first);
    expect((box.decoration! as BoxDecoration).shape, BoxShape.rectangle);
    final logo = tester.widget<Image>(find.byType(Image));
    expect((logo.image as AssetImage).assetName, 'assets/brand/logo-icon-desert.png');
  });
}
