import 'package:hollylist_app/data/repositories/app_lock/app_lock_repository.dart';
import 'package:hollylist_app/data/repositories/reminders/reminder_repository.dart';
import 'package:hollylist_app/data/services/app_lock/app_lock_manager.dart';
import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/ui/app_lock/widgets/app_lock_gate.dart';
import 'package:hollylist_app/utils/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_app_lock_repository.dart';
import '../../fakes/fake_auth_manager.dart';
import '../../fakes/fake_reminder_repository.dart';

/// The current time of the tests.
DateTime _now = DateTime(2026, 12, 2, 12);

/// Shows a page with a secret and a field, behind the gate.
Future<ProviderContainer> pumpGate(
  WidgetTester tester, {
  FakeAppLockRepository? repository,
  AuthStatus authStatus = AuthStatus.authenticated,
}) async {
  /* High enough to show every button of the code */
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      appLockRepositoryProvider.overrideWithValue(
        repository ?? FakeAppLockRepository(code: '4821'),
      ),
      reminderRepositoryProvider.overrideWithValue(FakeReminderRepository()),
      authNotifierProvider.overrideWith(() => FakeAuthManager(authStatus)),
      clockProvider.overrideWithValue(() => _now),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        builder: (_, child) => AppLockGate(child: child!),
        home: const Scaffold(
          body: Column(children: [Text('Vélo pour Marie'), TextField()]),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();

  return container;
}

Future<void> typeCode(WidgetTester tester, String code) async {
  for (final digit in code.split('')) {
    await tester.tap(find.text(digit));
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

/// Leaves the application, then comes back a while later.
Future<void> leaveAndComeBack(WidgetTester tester, Duration absence) async {
  for (final state in [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }

  _now = _now.add(absence);

  for (final state in [
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
  await tester.pumpAndSettle();
}

void main() {
  group('AppLockGate', () {
    testWidgets('Hides every page until the right code is typed', (
      tester,
    ) async {
      await pumpGate(tester);
      expect(find.text('Vélo pour Marie'), findsNothing);

      await typeCode(tester, '0000');
      expect(find.text('Vélo pour Marie'), findsNothing);
      expect(find.text('Code incorrect. Encore 4 essais.'), findsOneWidget);

      await typeCode(tester, '4821');
      expect(find.text('Vélo pour Marie'), findsOneWidget);
    });

    testWidgets('Hides the pages from the screen readers too', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpGate(tester);

      expect(find.bySemanticsLabel('Vélo pour Marie'), findsNothing);

      await typeCode(tester, '4821');
      expect(find.bySemanticsLabel('Vélo pour Marie'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('Keeps what is being typed while the application is locked', (
      tester,
    ) async {
      final container = await pumpGate(tester);
      await typeCode(tester, '4821');
      await tester.enterText(find.byType(TextField), 'Un cadeau en cours');

      container.read(appLockManagerProvider.notifier).lock();
      await tester.pumpAndSettle();
      expect(find.text('Un cadeau en cours'), findsNothing);

      await typeCode(tester, '4821');
      expect(find.text('Un cadeau en cours'), findsOneWidget);
    });

    testWidgets('Takes the keyboard from the field being filled in', (
      tester,
    ) async {
      final container = await pumpGate(tester);
      await typeCode(tester, '4821');
      await tester.enterText(find.byType(TextField), 'Un cadeau');

      container.read(appLockManagerProvider.notifier).lock();
      await tester.pumpAndSettle();
      for (final key in [
        LogicalKeyboardKey.digit4,
        LogicalKeyboardKey.digit8,
        LogicalKeyboardKey.digit2,
        LogicalKeyboardKey.digit1,
      ]) {
        await tester.sendKeyEvent(key);
      }
      await tester.pumpAndSettle();

      expect(find.text('Vélo pour Marie'), findsOneWidget);
      expect(find.text('Un cadeau'), findsOneWidget);
    });

    testWidgets('Asks for a code the first time', (tester) async {
      await pumpGate(tester, repository: FakeAppLockRepository());

      expect(find.text('Choisissez un code'), findsOneWidget);
      expect(find.text('Vélo pour Marie'), findsNothing);

      await typeCode(tester, '4821');
      await typeCode(tester, '4821');
      expect(find.text('Vélo pour Marie'), findsOneWidget);
    });

    testWidgets('Opens without a code when the user does not want one', (
      tester,
    ) async {
      final repository = FakeAppLockRepository();
      await pumpGate(tester, repository: repository);

      await tester.tap(find.text('Ne pas mettre de code'));
      await tester.pumpAndSettle();

      expect(repository.isWithoutCode, isTrue);
      expect(find.text('Vélo pour Marie'), findsOneWidget);
    });

    testWidgets(
      'Never covers the pages without a code, even after an absence',
      (tester) async {
        await pumpGate(
          tester,
          repository: FakeAppLockRepository(isWithoutCode: true),
        );
        expect(find.text('Vélo pour Marie'), findsOneWidget);

        await leaveAndComeBack(tester, const Duration(hours: 1));

        expect(find.text('Vélo pour Marie'), findsOneWidget);
      },
    );

    testWidgets(
      'Stays closed when the server cannot be reached, then tries again',
      (tester) async {
        final repository = FakeAppLockRepository(code: '4821')
          ..failure = Exception('No network');
        await pumpGate(tester, repository: repository);
        expect(find.text('Connexion impossible'), findsOneWidget);
        expect(find.text('Vélo pour Marie'), findsNothing);

        repository.failure = null;
        await tester.tap(find.text('Réessayer'));
        await tester.pumpAndSettle();
        expect(find.text('Tapez votre code'), findsOneWidget);
      },
    );

    testWidgets('Does not cover the login screens', (tester) async {
      await pumpGate(tester, authStatus: AuthStatus.unauthenticated);

      expect(find.text('Vélo pour Marie'), findsOneWidget);
    });

    testWidgets('Does not ask for the code again after a short absence', (
      tester,
    ) async {
      await pumpGate(tester);
      await typeCode(tester, '4821');

      await leaveAndComeBack(tester, const Duration(seconds: 59));

      expect(find.text('Vélo pour Marie'), findsOneWidget);
    });

    testWidgets('Asks for the code again after a longer absence', (
      tester,
    ) async {
      await pumpGate(tester);
      await typeCode(tester, '4821');

      await leaveAndComeBack(tester, const Duration(minutes: 1));
      expect(find.text('Vélo pour Marie'), findsNothing);

      await typeCode(tester, '4821');
      expect(find.text('Vélo pour Marie'), findsOneWidget);
    });

    testWidgets(
      'Explains each step when the code is forgotten, then logs out',
      (tester) async {
        final repository = FakeAppLockRepository(code: '4821');
        final container = await pumpGate(tester, repository: repository);

        await tester.tap(find.text('Code oublié ?'));
        await tester.pumpAndSettle();
        expect(
          find.text('2. Vous vous reconnectez avec le code reçu par email.'),
          findsOneWidget,
        );

        await tester.tap(find.text('Me déconnecter et continuer'));
        await tester.pumpAndSettle();

        expect(repository.isCodeForgotten, isTrue);
        expect(
          container.read(authNotifierProvider),
          AuthStatus.unauthenticated,
        );
      },
    );
  });
}
