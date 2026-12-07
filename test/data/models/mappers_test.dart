import 'package:hollylist_app/data/models/app_lock/app_lock_dto.dart';
import 'package:hollylist_app/data/models/app_lock/app_lock_dto_mapper.dart';
import 'package:hollylist_app/data/models/app_lock/app_lock_verification_dto.dart';
import 'package:hollylist_app/data/models/app_lock/app_lock_verification_dto_mapper.dart';
import 'package:hollylist_app/data/models/events/event_dto.dart';
import 'package:hollylist_app/data/models/events/event_dto_mapper.dart';
import 'package:hollylist_app/data/models/gifts/gift_dto.dart';
import 'package:hollylist_app/data/models/gifts/gift_dto_mapper.dart';
import 'package:hollylist_app/data/models/peoples/people_dto.dart';
import 'package:hollylist_app/data/models/peoples/people_dto_mapper.dart';
import 'package:hollylist_app/data/models/reminders/reminder_dto.dart';
import 'package:hollylist_app/data/models/reminders/reminder_dto_mapper.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_choice.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert_mapper.dart';
import 'package:hollylist_app/domain/models/gifts/upsert/gift_upsert.dart';
import 'package:hollylist_app/domain/models/gifts/upsert/gift_upsert_mapper.dart';
import 'package:hollylist_app/domain/models/peoples/upsert/people_upsert.dart';
import 'package:hollylist_app/domain/models/peoples/upsert/people_upsert_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

const Map<String, dynamic> _creationFields = {
  'user_id': 42,
  'created_at': '2026-11-01T10:00:00.000Z',
  'updated_at': '2026-11-01T10:00:00.000Z',
};

