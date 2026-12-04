import 'package:hollylist_app/data/services/api/push_subscriptions/push_subscription_api_client.dart';
import 'package:hollylist_app/data/services/notifications/local_reminder_notifier.dart'
    if (dart.library.js_interop) 'package:hollylist_app/data/services/notifications/web_push_reminder_notifier.dart'
    as platform;
import 'package:hollylist_app/domain/models/reminders/reminder.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';

/// Receives the page of a reminder opened by the user.
typedef ReminderOpened = void Function(String path);

/// Shows the reminders of the events as notifications of the device.
abstract class ReminderNotifier {
  /// Whether the device plans its notifications by itself. Otherwise, the server sends them.
  bool get plansOnDevice;

  /// Prepares the notifications. Called once, when the application starts.
  Future<void> initialize(ReminderOpened onOpen);

  Future<RemindersStatus> getStatus();

  /// Asks the user for the permission. Returns what it answers.
  Future<RemindersStatus> enable();

  /// Stops every notification, also the ones already planned.
  Future<void> disable();

  /// Plans the notifications, in place of the ones already planned.
  Future<void> plan(List<Reminder> reminders);
}

/// Creates the notifier of this device: the one of the browser on the web, the one of Android otherwise.
ReminderNotifier createReminderNotifier(
  PushSubscriptionApiClient pushSubscriptionApiClient,
) {
  return platform.createPlatformReminderNotifier(pushSubscriptionApiClient);
}
