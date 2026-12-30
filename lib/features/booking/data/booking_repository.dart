import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/token_vault.dart';
import '../domain/booking_models.dart';

class BookingRepository {
  BookingRepository(this._dio, this._passCache);

  final Dio _dio;
  final OfflinePassCache _passCache;

  Future<MarketplaceQuote> fetchQuote({
    required String venueId,
    required String packageId,
    required String businessDate,
    required String startAtIso,
    required String endAtIso,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.marketplaceQuote,
        data: {
          'venueId': venueId,
          'packageId': packageId,
          'businessDate': businessDate,
          'startAt': startAtIso,
          'endAt': endAtIso,
        },
      );
      return MarketplaceQuote.fromJson(res.data!);
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<({MarketplaceBooking booking, CashfreePaymentSession? payment})>
  submitBookingRequest({
    required String venueId,
    required String packageId,
    required String businessDate,
    required String startAtIso,
    required String endAtIso,
    required bool payReservationFee,
    required String idempotencyKey,
    String? notes,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.marketplaceBookings,
        data: {
          'venueId': venueId,
          'packageId': packageId,
          'businessDate': businessDate,
          'startAt': startAtIso,
          'endAt': endAtIso,
          'payReservationFee': payReservationFee,
          if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
        },
        options: Options(headers: {'Idempotency-Key': idempotencyKey}),
      );
      final data = res.data!;
      final booking = MarketplaceBooking.fromJson(
        data['booking'] as Map<String, dynamic>,
      );
      final rawPayment = data['payment'] as Map<String, dynamic>?;
      final payment = rawPayment == null
          ? null
          : CashfreePaymentSession.fromJson(rawPayment);
      return (booking: booking, payment: payment);
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<({List<MarketplaceBooking> items, bool fromCache, DateTime? syncedAt})>
  fetchMyBookings() async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        ApiPaths.marketplaceBookings,
      );
      final rawList = (res.data?['items'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final items = rawList.map(MarketplaceBooking.fromJson).toList();

      // Cache approved/checked-in passes encrypted locally for offline gate display
      final passRows = rawList
          .where(
            (r) =>
                r['status'] == 'APPROVED' ||
                r['status'] == 'ATTENDANCE_CONFIRMED' ||
                r['status'] == 'CHECKED_IN',
          )
          .toList();
      await _passCache.savePasses(passRows);

      return (items: items, fromCache: false, syncedAt: DateTime.now());
    } catch (e) {
      final cached = await _passCache.readPasses();
      if (cached.items.isNotEmpty) {
        return (
          items: cached.items.map(MarketplaceBooking.fromJson).toList(),
          fromCache: true,
          syncedAt: cached.syncedAt,
        );
      }
      throw mapDioError(e);
    }
  }

  Future<MarketplaceBooking> fetchBookingDetail(String id) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        ApiPaths.bookingDetail(id),
      );
      return MarketplaceBooking.fromJson(
        res.data!['booking'] as Map<String, dynamic>,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<({bool paid, String outcome, MarketplaceBooking booking})>
  verifyPayment(String bookingId) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.bookingVerifyPayment(bookingId),
      );
      final data = res.data!;
      return (
        paid: data['paid'] == true,
        outcome: (data['outcome'] as String?) ?? '',
        booking: MarketplaceBooking.fromJson(
          data['booking'] as Map<String, dynamic>,
        ),
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<({bool paid, String outcome, MarketplaceBooking booking})> mockPay({
    required String bookingId,
    required String outcome, // SUCCESS | FAIL | LATE_CAPTURE_AFTER_EXPIRY
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.bookingMockPay(bookingId),
        data: {'outcome': outcome},
      );
      final data = res.data!;
      return (
        paid: data['paid'] == true,
        outcome: (data['outcome'] as String?) ?? '',
        booking: MarketplaceBooking.fromJson(
          data['booking'] as Map<String, dynamic>,
        ),
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<MarketplaceBooking> confirmAttendance(String id) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.confirmAttendance(id),
      );
      return MarketplaceBooking.fromJson(
        res.data!['booking'] as Map<String, dynamic>,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<({MarketplaceBooking booking, int refundPercent, int refundPaise})>
  cancelBooking(String id, {String? reason}) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.bookingCancel(id),
        data: {if (reason != null && reason.isNotEmpty) 'reason': reason},
      );
      final data = res.data!;
      return (
        booking: MarketplaceBooking.fromJson(
          data['booking'] as Map<String, dynamic>,
        ),
        refundPercent: (data['refundPercent'] as num?)?.toInt() ?? 0,
        refundPaise: (data['refundPaise'] as num?)?.toInt() ?? 0,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<DigitalReceipt> fetchReceipt(String bookingId) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        ApiPaths.bookingReceipt(bookingId),
      );
      return DigitalReceipt.fromJson(
        res.data!['receipt'] as Map<String, dynamic>,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<DigitalReceipt> acknowledgeReceipt(String bookingId) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.receiptAck(bookingId),
      );
      return DigitalReceipt.fromJson(
        res.data!['receipt'] as Map<String, dynamic>,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<void> openDispute({
    required String bookingId,
    required String category,
    required String description,
  }) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        ApiPaths.bookingDisputes(bookingId),
        data: {'category': category, 'description': description},
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<void> submitReview({
    required String bookingId,
    required int rating,
    String? comment,
  }) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        ApiPaths.bookingReview(bookingId),
        data: {'rating': rating, 'comment': comment ?? ''},
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }
}

final bookingRepositoryProvider = Provider<BookingRepository>(
  (ref) => BookingRepository(
    ref.watch(apiClientProvider),
    ref.watch(offlinePassCacheProvider),
  ),
);
