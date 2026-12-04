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
}
