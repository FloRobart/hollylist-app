import 'package:hollylist_app/data/repositories/reminders/reminder_repository_impl.dart';
import 'package:hollylist_app/data/services/api/push_subscriptions/push_subscription_api_client.dart';
import 'package:hollylist_app/data/services/api/reminders/reminder_api_client.dart';
import 'package:hollylist_app/data/services/notifications/reminder_notifier.dart';
import 'package:hollylist_app/domain/models/reminders/reminder.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [ReminderRepository].
final reminderRepositoryProvider = Provider<ReminderRepository>((ref) {
  return ReminderRepositoryImpl(
    reminderApiClient: ref.read(reminderApiClientProvider),
    reminderNotifier: createReminderNotifier(
      ref.read(pushSubscriptionApiClientProvider),
    ),
  );
});

/// Repository interface for the reminders of the events, shown as notifications by this device.
abstract class ReminderRepository {
  /// Prepares the notifications of the device. [onOpen] receives the page of an opened reminder.
  Future<void> initialize(ReminderOpened onOpen);

  Future<RemindersStatus> getStatus();

  /// Asks the user for the permission. Returns what it answers.
  Future<RemindersStatus> enable();

  Future<void> disable();

  /// Gets the reminders to come, and plans their notifications on the device.
  /// Without effect on a device that receives its notifications from the server.
  Future<void> planReminders();

  Future<List<Reminder>> getReminders();
}
