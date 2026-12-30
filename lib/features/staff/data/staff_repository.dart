import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/utils/formatters.dart';
import '../../booking/domain/booking_models.dart';

class StaffLookupResult {
  const StaffLookupResult({
    required this.booking,
    required this.canCheckIn,
    required this.canComplete,
    required this.canMarkNoShow,
  });

  final MarketplaceBooking booking;
  final bool canCheckIn;
  final bool canComplete;
  final bool canMarkNoShow;
}

class StaffRepository {
  StaffRepository(this._dio);
  final Dio _dio;

  Future<List<MarketplaceBooking>> fetchVenueBookings({
    required String venueId,
    required String date,
  }) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        ApiPaths.staffBookings,
        queryParameters: {'venueId': venueId, 'date': date},
      );
      return (res.data?['items'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(MarketplaceBooking.fromJson)
          .toList();
    } catch (e) {
      throw mapDioError(e);
    }
  }

  /// Strictly parses untrusted QR/code input before hitting the server.
  Future<StaffLookupResult> lookupByRawInput(String rawInput) async {
    final parsed = QrPayloadParser.parse(rawInput);
    if (parsed.bookingCode == null) {
      throw const ValidationException(
        message: 'Invalid QR code or booking code format.',
      );
    }

    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.staffLookup,
        data: parsed.isQr
            ? {'qrPayload': parsed.rawQr}
            : {'bookingCode': parsed.bookingCode},
      );
      final data = res.data!;
      final actions = data['actions'] as Map<String, dynamic>? ?? const {};
      return StaffLookupResult(
        booking: MarketplaceBooking.fromJson(
          data['booking'] as Map<String, dynamic>,
        ),
        canCheckIn: actions['canCheckIn'] == true,
        canComplete: actions['canComplete'] == true,
        canMarkNoShow: actions['canMarkNoShow'] == true,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<MarketplaceBooking> checkIn(String bookingId) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.staffCheckIn(bookingId),
      );
      return MarketplaceBooking.fromJson(
        res.data!['booking'] as Map<String, dynamic>,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<MarketplaceBooking> completeBooking({
    required String bookingId,
    required int actualCollectedPaise,
    required String collectionMethod,
    String? varianceReason,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.staffComplete(bookingId),
        data: {
          'actualCollectedPaise': actualCollectedPaise,
          'collectionMethod': collectionMethod,
          if (varianceReason != null && varianceReason.trim().isNotEmpty)
            'varianceReason': varianceReason.trim(),
        },
      );
      return MarketplaceBooking.fromJson(
        res.data!['booking'] as Map<String, dynamic>,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<MarketplaceBooking> markNoShow(String bookingId) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.staffNoShow(bookingId),
      );
      return MarketplaceBooking.fromJson(
        res.data!['booking'] as Map<String, dynamic>,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<MarketplaceBooking> approveBooking(String bookingId) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.ownerApprove(bookingId),
      );
      return MarketplaceBooking.fromJson(
        res.data!['booking'] as Map<String, dynamic>,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<MarketplaceBooking> rejectBooking({
    required String bookingId,
    required String reason,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.ownerReject(bookingId),
        data: {'reason': reason.trim()},
      );
      return MarketplaceBooking.fromJson(
        res.data!['booking'] as Map<String, dynamic>,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }
}

final staffRepositoryProvider = Provider<StaffRepository>(
  (ref) => StaffRepository(ref.watch(apiClientProvider)),
);

final selectedStaffVenueIdProvider = StateProvider<String?>((ref) => null);
