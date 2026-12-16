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
    return AppStrings.compactThousands(text);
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

  // Weekday and month names in the current language.
  static List<String> get _weekdays => AppStrings.weekdaysShort;
  static List<String> get _months => AppStrings.monthsShort;

  /// Thousands separators: 50000 → "50,000", -500 → "-500".
  static String thousands(int value) {
    final digits = value.abs().toString();
    final buffer = StringBuffer(value < 0 ? '-' : '');
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  /// Prices (CLAUDE.md §7): "EGP 2,200"; Arabic "2,200 ج.م".
  static String egp(int value) => AppStrings.egpAmount(thousands(value));

  /// Fund amounts with a sign: "+EGP 500", "−EGP 500", "EGP 0".
  static String signedEgp(int value) {
    if (value == 0) return egp(0);
    return '${value > 0 ? '+' : '−'}${egp(value.abs())}';
  }

  /// Dates (CLAUDE.md §7): "Thu, 12 Mar 2026".
  static String fullDate(DateTime d) => AppStrings.dateFull(
    _weekdays[d.weekday - 1],
    d.day,
    _months[d.month - 1],
    d.year,
  );

  /// "Jan 2026".
  static String monthYear(DateTime d) => '${_months[d.month - 1]} ${d.year}';

  /// Trip date range: "12 – 16 Mar", "28 Mar – 2 Apr", "12 Mar" (one day).
  static String dateRange(DateTime start, DateTime end) {
    final endText = '${end.day} ${_months[end.month - 1]}';
    if (isSameDay(start, end)) return endText;
    if (start.year == end.year && start.month == end.month) {
      return '${start.day} – $endText';
    }
    return '${start.day} ${_months[start.month - 1]} – $endText';
  }

  /// "28 Nov".
  static String dayMonth(DateTime d) => '${d.day} ${_months[d.month - 1]}';

  /// "9:00 AM".
  static String time12h(DateTime d) {
    final hour = d.hour % 12 == 0 ? 12 : d.hour % 12;
    final minute = d.minute.toString().padLeft(2, '0');
    return '$hour:$minute ${d.hour < 12 ? AppStrings.timeAm : AppStrings.timePm}';
  }

  /// Day title date: "Thu 12 Mar".
  static String weekdayDayMonth(DateTime d) => AppStrings.dateWeekdayDayMonth(
    _weekdays[d.weekday - 1],
    d.day,
    _months[d.month - 1],
  );

  /// Plan times from minutes after midnight: 540 → "09:00".
  static String time24(int minutes) {
    final h = (minutes ~/ 60) % 24;
    final m = minutes % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
  }

  /// Short durations: 180 → "3h", 90 → "1h 30m", 45 → "45m".
  static String duration(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h == 0) return AppStrings.shortMinutes(m);
    return m == 0
        ? AppStrings.shortHours(h)
        : AppStrings.shortHoursMinutes(h, m);
  }

  /// Exchange rate with two decimals: "50.00".
  static String rate(double value) => value.toStringAsFixed(2);

  /// The date part only (midnight), to compare and count days.
  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static int _dayIndex(DateTime d) =>
      DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;
}
