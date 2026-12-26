import 'package:intl/intl.dart';

/// Exact integer-paise INR formatter. Never uses double arithmetic for money math.
class MoneyFormatter {
  static final NumberFormat _inrWhole = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static final NumberFormat _inrPaise = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static String formatPaise(int paise) {
    final isNeg = paise < 0;
    final abs = paise.abs();
    final rupees = abs ~/ 100;
    final remainder = abs % 100;
    final formatted = remainder == 0
        ? _inrWhole.format(rupees)
        : _inrPaise.format(abs / 100);
    return isNeg ? '−$formatted' : formatted;
  }
}

class PhoneValidator {
  static String? normalizeIndian(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^\d+]'), '');
    if (RegExp(r'^\+91[6-9]\d{9}$').hasMatch(digits)) return digits;
    if (RegExp(r'^91[6-9]\d{9}$').hasMatch(digits)) return '+$digits';
    if (RegExp(r'^[6-9]\d{9}$').hasMatch(digits)) return '+91$digits';
    if (RegExp(r'^0[6-9]\d{9}$').hasMatch(digits)) {
      return '+91${digits.substring(1)}';
    }
    return null;
  }

  static String mask(String phoneE164) {
    if (phoneE164.length < 4) return phoneE164;
    final last3 = phoneE164.substring(phoneE164.length - 3);
    return '+91 ••••• ••$last3';
  }
}

/// Strictly validates untrusted QR inputs (`BYT1:<bookingCode>:<sig12>`) without launching URLs.
class QrPayloadParser {
  static final RegExp _bytQr = RegExp(
    r'^BYT1:([A-Z0-9-]{4,32}):([A-Za-z0-9_-]{12})$',
  );
  static final RegExp _manualCode = RegExp(r'^[A-Z0-9-]{4,32}$');

  static ({bool isQr, String? bookingCode, String? rawQr}) parse(String input) {
    final trimmed = input.trim();
    final match = _bytQr.firstMatch(trimmed);
    if (match != null) {
      return (isQr: true, bookingCode: match.group(1), rawQr: trimmed);
    }
    final upper = trimmed.toUpperCase();
    if (_manualCode.hasMatch(upper)) {
      return (isQr: false, bookingCode: upper, rawQr: null);
    }
    return (isQr: false, bookingCode: null, rawQr: null);
  }
}
