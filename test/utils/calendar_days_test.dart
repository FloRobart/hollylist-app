import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('countDaysBetween', () {
    test('Counts whole days, also when the time changes in between', () {
      expect(
        countDaysBetween(DateTime(2026, 12, 2), DateTime(2026, 12, 25)),
        23,
      );
      expect(countDaysBetween(DateTime(2026, 3, 28), DateTime(2026, 3, 30)), 2);
      expect(
        countDaysBetween(DateTime(2026, 10, 24), DateTime(2026, 10, 26)),
        2,
      );
    });

    test('Ignores the time of the day', () {
      expect(
        countDaysBetween(DateTime(2026, 12, 2, 23, 59), DateTime(2026, 12, 3)),
        1,
      );
    });

    test('Is negative for a date that is over', () {
      expect(
        countDaysBetween(DateTime(2026, 12, 25), DateTime(2026, 12, 2)),
        -23,
      );
    });
  });

  group('moveToYear', () {
    test('Keeps the same day in another year', () {
      expect(moveToYear(DateTime(2026, 6, 14), 2027), DateTime(2027, 6, 14));
    });

    test('Moves the 29th of February to the 28th in a common year', () {
      expect(moveToYear(DateTime(2028, 2, 29), 2029), DateTime(2029, 2, 28));
      expect(moveToYear(DateTime(2027, 2, 28), 2028), DateTime(2028, 2, 28));
    });
  });
}
