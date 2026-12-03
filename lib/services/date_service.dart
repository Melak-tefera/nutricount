class DateService {
  // Check whether two dates are the same day
  static bool isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  // Get today's date without time
  static DateTime today() {
    final now = DateTime.now();

    return DateTime(now.year, now.month, now.day);
  }
}
