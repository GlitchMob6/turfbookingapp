import 'package:bookyourplace/core/logging/app_logger.dart';
import 'package:bookyourplace/core/time/venue_time_helper.dart';
import 'package:bookyourplace/core/utils/formatters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MoneyFormatter (integer paise)', () {
    test('formats whole INR and paise cleanly with Indian grouping', () {
      expect(MoneyFormatter.formatPaise(0), '₹0');
      expect(MoneyFormatter.formatPaise(20000), '₹200');
      expect(MoneyFormatter.formatPaise(100000), '₹1,000');
      expect(MoneyFormatter.formatPaise(125050), '₹1,250.50');
      expect(MoneyFormatter.formatPaise(-5000), '−₹50');
    });
  });

  group('PhoneValidator', () {
    test('normalizes valid Indian mobile formats and masks PII', () {
      expect(PhoneValidator.normalizeIndian('9876543210'), '+919876543210');
      expect(
        PhoneValidator.normalizeIndian('+91 98765-43210'),
        '+919876543210',
      );
      expect(PhoneValidator.normalizeIndian('09876543210'), '+919876543210');
      expect(PhoneValidator.normalizeIndian('12345'), isNull);
      expect(PhoneValidator.mask('+919876543210'), '+91 ••••• ••210');
    });
  });

  group('QrPayloadParser', () {
    test('accepts BYT1 signed QR payloads and manual codes, rejects URLs', () {
      final qr = QrPayloadParser.parse('BYT1:BYT-261226-A1B2:AbCdEfGhIjKl');
      expect(qr.isQr, isTrue);
      expect(qr.bookingCode, 'BYT-261226-A1B2');

      final manual = QrPayloadParser.parse('byt-261226-a1b2');
      expect(manual.isQr, isFalse);
      expect(manual.bookingCode, 'BYT-261226-A1B2');

      final phish = QrPayloadParser.parse('https://evil.example/payload');
      expect(phish.isQr, isFalse);
      expect(phish.bookingCode, isNull);
    });
  });

  group('AppLogger redaction', () {
    test('redacts Bearer JWTs and full Indian phone numbers', () {
      final redacted = AppLogger.redact(
        'Authorization: Bearer eyJabc.def.ghi phone=+919876543210',
      );
      expect(redacted.contains('eyJabc'), isFalse);
      expect(redacted.contains('Bearer [REDACTED]'), isTrue);
      expect(redacted.contains('9876543210'), isFalse);
    });
  });

  group('VenueTimeHelper', () {
    test('formats IST ranges and countdowns accurately', () {
      final start = DateTime.utc(2026, 12, 26, 12, 30); // 18:00 IST
      final end = DateTime.utc(2026, 12, 26, 14, 0); // 19:30 IST
      expect(
        VenueTimeHelper.formatTimeRange(start, end, 'Asia/Kolkata'),
        '06:00 PM – 07:30 PM IST',
      );
      expect(
        VenueTimeHelper.formatCountdown(
          const Duration(minutes: 14, seconds: 5),
        ),
        '14:05',
      );
      expect(
        VenueTimeHelper.formatCountdown(const Duration(seconds: -1)),
        '00:00',
      );
    });
  });
}
