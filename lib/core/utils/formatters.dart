import '../resources/strings.dart';

/// Number and date formats from CLAUDE.md §7.
class Formatters {
  Formatters._();

  /// Ratings show one decimal: 4.9.
  static String rating(double value) => value.toStringAsFixed(1);

  /// Compact counts: 48200 → "48.2k", 9000 → "9k", 900 → "900".
  static String compactCount(int value) {
    if (value < 1000) return '$value';
    final thousands = (value / 100).round() / 10;
    final text = thousands == thousands.roundToDouble()
        ? thousands.toStringAsFixed(0)
        : thousands.toStringAsFixed(1);
    return '${text}k';
  }

  /// Notification age: "10 min", "1 h", "Yesterday", "2 days".
  static String relativeTime(DateTime time, DateTime now) {
    final diff = now.difference(time);
    if (diff.inMinutes < 1) return AppStrings.justNow;
    if (diff.inMinutes < 60) return AppStrings.minutesAgo(diff.inMinutes);
    if (isSameDay(time, now)) return AppStrings.hoursAgo(diff.inHours);
    final days = _dayIndex(now) - _dayIndex(time);
    return days <= 1 ? AppStrings.yesterday : AppStrings.daysAgo(days);
  }

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static int _dayIndex(DateTime d) =>
      DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;
}
