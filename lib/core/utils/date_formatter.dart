// lib/core/utils/date_formatter.dart

/// Helper methods for date formatting
class DateFormatter {
  /// Format year to string (e.g., 2020 → "2020")
  static String formatYear(int year) {
    return year.toString();
  }

  /// Format year range (e.g., 2020, 2021 → "2020-2021")
  static String formatYearRange(int startYear, int endYear) {
    return '$startYear-$endYear';
  }

  /// Format season year (e.g., 2020 → "2020/21")
  static String formatSeasonYear(int year) {
    final nextYearShort = (year + 1).toString().substring(2);
    return '$year/$nextYearShort';
  }

  /// Parse year from string (e.g., "2020" → 2020)
  static int? parseYear(String yearString) {
    return int.tryParse(yearString);
  }

  /// Get current year
  static int getCurrentYear() {
    return DateTime.now().year;
  }

  /// Check if year is in the past
  static bool isYearInPast(int year) {
    return year < getCurrentYear();
  }

  /// Check if year is current year
  static bool isCurrentYear(int year) {
    return year == getCurrentYear();
  }

  /// Check if year is in the future
  static bool isYearInFuture(int year) {
    return year > getCurrentYear();
  }

  /// Private constructor to prevent instantiation
  DateFormatter._();
}
