import 'package:flutter_test/flutter_test.dart';
import 'package:markday/markday.dart';

void main() {
  group('describeRecurrence', () {
    final start = DateTime(2026, 12, 21); // Monday

    test('describes daily recurrence', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.daily,
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every day',
      );
    });

    test('describes daily recurrence with interval', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.daily,
        interval: 2,
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every 2 days',
      );
    });

    test('uses event weekday when weekly weekdays are empty', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.weekly,
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every week on Mon',
      );
    });

    test('describes multiple weekdays in sorted order', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.weekly,
        interval: 2,
        weekdays: {4, 2},
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every 2 weeks on Tue and Thu',
      );
    });

    test('uses event day when monthly monthDays are empty', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.monthly,
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every month on 21st',
      );
    });

    test('describes positive monthly days', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.monthly,
        monthDays: {1, 15},
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every month on 1st and 15th',
      );
    });

    test('describes the last day of the month', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.monthly,
        monthDays: {-1},
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every month on last day',
      );
    });

    test('describes days before the end of the month', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.monthly,
        monthDays: {-2},
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every month on 2nd-to-last day',
      );
    });

    test('describes monthly interval', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.monthly,
        interval: 3,
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every 3 months on 21st',
      );
    });

    test('describes until date', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.daily,
        until: DateTime(2027, 1, 4),
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every day, until 4 Jan',
      );
    });

    test('describes singular count correctly', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.weekly,
        count: 1,
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every week on Mon, 1 time',
      );
    });

    test('describes plural count correctly', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.weekly,
        count: 10,
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every week on Mon, 10 times',
      );
    });

    test('describes one skipped date', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.daily,
        skipDates: {DateTime(2026, 12, 25)},
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every day, except 25 Dec',
      );
    });

    test('describes two skipped dates', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.daily,
        skipDates: {
          DateTime(2026, 12, 25),
          DateTime(2026, 12, 26),
        },
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every day, except 25 Dec and 26 Dec',
      );
    });

    test('summarizes more than two skipped dates', () {
      final recurrence = MarkdayRecurrence(
        frequency: MarkdayFrequency.daily,
        skipDates: {
          DateTime(2026, 12, 25),
          DateTime(2026, 12, 26),
          DateTime(2026, 12, 27),
        },
      );

      expect(
        describeRecurrence(recurrence, start: start),
        'Every day, except 3 days',
      );
    });
  });
}
