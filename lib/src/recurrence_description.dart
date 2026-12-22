import 'markday_recurrence.dart';

/// Describes when an event repeats in a short sentence.
String describeRecurrence(
  MarkdayRecurrence recurrence, {
  required DateTime start,
}) {
  final interval = recurrence.interval;
  late String description;

  switch (recurrence.frequency) {
    case MarkdayFrequency.daily:
      description = interval == 1 ? 'Every day' : 'Every $interval days';
      break;

    case MarkdayFrequency.weekly:
      final weekdays = recurrence.weekdays.isEmpty
          ? [start.weekday]
          : recurrence.weekdays.toList()
        ..sort();

      const names = [
        'Mon',
        'Tue',
        'Wed',
        'Thu',
        'Fri',
        'Sat',
        'Sun',
      ];

      final days = weekdays.map((day) => names[day - 1]).join(' and ');

      final intervalText =
          interval == 1 ? 'Every week' : 'Every $interval weeks';

      description = '$intervalText on $days';
      break;

    case MarkdayFrequency.monthly:
      final monthDays = recurrence.monthDays.isEmpty
          ? [start.day]
          : recurrence.monthDays.toList()
        ..sort();

      final days = monthDays.map((day) {
        if (day < 0) {
          final distance = day.abs();

          if (distance == 1) return 'last day';

          final suffix = _ordinalSuffix(distance);
          return '$distance$suffix-to-last day';
        }

        return _ordinal(day);
      }).join(' and ');

      final intervalText =
          interval == 1 ? 'Every month' : 'Every $interval months';

      description = '$intervalText on $days';
      break;
  }

  if (recurrence.until != null) {
    description += ', until ${_formatShortDate(recurrence.until!)}';
  }

  if (recurrence.count != null) {
    final count = recurrence.count!;
    description += count == 1 ? ', 1 time' : ', $count times';
  }

  final skippedDates = recurrence.skipDates
      .map((date) => DateTime(date.year, date.month, date.day))
      .toSet()
      .toList()
    ..sort();

  if (skippedDates.length == 1) {
    description += ', except ${_formatShortDate(skippedDates.first)}';
  } else if (skippedDates.length == 2) {
    description += ', except ${_formatShortDate(skippedDates[0])}'
        ' and ${_formatShortDate(skippedDates[1])}';
  } else if (skippedDates.length > 2) {
    description += ', except ${skippedDates.length} days';
  }

  return description;
}

/// Returns an ordinal number, such as 1st, 2nd or 3rd.
String _ordinal(int number) {
  return '$number${_ordinalSuffix(number)}';
}

String _ordinalSuffix(int number) {
  if (number % 100 >= 11 && number % 100 <= 13) {
    return 'th';
  }

  switch (number % 10) {
    case 1:
      return 'st';
    case 2:
      return 'nd';
    case 3:
      return 'rd';
    default:
      return 'th';
  }
}

/// Formats a date as day and abbreviated month.
String _formatShortDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return '${date.day} ${months[date.month - 1]}';
}
