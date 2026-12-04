import 'package:hollylist_app/data/repositories/reminders/reminder_repository.dart';
import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:hollylist_app/domain/use_cases/reminders/reminder_usecase.dart';
import 'package:hollylist_app/ui/reminders/view_models/reminders_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_auth_manager.dart';
import '../../fakes/fake_reminder_repository.dart';

Future<ProviderContainer> createContainer(
  FakeReminderRepository repository,
) async {
  final container = ProviderContainer(
    overrides: [
      reminderRepositoryProvider.overrideWithValue(repository),
      authNotifierProvider.overrideWith(
        () => FakeAuthManager(AuthStatus.authenticated),
      ),
    ],
  );
  addTearDown(container.dispose);
  container.listen(remindersControllerProvider, (_, _) {});
  await container.read(remindersControllerProvider.future);

  return container;
}

void main() {
  group('RemindersController', () {
    test('Enables the reminders when the user allows them', () async {
      final container = await createContainer(FakeReminderRepository());

      await container.read(remindersControllerProvider.notifier).enable();

      expect(
        container.read(remindersControllerProvider).value,
        RemindersStatus.enabled,
      );
    });

    test('Knows that the user refused the notifications', () async {
      final container = await createContainer(
        FakeReminderRepository()..answer = RemindersStatus.blocked,
      );

      await container.read(remindersControllerProvider.notifier).enable();

      expect(
        container.read(remindersControllerProvider).value,
        RemindersStatus.blocked,
      );
    });

    test('Only plans the reminders while they are enabled', () async {
      final repository = FakeReminderRepository();
      final container = await createContainer(repository);
      final controller = container.read(remindersControllerProvider.notifier);

      await controller.planReminders();
      expect(repository.planningsCount, 0);

      await controller.enable();
      await controller.planReminders();
      expect(repository.planningsCount, 1);

      await controller.disable();
      await controller.planReminders();
      expect(repository.planningsCount, 1);
    });

    test('Survives a planning that fails', () async {
      final repository = FakeReminderRepository(status: RemindersStatus.enabled)
        ..failure = Exception('No network');
      final container = await createContainer(repository);

      await container
          .read(remindersControllerProvider.notifier)
          .planReminders();

      expect(
        container.read(remindersControllerProvider).value,
        RemindersStatus.enabled,
      );
    });
  });

  test(
    'Nothing keeps a user from logging out, not even the reminders',
    () async {
      final useCase = ReminderUseCase(
        repository: FakeReminderRepository()..failure = Exception('No network'),
      );

      await useCase.disableBeforeLogout();
    },
  );
}