void main() {
  group('People mappers', () {
    test('Reads a person of the API, with its date of birth as a day of the calendar', () {
      final people = PeopleDto.fromJson({
        'id': 1,
        'first_name': 'Alice',
        'last_name': null,
        'date_of_birth': '1990-05-12',
        'is_birth_year_known': true,
        'people_description': 'Taille M',
        'interests': ['Cuisine'],
        'dislikes': <String>[],
        ..._creationFields,
      }).toDomain();

      expect(people.firstName, 'Alice');
      expect(people.lastName, isNull);
      expect(people.dateOfBirth, DateTime(1990, 5, 12));
      expect(people.description, 'Taille M');
      expect(people.interests, ['Cuisine']);
      expect(people.dislikes, isEmpty);
    });

    test(
      'Sends the date of birth as "YYYY-MM-DD", without time nor time zone',
      () {
        final json = PeopleUpsert(
          firstName: 'Alice',
          lastName: null,
          dateOfBirth: DateTime(1990, 5, 2),
          isBirthYearKnown: false,
          description: null,
          interests: const ['Vélo'],
          dislikes: const ['Parfums'],
          eventIds: const [1, 2],
        ).toDto().toJson();

        expect(json, {
          'first_name': 'Alice',
          'last_name': null,
          'date_of_birth': '1990-05-02',
          'is_birth_year_known': false,
          'people_description': null,
          'interests': ['Vélo'],
          'dislikes': ['Parfums'],
          'event_ids': [1, 2],
        });
      },
    );
  });

  group('Gift mappers', () {
    test('Reads a gift of the API, even with a price without decimals', () {
      final gift = GiftDto.fromJson({
        'id': 1,
        'gift_name': 'Puzzle',
        'gift_description': null,
        'gift_year': 2026,
        'price': 30,
        'link': 'https://example.com',
        'is_purchased': true,
        'purchase_date': '2026-12-02',
        'people_id': 3,
        'event_id': 7,
        ..._creationFields,
      }).toDomain();

      expect(gift.price, 30.0);
      expect(gift.peopleId, 3);
      expect(gift.eventId, 7);
      expect(gift.isPurchased, isTrue);
      expect(gift.purchaseDate, DateTime(2026, 12, 2));
    });

    test('Sends an idea without date, with the names of fields expected by the API', () {
      final json = GiftUpsert.idea(
        name: 'Puzzle',
        peopleId: 3,
      ).toDto().toJson();

      expect(json, {
        'gift_name': 'Puzzle',
        'gift_description': null,
        'gift_year': null,
        'price': 0.0,
        'link': null,
        'is_purchased': false,
        'purchase_date': null,
        'people_id': 3,
        'event_id': null,
      });
    });
  });

  group('Event mappers', () {
    test('Reads an event of the API, with the next date of each person', () {
      final event = EventDto.fromJson({
        'id': 2,
        'event_type': 'birthday',
        'event_name': null,
        'event_description': null,
        'event_date': null,
        'is_yearly': true,
        'next_date': null,
        'participants': [
          {'people_id': 3, 'next_date': '2026-12-12'},
          {'people_id': 4, 'next_date': null},
        ],
        ..._creationFields,
      }).toDomain();

      expect(event.type, EventType.birthday);
      expect(event.label, 'Anniversaire');
      expect(event.nextDateOf(3), DateTime(2026, 12, 12));
      expect(event.nextDateOf(4), isNull);
      expect(event.concerns(4), isTrue);
      expect(event.concerns(5), isFalse);
    });

    test('Shows a type it does not know as another event', () {
      expect(EventType.fromApiName('from_the_future'), EventType.other);
    });

    test('Sends an event with the names of fields expected by the API', () {
      final json = EventUpsert(
        type: EventType.housewarming,
        name: 'Crémaillère de Paul',
        description: null,
        date: DateTime(2027, 3, 20),
        isYearly: false,
        peopleIds: const [1, 2],
      ).toDto().toJson();

      expect(json, {
        'event_type': 'housewarming',
        'event_name': 'Crémaillère de Paul',
        'event_description': null,
        'event_date': '2027-03-20',
        'is_yearly': false,
        'people_ids': [1, 2],
      });
    });
  });

  group('Reminder mapper', () {
    test('Reads a reminder of the API', () {
      final reminder = ReminderDto.fromJson({
        'event_id': 1,
        'occurrence_date': '2026-12-25',
        'reminder_date': '2026-12-18',
        'title': 'Noël dans 1 semaine',
        'body': 'C\'est le vendredi 25 décembre.',
        'path': '/events/1',
      }).toDomain();

      expect(reminder.date, DateTime(2026, 12, 18));
      expect(reminder.path, '/events/1');
    });
  });

  group('App lock verification mapper', () {
    test('Reads the result of the check of a code', () {
      final verification = AppLockVerificationDto.fromJson({
        'status': 'blocked',
        'remaining_attempts': 0,
        'retry_after_seconds': 300,
      }).toDomain();

      expect(verification.status, AppLockVerificationStatus.blocked);
      expect(verification.isValid, isFalse);
      expect(verification.retryAfter, const Duration(minutes: 5));
    });

    test('Never takes an unknown result for a right code', () {
      final verificationDto = AppLockVerificationDto.fromJson({
        'status': 'from_the_future',
        'remaining_attempts': 5,
        'retry_after_seconds': 0,
      });

      expect(verificationDto.toDomain, throwsArgumentError);
    });
  });

  group('App lock mapper', () {
    test('Reads the choice of the user: a code, no code, or nothing yet', () {
      AppLockChoice readChoice(Map<String, dynamic> json) =>
          AppLockDto.fromJson(json).toDomain();

      expect(
        readChoice({'is_code_set': true, 'is_without_code': false}),
        AppLockChoice.withCode,
      );
      expect(
        readChoice({'is_code_set': false, 'is_without_code': true}),
        AppLockChoice.withoutCode,
      );
      expect(
        readChoice({'is_code_set': false, 'is_without_code': false}),
        AppLockChoice.notChosen,
      );
    });

    test('Asks for a choice when an older API does not tell about it', () {
      expect(
        AppLockDto.fromJson({'is_code_set': false}).toDomain(),
        AppLockChoice.notChosen,
      );
    });

    test('Never opens without a code when a code is set', () {
      expect(
        AppLockDto.fromJson({'is_code_set': true, 'is_without_code': true})
            .toDomain(),
        AppLockChoice.withCode,
      );
    });
  });
}
