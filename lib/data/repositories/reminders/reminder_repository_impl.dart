import 'package:hollylist_app/data/models/reminders/reminder_dto.dart';
import 'package:hollylist_app/data/models/reminders/reminder_dto_mapper.dart';
import 'package:hollylist_app/data/repositories/reminders/reminder_repository.dart';
import 'package:hollylist_app/data/services/api/reminders/reminder_api_client.dart';
import 'package:hollylist_app/data/services/notifications/reminder_notifier.dart';
import 'package:hollylist_app/domain/models/reminders/reminder.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  const ReminderRepositoryImpl({
    required this.reminderApiClient,
    required this.reminderNotifier,
  });

  final ReminderApiClient reminderApiClient;
  final ReminderNotifier reminderNotifier;

  @override
  Future<void> initialize(ReminderOpened onOpen) {
    return reminderNotifier.initialize(onOpen);
  }

  @override
  Future<RemindersStatus> getStatus() => reminderNotifier.getStatus();

  @override
  Future<RemindersStatus> enable() async {
    final status = await reminderNotifier.enable();
    if (status == RemindersStatus.enabled) await planReminders();

    return status;
  }

  @override
  Future<void> disable() => reminderNotifier.disable();

  @override
  Future<void> planReminders() async {
    if (!reminderNotifier.plansOnDevice) return;

    await reminderNotifier.plan(await getReminders());
  }

  @override
  Future<List<Reminder>> getReminders() async {
    final reminders = await reminderApiClient.getReminders();
    return reminders
        .map((reminder) => ReminderDto.fromJson(reminder).toDomain())
        .toList();
  }
}
