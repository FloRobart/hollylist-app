import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder.freezed.dart';

/// A notification that announces an event, some time before its date.
@freezed
abstract class Reminder with _$Reminder {
  const factory Reminder({
    /// The day on which the event is announced.
    required DateTime date,
    required String title,
    required String body,

    /// The page of the application opened by the notification.
    required String path,
  }) = _Reminder;
}
