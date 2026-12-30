import 'package:bookyourplace/core/config/env_config.dart';
import 'package:bookyourplace/core/network/dio_client.dart';
import 'package:bookyourplace/features/booking/domain/booking_models.dart';
import 'package:bookyourplace/features/booking/presentation/checkout_screen.dart';
import 'package:bookyourplace/features/config/data/config_repository.dart';
import 'package:bookyourplace/features/config/domain/platform_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final sampleBooking = MarketplaceBooking(
    id: 'bk-1',
    bookingCode: 'GP-261230-TEST',
    venueId: 'v-1',
    venueName: 'Sai Sports Turf',
    venueSlug: 'sai-sports-turf',
    packageId: 'pkg-1',
    businessDate: '2026-12-30',
    startAt: DateTime.utc(2026, 12, 30, 0, 30), // 6:00am IST
    endAt: DateTime.utc(2026, 12, 30, 1, 30), // 7:00am IST
    durationMinutes: 60,
    status: BookingStatus.pendingPayment,
    checkoutExpiresAt: DateTime.now().add(const Duration(minutes: 9)),
    totalPaise: 120000,
    reservationFeeMode: 'MANDATORY',
    reservationFeeStatus: 'PENDING',
    reservationFeePaise: 30000,
    remainingDuePaise: 90000,
  );

  testWidgets(
    'CheckoutScreen shows 6:00am to 7:00am, bill breakdown, and dev mock CTA in dev mode',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            envConfigProvider.overrideWithValue(
              const EnvConfig(
                env: AppEnv.dev,
                apiBaseUrl: 'http://10.0.2.2:3000',
                cashfreeEnv: 'SANDBOX',
              ),
            ),
            platformConfigProvider.overrideWith(
              (ref) async => const PlatformConfig(
                payments: PaymentConfig(cashfreeMockMode: true),
              ),
            ),
          ],
          child: MaterialApp(
            home: CheckoutScreen(
              bookingId: sampleBooking.id,
              initialBooking: sampleBooking,
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('GP-261230-TEST'), findsOneWidget);
      expect(find.text('Sai Sports Turf'), findsOneWidget);
      expect(find.textContaining('6:00am to 7:00am'), findsOneWidget);
      expect(find.textContaining('Manual Venue Approval'), findsNothing);
      expect(find.textContaining('manual approval'), findsOneWidget);
      expect(find.textContaining('Dev Mock'), findsOneWidget);
    },
  );

  testWidgets('CheckoutScreen hides Dev Mock button in prod builds', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          envConfigProvider.overrideWithValue(
            const EnvConfig(
              env: AppEnv.prod,
              apiBaseUrl: 'https://api.example',
              cashfreeEnv: 'PRODUCTION',
            ),
          ),
          platformConfigProvider.overrideWith(
            (ref) async => const PlatformConfig(
              payments: PaymentConfig(cashfreeMockMode: true),
            ),
          ),
        ],
        child: MaterialApp(
          home: CheckoutScreen(
            bookingId: sampleBooking.id,
            initialBooking: sampleBooking,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.textContaining('Dev Mock'), findsNothing);
    expect(find.textContaining('Verify Cashfree Payment'), findsOneWidget);
  });
}
