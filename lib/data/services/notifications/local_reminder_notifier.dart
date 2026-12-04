import 'package:hollylist_app/config/shared_preferences_keys.dart';
import 'package:hollylist_app/data/services/api/push_subscriptions/push_subscription_api_client.dart';
import 'package:hollylist_app/data/services/notifications/reminder_notifier.dart';
import 'package:hollylist_app/domain/models/reminders/reminder.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as timezone;

/// Creates the notifier of a device which is not a browser. The server has nothing to send to it.
ReminderNotifier createPlatformReminderNotifier(PushSubscriptionApiClient _) {
  return LocalReminderNotifier();
}

/// Plans the reminders on the device itself, without any server nor Google service: they appear
/// even when the application is closed or the device offline. Android only.
class LocalReminderNotifier implements ReminderNotifier {
  /* In the morning: a reminder must not wake anyone up */
  static const int _reminderHour = 9;

  /* Android refuses to plan more than 500 notifications: far above the needs of a year */
  static const int _maxPlannedReminders = 100;

  static final DateTime _firstDay = DateTime(2000);

  static const NotificationDetails _notificationDetails = NotificationDetails(
    android: AndroidNotificationDetails(
      'event_reminders',
      'Rappels des événements',
      channelDescription: '1 mois et 1 semaine avant chaque événement',
      category: AndroidNotificationCategory.reminder,
      styleInformation: BigTextStyleInformation(''),
    ),
  );

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool get _isSupported => defaultTargetPlatform == TargetPlatform.android;

  AndroidFlutterLocalNotificationsPlugin? get _androidPlugin {
    return _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
  }

  @override
  bool get plansOnDevice => _isSupported;

  @override
  Future<void> initialize(ReminderOpened onOpen) async {
    if (!_isSupported) return;

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
      ),
      onDidReceiveNotificationResponse: (response) =>
          _openPage(response.payload, onOpen),
    );

    /* The application may have been started by a reminder */
    final launchDetails = await _plugin.getNotificationAppLaunchDetails();
    if (launchDetails == null || !launchDetails.didNotificationLaunchApp) {
      return;
    }
    _openPage(launchDetails.notificationResponse?.payload, onOpen);
  }

  @override
  Future<RemindersStatus> getStatus() async {
    if (!_isSupported) return RemindersStatus.unsupported;

    final sharedPreferences = await SharedPreferences.getInstance();
    final areEnabled =
        sharedPreferences.getBool(SharedPreferencesKeys.areRemindersEnabled) ??
        false;
    if (!areEnabled) return RemindersStatus.disabled;

    /* The user can refuse the notifications at any time, in the settings of the device */
    final areAllowed = await _androidPlugin?.areNotificationsEnabled() ?? false;
    return areAllowed ? RemindersStatus.enabled : RemindersStatus.blocked;
  }

  @override
  Future<RemindersStatus> enable() async {
    final isAllowed =
        await _androidPlugin?.requestNotificationsPermission() ?? false;
    if (!isAllowed) return RemindersStatus.blocked;

    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setBool(
      SharedPreferencesKeys.areRemindersEnabled,
      true,
    );
    return RemindersStatus.enabled;
  }

  @override
  Future<void> disable() async {
    if (!_isSupported) return;

    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.remove(SharedPreferencesKeys.areRemindersEnabled);
    await _plugin.cancelAll();
  }

  @override
  Future<void> plan(List<Reminder> reminders) async {
    if (await getStatus() != RemindersStatus.enabled) return;

    await _plugin.cancelAllPendingNotifications();

    final now = DateTime.now();
    final remindersToCome = reminders
        .where((reminder) => _notificationTime(reminder).isAfter(now))
        .take(_maxPlannedReminders);
    for (final reminder in remindersToCome) {
      await _planReminder(reminder, rank: _rankInDay(reminder, reminders));
    }
  }

  Future<void> _planReminder(Reminder reminder, {required int rank}) {
    return _plugin.zonedSchedule(
      id: _notificationId(reminder, rank),
      title: reminder.title,
      body: reminder.body,
      payload: reminder.path,

      /* An instant does not depend on a time zone: UTC avoids loading the list of all of them */
      scheduledDate: timezone.TZDateTime.from(
        _notificationTime(reminder),
        timezone.UTC,
      ),
      notificationDetails: _notificationDetails,

      /* To the minute would need a permission that Android only gives to the alarm clocks */
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  /// The moment a reminder appears, in the time zone of the device.
  DateTime _notificationTime(Reminder reminder) {
    final date = reminder.date;
    return DateTime(date.year, date.month, date.day, _reminderHour);
  }

  /// The rank of a reminder among the ones of the same day.
  int _rankInDay(Reminder reminder, List<Reminder> reminders) {
    return reminders
        .where((other) => other.date == reminder.date)
        .toList()
        .indexOf(reminder);
  }

  /// A number of its own for each reminder, always the same: a reminder planned again must not
  /// replace another one, still displayed.
  int _notificationId(Reminder reminder, int rank) {
    return countDaysBetween(_firstDay, reminder.date) * _maxPlannedReminders +
        rank;
  }

  void _openPage(String? path, ReminderOpened onOpen) {
    if (path != null) onOpen(path);
  }
}
