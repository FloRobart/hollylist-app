import 'package:hollylist_app/data/repositories/reminders/reminder_repository.dart';
import 'package:hollylist_app/data/services/notifications/reminder_notifier.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [ReminderUseCase].
final reminderUseCaseProvider = Provider<ReminderUseCase>((ref) {
  return ReminderUseCase(repository: ref.read(reminderRepositoryProvider));
});

/// Use cases of the reminders of the events.
class ReminderUseCase {
  ReminderUseCase({required this.repository});

  final ReminderRepository repository;

  Future<void> initialize(ReminderOpened onOpen) =>
      repository.initialize(onOpen);

  Future<RemindersStatus> getStatus() => repository.getStatus();

  Future<RemindersStatus> enable() => repository.enable();

  Future<void> disable() => repository.disable();

  Future<void> planReminders() => repository.planReminders();

  /// Stops the reminders of a user who logs out: the next user of the device must not see them.
  /// Never throws: nothing must keep a user from logging out.
  Future<void> disableBeforeLogout() async {
    try {
      await repository.disable();
    } catch (error) {
      debugPrint('Reminders not disabled: $error');
    }
  }
}
