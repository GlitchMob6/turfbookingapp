import 'package:intl/intl.dart';

/// Venue-timezone display helpers.
/// Note: Server computes authoritative schedules, windows, and pricing in venue.timezone.
class VenueTimeHelper {
  static const _istOffset = Duration(hours: 5, minutes: 30);

  /// Converts a UTC timestamp into approximate venue wall-clock DateTime for display.
  /// Handles Asia/Kolkata cleanly offline; falls back to UTC+label for other zones.
  static DateTime toDisplayLocal(DateTime utc, String venueTimezone) {
    final asUtc = utc.toUtc();
    if (venueTimezone == 'Asia/Kolkata') {
      return asUtc.add(_istOffset);
    }
    if (venueTimezone == 'Asia/Dubai') {
      return asUtc.add(const Duration(hours: 4));
    }
    return asUtc;
  }

  static String timezoneAbbrev(String venueTimezone) {
    return switch (venueTimezone) {
      'Asia/Kolkata' => 'IST',
      'Asia/Dubai' => 'GST',
      'UTC' => 'UTC',
      _ => venueTimezone,
    };
  }

  static String formatClock12(DateTime wallClock) {
    final h12 = wallClock.hour % 12 == 0 ? 12 : wallClock.hour % 12;
    final mm = wallClock.minute.toString().padLeft(2, '0');
    final suffix = wallClock.hour < 12 ? 'am' : 'pm';
    return '$h12:$mm$suffix';
  }

  static String formatTimeRange(
    DateTime startUtc,
    DateTime endUtc,
    String venueTimezone,
  ) {
    final s = toDisplayLocal(startUtc, venueTimezone);
    final e = toDisplayLocal(endUtc, venueTimezone);
    return '${formatClock12(s)} to ${formatClock12(e)} ${timezoneAbbrev(venueTimezone)}';
  }

  static String formatDateShort(String yyyyMmDd) {
    final parsed = DateTime.tryParse(yyyyMmDd);
    if (parsed == null) return yyyyMmDd;
    return DateFormat('EEE, d MMM').format(parsed);
  }

  static String formatCountdown(Duration remaining) {
    if (remaining.isNegative) return '00:00';
    final mins = remaining.inMinutes;
    final secs = remaining.inSeconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
}
