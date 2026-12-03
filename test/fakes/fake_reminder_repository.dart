import 'package:hollylist_app/data/repositories/reminders/reminder_repository.dart';
import 'package:hollylist_app/data/services/notifications/reminder_notifier.dart';
import 'package:hollylist_app/domain/models/reminders/reminder.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';

/// Counts what is asked, instead of showing notifications.
class FakeReminderRepository implements ReminderRepository {
  FakeReminderRepository({this.status = RemindersStatus.disabled});

  RemindersStatus status;

  /// What the user answers when the permission is asked.
  RemindersStatus answer = RemindersStatus.enabled;
  int planningsCount = 0;
  Exception? failure;

  @override
  Future<void> initialize(ReminderOpened onOpen) async {}

  @override
  Future<RemindersStatus> getStatus() async => status;

  @override
  Future<RemindersStatus> enable() async => status = answer;

  @override
  Future<void> disable() async {
    if (failure != null) throw failure!;
    status = RemindersStatus.disabled;
  }

  @override
  Future<void> planReminders() async {
    if (failure != null) throw failure!;
    planningsCount++;
  }

  @override
  Future<List<Reminder>> getReminders() async => [];
}
