import 'package:intl/intl.dart';

class HelperFunctions {
  static String formatClock(DateTime dt) {
    return DateFormat('HH:mm').format(dt);
  }

  static String formatDateWeek(DateTime dt) {
    final dayName = DateFormat('E').format(dt);
    final day = dt.day;
    final monthName = DateFormat('MMM').format(dt);
    final weekNumber = _weekNumber(dt);
    return '$dayName, $monthName $day, Week $weekNumber';
  }

  static String elapsedString(DateTime from, DateTime to) {
    final seconds = to.difference(from).inSeconds;

    if (seconds < 60) return '$seconds seconds';

    final minutes = seconds ~/ 60;
    if (minutes < 60) return '$minutes minutes';

    final hours = minutes ~/ 60;
    if (hours < 24) return '$hours hours';

    final days = hours ~/ 24;
    if (days < 30) return '$days days';

    final months = days ~/ 30;
    return '$months months';
  }

  static int _weekNumber(DateTime date) {
    final firstDayOfYear = DateTime(date.year, 1, 1);
    final daysSinceFirstDay = date.difference(firstDayOfYear).inDays;
    return ((daysSinceFirstDay + firstDayOfYear.weekday - 1) / 7).ceil();
  }

  static bool isPrime(int number) {
    if (number < 2) return false;
    if (number == 2) return true;
    if (number % 2 == 0) return false;

    for (int i = 3; i < number; i += 2) {
      if (number % i == 0) return false;
    }
    return true;
  }
}
