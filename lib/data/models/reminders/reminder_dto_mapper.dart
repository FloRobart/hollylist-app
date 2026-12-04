import 'package:hollylist_app/data/models/reminders/reminder_dto.dart';
import 'package:hollylist_app/domain/models/reminders/reminder.dart';
import 'package:hollylist_app/utils/iso_date.dart';

extension ReminderDtoMapper on ReminderDto {
  Reminder toDomain() {
    return Reminder(
      date: parseIsoDate(date),
      title: title,
      body: body,
      path: path,
    );
  }
}
