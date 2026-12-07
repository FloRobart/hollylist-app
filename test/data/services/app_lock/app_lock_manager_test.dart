import 'package:hollylist_app/data/repositories/app_lock/app_lock_repository.dart';
import 'package:hollylist_app/data/services/app_lock/app_lock_manager.dart';
import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../fakes/fake_app_lock_repository.dart';
import '../../../fakes/fake_auth_manager.dart';

/// Creates a container with a code on the server, or none, and a session.
ProviderContainer createContainer(
  FakeAppLockRepository repository, {
  AuthStatus authStatus = AuthStatus.authenticated,
}) {
  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      appLockRepositoryProvider.overrideWithValue(repository),
      authNotifierProvider.overrideWith(() => FakeAuthManager(authStatus)),
    ],
  );
  addTearDown(container.dispose);
  container.listen(appLockManagerProvider, (_, _) {});

  return container;
}

void main() {
  group('AppLockManager', () {
    test('Asks for a code the first time, when none is set', () async {
      final container = createContainer(FakeAppLockRepository());

      expect(
        await container.read(appLockManagerProvider.future),
        AppLockStatus.needsSetup,
      );
    });

    test('Saves the chosen code, then opens the application', () async {
      final repository = FakeAppLockRepository();
      final container = createContainer(repository);
      await container.read(appLockManagerProvider.future);

      await container.read(appLockManagerProvider.notifier).setCode('4821');

      expect(repository.code, '4821');
      expect(
        container.read(appLockManagerProvider).value,
        AppLockStatus.unlocked,
      );
    });

    test('Starts locked when a code is set, on any device', () async {
      final container = createContainer(FakeAppLockRepository(code: '4821'));

      expect(
        await container.read(appLockManagerProvider.future),
        AppLockStatus.locked,
      );
    });

    test('Only opens with the right code', () async {
      final container = createContainer(FakeAppLockRepository(code: '4821'));
      await container.read(appLockManagerProvider.future);
      final appLockManager = container.read(appLockManagerProvider.notifier);

      expect((await appLockManager.unlock('0000')).isValid, isFalse);
      expect(
        container.read(appLockManagerProvider).value,
        AppLockStatus.locked,
      );

      expect((await appLockManager.unlock('4821')).isValid, isTrue);
      expect(
        container.read(appLockManagerProvider).value,
        AppLockStatus.unlocked,
      );
    });

    test('Locks again on demand', () async {
      final container = createContainer(FakeAppLockRepository(code: '4821'));
      await container.read(appLockManagerProvider.future);
      final appLockManager = container.read(appLockManagerProvider.notifier);
      await appLockManager.unlock('4821');

      appLockManager.lock();

      expect(
        container.read(appLockManagerProvider).value,
        AppLockStatus.locked,
      );
    });

    test('Never opens when the server cannot be reached', () async {
      final repository = FakeAppLockRepository(code: '4821')
        ..failure = Exception('No network');
      final container = createContainer(repository);

      await expectLater(
        container.read(appLockManagerProvider.future),
        throwsException,
      );
      expect(container.read(appLockManagerProvider).value, isNull);
    });

    test('Opens without code after a login: the code received by email proves more', () async {
      final container = createContainer(
        FakeAppLockRepository(code: '4821'),
        authStatus: AuthStatus.unauthenticated,
      );
      await container.read(appLockManagerProvider.future);

      await container.read(authNotifierProvider.notifier).login('jwt');

      expect(
        await container.read(appLockManagerProvider.future),
        AppLockStatus.unlocked,
      );
    });

    test(
      'Deletes a forgotten code at the next login, then asks for a new one',
      () async {
        final repository = FakeAppLockRepository(code: '4821');
        final container = createContainer(repository);
        await container.read(appLockManagerProvider.future);
        final authManager = container.read(authNotifierProvider.notifier);

        await container
            .read(appLockManagerProvider.notifier)
            .rememberForgottenCode();
        await authManager.logout();
        expect(repository.code, '4821');

        await authManager.login('jwt');

        expect(
          await container.read(appLockManagerProvider.future),
          AppLockStatus.needsSetup,
        );
        expect(repository.code, isNull);
      },
    );

    test(
      'Opens without asking anything when the user chose to have no code',
      () async {
        final container = createContainer(
          FakeAppLockRepository(isWithoutCode: true),
        );

        expect(
          await container.read(appLockManagerProvider.future),
          AppLockStatus.withoutCode,
        );
      },
    );

    test(
      'Saves the choice to have no code, then opens the application',
      () async {
        final repository = FakeAppLockRepository();
        final container = createContainer(repository);
        await container.read(appLockManagerProvider.future);

        await container
            .read(appLockManagerProvider.notifier)
            .chooseWithoutCode();

        expect(repository.isWithoutCode, isTrue);
        expect(
          container.read(appLockManagerProvider).value,
          AppLockStatus.withoutCode,
        );
      },
    );

    test('Never locks the application without a code', () async {
      final container = createContainer(
        FakeAppLockRepository(isWithoutCode: true),
      );
      await container.read(appLockManagerProvider.future);

      container.read(appLockManagerProvider.notifier).lock();

      expect(
        container.read(appLockManagerProvider).value,
        AppLockStatus.withoutCode,
      );
    });

    test('Removes the code only with the right one', () async {
      final repository = FakeAppLockRepository(code: '4821');
      final container = createContainer(repository);
      await container.read(appLockManagerProvider.future);
      final appLockManager = container.read(appLockManagerProvider.notifier);
      await appLockManager.unlock('4821');

      expect((await appLockManager.removeCode('0000')).isValid, isFalse);
      expect(repository.code, '4821');

      expect((await appLockManager.removeCode('4821')).isValid, isTrue);
      expect(repository.code, isNull);
      expect(
        container.read(appLockManagerProvider).value,
        AppLockStatus.withoutCode,
      );
    });

    test('Sets a code after choosing to have none', () async {
      final repository = FakeAppLockRepository(isWithoutCode: true);
      final container = createContainer(repository);
      await container.read(appLockManagerProvider.future);

      await container.read(appLockManagerProvider.notifier).setCode('7390');

      expect(repository.code, '7390');
      expect(
        container.read(appLockManagerProvider).value,
        AppLockStatus.unlocked,
      );
    });

    test('Never deletes a forgotten code without a new login', () async {
      final repository = FakeAppLockRepository(code: '4821')
        ..isCodeForgotten = true;
      final container = createContainer(repository);

      expect(
        await container.read(appLockManagerProvider.future),
        AppLockStatus.locked,
      );
      expect(repository.code, '4821');
    });
  });
}
