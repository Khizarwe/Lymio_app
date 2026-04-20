/// Lightweight date/time formatter. Does not require the `intl` package.
abstract final class DateFormatter {
  DateFormatter._();

  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  /// Returns "Mar 6, 2026".
  static String dateOnly(DateTime dt) =>
      '${_months[dt.month - 1]} ${dt.day}, ${dt.year}';

  /// Returns "Mar 6, 2026 • 10:30 AM".
  static String dateTime(DateTime dt) {
    final String date = dateOnly(dt);
    final int hour12 = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final String minute = dt.minute.toString().padLeft(2, '0');
    final String period = dt.hour < 12 ? 'AM' : 'PM';
    return '$date • $hour12:$minute $period';
  }

  /// Returns a human-friendly relative label:
  /// "Today", "Yesterday", or falls back to [dateOnly].
  static String relative(DateTime dt) {
    final DateTime now = DateTime.now();
    final DateTime today = DateTime(now.year, now.month, now.day);
    final DateTime day = DateTime(dt.year, dt.month, dt.day);

    final int diff = today.difference(day).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return dateOnly(dt);
  }
}
