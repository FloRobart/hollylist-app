import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../../test_data.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('fr_FR');
    Intl.defaultLocale = 'fr_FR';
  });

  group('formatLongDate', () {
    test('Leaves out the current year', () {
      expect(
        formatLongDate(DateTime(2026, 12, 12), today: testDate),
        'samedi 12 décembre',
      );
      expect(
        formatLongDate(DateTime(2027, 5, 30), today: testDate),
        'dimanche 30 mai 2027',
      );
    });

    test('Writes the first day of a month as in French', () {
      expect(
        formatLongDate(DateTime(2027, 4, 1), today: testDate),
        'jeudi 1er avril 2027',
      );
      expect(
        formatDate(DateTime(1990, 5, 1), customFormat: 'd MMMM yyyy'),
        '1er mai 1990',
      );
    });

    test('Leaves the other numbers alone', () {
      expect(formatDate(DateTime(1990, 5, 1)), '01/05/1990');
      expect(
        formatLongDate(DateTime(2026, 12, 21), today: testDate),
        'lundi 21 décembre',
      );
    });
  });

  group('formatTimeLeft', () {
    test('Writes the time left as someone would say it', () {
      expect(
        formatTimeLeft(DateTime(2026, 12, 2), today: testDate),
        'aujourd\'hui',
      );
      expect(formatTimeLeft(DateTime(2026, 12, 3), today: testDate), 'demain');
      expect(
        formatTimeLeft(DateTime(2026, 12, 25), today: testDate),
        'dans 23 jours',
      );
    });

    test('Counts in months when the date is far', () {
      expect(
        formatTimeLeft(DateTime(2027, 3, 4), today: testDate),
        'dans 3 mois',
      );
      expect(
        formatTimeLeft(DateTime(2027, 12, 1), today: testDate),
        'dans 12 mois',
      );
    });
  });
}
