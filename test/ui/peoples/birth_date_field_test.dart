import 'package:hollylist_app/ui/peoples/view_models/people_texts.dart';
import 'package:hollylist_app/ui/peoples/widgets/birth_date_field.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../../test_data.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('fr_FR');
    Intl.defaultLocale = 'fr_FR';
  });

  group('BirthDate', () {
    test('Gives a date from its parts', () {
      expect(
        const BirthDate(day: 12, month: 5, year: 1990).toDate(),
        DateTime(1990, 5, 12),
      );
    });

    test(
      'Accepts a birthday without its year, also on the 29th of February',
      () {
        const birthDate = BirthDate(day: 29, month: 2);

        expect(birthDate.isYearKnown, isFalse);
        expect(birthDate.toDate(), DateTime(2000, 2, 29));
      },
    );

    test('Refuses a day that does not exist, or a part that is missing', () {
      expect(const BirthDate(day: 31, month: 4).toDate(), isNull);
      expect(const BirthDate(day: 29, month: 2, year: 1990).toDate(), isNull);
      expect(const BirthDate(day: 12).toDate(), isNull);
      expect(const BirthDate(year: 1990).toDate(), isNull);
    });

    test('Forgets the year that nobody knows', () {
      final birthDate = BirthDate.fromDate(
        DateTime(2000, 5, 12),
        isYearKnown: false,
      );

      expect(birthDate.day, 12);
      expect(birthDate.month, 5);
      expect(birthDate.year, isNull);
    });
  });

  group('writeBirth', () {
    test('Writes the date and the age', () {
      final people = buildPeople(id: 1, dateOfBirth: DateTime(1990, 5, 12));

      expect(writeBirth(people, today: testDate), '12 mai 1990 · 36 ans');
    });

    test('Writes the day and the month alone without the year', () {
      final people = buildPeople(
        id: 1,
        dateOfBirth: DateTime(2000, 5, 12),
        isBirthYearKnown: false,
      );

      expect(writeBirth(people, today: testDate), '12 mai');
    });

    test('Writes nothing without date', () {
      expect(writeBirth(buildPeople(id: 1), today: testDate), isNull);
    });
  });
}
