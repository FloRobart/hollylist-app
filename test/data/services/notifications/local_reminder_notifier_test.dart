import 'package:hollylist_app/data/services/notifications/local_reminder_notifier.dart';
import 'package:hollylist_app/domain/models/reminders/reminder.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const MethodChannel _channel = MethodChannel(
  'dexterous.com/flutter/local_notifications',
);

/// What the plugin asked Android to do.
final List<MethodCall> _calls = [];

/// Whether Android allows the notifications.
bool _areAllowed = true;

Iterable<MethodCall> get _plannedNotifications =>
    _calls.where((call) => call.method == 'zonedSchedule');

Reminder buildReminder(DateTime date, {String title = 'Noël dans 1 semaine'}) {
  return Reminder(
    date: date,
    title: title,
    body: 'Il manque un cadeau pour Marie.',
    path: '/events/1',
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /* Flutter does it by itself on a device */
  AndroidFlutterLocalNotificationsPlugin.registerWith();

  final tomorrow = DateTime.now().add(const Duration(days: 1));
  final nextWeek = DateTime.now().add(const Duration(days: 7));
  final yesterday = DateTime.now().subtract(const Duration(days: 1));

  setUp(() {
    _calls.clear();
    _areAllowed = true;
    SharedPreferences.setMockInitialValues({});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, (call) async {
          _calls.add(call);
          return switch (call.method) {
            'requestNotificationsPermission' ||
            'areNotificationsEnabled' => _areAllowed,
            _ => null,
          };
        });
  });

  group('LocalReminderNotifier', () {
    test('Is disabled until the user enables it', () async {
      final notifier = LocalReminderNotifier();
      expect(await notifier.getStatus(), RemindersStatus.disabled);

      expect(await notifier.enable(), RemindersStatus.enabled);
      expect(await notifier.getStatus(), RemindersStatus.enabled);
    });

    test('Is blocked when Android refuses the notifications', () async {
      final notifier = LocalReminderNotifier();
      await notifier.enable();

      _areAllowed = false;

      expect(await notifier.getStatus(), RemindersStatus.blocked);
    });

    test('Plans each reminder to come at 9 in the morning', () async {
      final notifier = LocalReminderNotifier();
      await notifier.enable();

      await notifier.plan([
        buildReminder(yesterday),
        buildReminder(tomorrow),
        buildReminder(nextWeek),
      ]);

      final times = _plannedNotifications.map((call) {
        final arguments = call.arguments as Map<Object?, Object?>;
        return DateTime.parse('${arguments['scheduledDateTime']}Z').toLocal();
      });
      expect(times, [
        DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 9),
        DateTime(nextWeek.year, nextWeek.month, nextWeek.day, 9),
      ]);
    });

    test(
      'Replaces the former plans, and keeps the displayed notifications',
      () async {
        final notifier = LocalReminderNotifier();
        await notifier.enable();

        await notifier.plan([buildReminder(tomorrow)]);

        expect(
          _calls.map((call) => call.method),
          containsAllInOrder([
            'cancelAllPendingNotifications',
            'zonedSchedule',
          ]),
        );
        expect(_calls.map((call) => call.method), isNot(contains('cancelAll')));
      },
    );

    test('Gives each reminder its own number, always the same', () async {
      final notifier = LocalReminderNotifier();
      await notifier.enable();
      final reminders = [
        buildReminder(tomorrow),
        buildReminder(tomorrow, title: 'Anniversaire de Marie dans 1 mois'),
        buildReminder(nextWeek),
      ];
      List<Object?> readNumbers() => _plannedNotifications
          .map((call) => (call.arguments as Map<Object?, Object?>)['id'])
          .toList();

      await notifier.plan(reminders);
      final firstNumbers = readNumbers();
      _calls.clear();
      await notifier.plan(reminders);

      expect(firstNumbers.toSet().length, 3);
      expect(readNumbers(), firstNumbers);
    });

    test('Plans nothing while the reminders are disabled', () async {
      await LocalReminderNotifier().plan([buildReminder(tomorrow)]);

      expect(_plannedNotifications, isEmpty);
    });

    test('Cancels everything once disabled', () async {
      final notifier = LocalReminderNotifier();
      await notifier.enable();

      await notifier.disable();

      expect(_calls.last.method, 'cancelAll');
      expect(await notifier.getStatus(), RemindersStatus.disabled);
    });
  });
}
