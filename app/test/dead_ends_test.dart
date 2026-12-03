import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:night_drop/l10n/app_localizations.dart';
import 'package:night_drop/src/app.dart';
import 'package:night_drop/src/core/app_locale.dart';
import 'package:night_drop/src/core/media_cache.dart';
import 'package:night_drop/src/core/mock_nightdrop_core.dart';
import 'package:night_drop/src/core/models.dart';
import 'package:night_drop/src/features/chat/chat_screen.dart' show formatBytes;
import 'package:night_drop/src/features/groups/group_screens.dart';
import 'package:night_drop/src/features/pairing/pairing_screen.dart';

/// A core whose relay cannot be reached the first time an invite is asked for.
class _FlakyInviteCore extends MockNightdropCore {
  int asked = 0;

  @override
  Future<PairingInvite> createInvite() {
    asked++;
    if (asked == 1) return Future.error(Exception('relay unreachable'));
    return super.createInvite();
  }
}

Widget _host(MockNightdropCore core, Widget child) => NightdropScope(
      core: core,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    );

void main() {
  tearDown(() => AppLocale.current.value = AppLocale.english);

  test('a failed decrypt is forgotten, so the next look tries again', () async {
    final cache = <String, Future<String>>{};
    var calls = 0;
    Future<String> attempt() => MediaCache.remember(cache, 'm1', () async {
          calls++;
          if (calls == 1) throw Exception('not yet');
          return 'ok';
        });

    await expectLater(attempt(), throwsException);
    await Future<void>.delayed(Duration.zero);
    expect(cache.containsKey('m1'), isFalse);
    expect(await attempt(), 'ok');
    expect(await attempt(), 'ok');
    expect(calls, 2, reason: 'a success stays cached');
  });

  test('sizes are written in the app language', () {
    expect(formatBytes(3 * 1024 * 1024), '3.0 MB');
    AppLocale.current.value = AppLocale.russian;
    expect(formatBytes(3 * 1024 * 1024), '3.0 МБ');
    expect(formatBytes(500), '500 Б');
  });

  testWidgets('a group that no longer exists says so instead of a blank page', (tester) async {
    final core = MockNightdropCore();
    await tester.runAsync(core.createIdentity);
    await tester.pumpWidget(_host(core, const GroupChatScreen(groupId: 'gone')));
    await tester.pumpAndSettle();
    expect(find.text('This group no longer exists.'), findsOneWidget);
  });

  testWidgets('an invite that could not be made shows why and can be retried', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final core = _FlakyInviteCore();
    await tester.runAsync(core.createIdentity);
    await tester.pumpWidget(_host(core, const PairingScreen()));
    await tester.pump();
    await tester.pump();

    expect(find.byKey(const ValueKey('invite-retry')), findsOneWidget);
    expect(find.textContaining('relay unreachable'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('invite-retry')));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(find.byKey(const ValueKey('invite-retry')), findsNothing);
    expect(core.asked, 2);
  });
}
