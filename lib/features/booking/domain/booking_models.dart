import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_models.freezed.dart';
part 'booking_models.g.dart';

enum BookingStatus {
  @JsonValue('PENDING_PAYMENT')
  pendingPayment,
  @JsonValue('PENDING_APPROVAL')
  pendingApproval,
  @JsonValue('APPROVED')
  approved,
  @JsonValue('ATTENDANCE_CONFIRMED')
  attendanceConfirmed,
  @JsonValue('CHECKED_IN')
  checkedIn,
  @JsonValue('COMPLETED')
  completed,
  @JsonValue('REJECTED')
  rejected,
  @JsonValue('APPROVAL_EXPIRED')
  approvalExpired,
  @JsonValue('CANCELLED_BY_CUSTOMER')
  cancelledByCustomer,
  @JsonValue('AUTO_CANCELLED_NO_CONFIRM')
  autoCancelledNoConfirm,
  @JsonValue('CANCELLED_BY_VENUE')
  cancelledByVenue,
  @JsonValue('NO_SHOW')
  noShow,
  @JsonValue('PAYMENT_FAILED')
  paymentFailed,
}

enum SlotStatus {
  available,
  pendingPayment,
  pendingApproval,
  booked,
  blocked,
  past;

  static SlotStatus fromWire(String raw) => switch (raw) {
    'AVAILABLE' => SlotStatus.available,
    'PENDING_PAYMENT' => SlotStatus.pendingPayment,
    'PENDING_APPROVAL' => SlotStatus.pendingApproval,
    'BOOKED' => SlotStatus.booked,
    'BLOCKED' => SlotStatus.blocked,
    _ => SlotStatus.past,
  };
}

@freezed
abstract class QuoteBreakdownLine with _$QuoteBreakdownLine {
  const factory QuoteBreakdownLine({
    @Default('') String label,
    @Default(0) int offsetStartMinutes,
    @Default(0) int offsetEndMinutes,
    @Default(0) int ratePerHourPaise,
    @Default(0) int amountPaise,
    @Default(false) bool isPeak,
  }) = _QuoteBreakdownLine;

  factory QuoteBreakdownLine.fromJson(Map<String, dynamic> json) =>
      _$QuoteBreakdownLineFromJson(json);
}

@freezed
abstract class MarketplaceQuote with _$MarketplaceQuote {
  const factory MarketplaceQuote({
    required String venueId,
    required String packageId,
    required String dayType,
    required int durationMinutes,
    required int subtotalPaise,
    required int discountPaise,
    required int totalPaise,
    required String reservationFeeMode,
    required int suggestedReservationFeePaise,
    required int remainingPayableIfFeePaidPaise,
    @Default([]) List<QuoteBreakdownLine> breakdown,
  }) = _MarketplaceQuote;

  factory MarketplaceQuote.fromJson(Map<String, dynamic> json) =>
      _$MarketplaceQuoteFromJson(json);
}

@freezed
abstract class MarketplaceBooking with _$MarketplaceBooking {
  const factory MarketplaceBooking({
    required String id,
    required String bookingCode,
    required String venueId,
    @Default('') String venueName,
    @Default('') String venueSlug,
    required String packageId,
    @Default('Asia/Kolkata') String venueTimezone,
    required String businessDate,
    required DateTime startAt,
    required DateTime endAt,
    required int durationMinutes,
    required BookingStatus status,
    DateTime? approvalDeadlineAt,
    DateTime? checkoutExpiresAt,
    @Default(0) int totalPaise,
    @Default('NONE') String reservationFeeMode,
    @Default('NOT_REQUIRED') String reservationFeeStatus,
    @Default(0) int reservationFeePaise,
    @Default(0) int remainingDuePaise,
    int? actualCollectedPaise,
    @Default('DUE') String collectionStatus,
    String? varianceReason,
    @Default('NONE') String disputeStatus,
    String? rejectedReason,
    String? cancelledReason,
    String? qrPayload,
  }) = _MarketplaceBooking;

  factory MarketplaceBooking.fromJson(Map<String, dynamic> json) =>
      _$MarketplaceBookingFromJson(json);
}

@freezed
abstract class DigitalReceipt with _$DigitalReceipt {
  const factory DigitalReceipt({
    required String id,
    required String bookingId,
    required String bookingCode,
    required int totalPaise,
    required int reservationFeePaise,
    required int remainingDuePaise,
    required int actualCollectedPaise,
    required String collectionMethod,
    @Default(0) int variancePaise,
    String? varianceReason,
    @Default('PENDING') String customerAckStatus,
    required DateTime issuedAt,
  }) = _DigitalReceipt;

  factory DigitalReceipt.fromJson(Map<String, dynamic> json) =>
      _$DigitalReceiptFromJson(json);
}

@freezed
abstract class CashfreePaymentSession with _$CashfreePaymentSession {
  const factory CashfreePaymentSession({
    required String cfOrderId,
    required String paymentSessionId,
    required int amountPaise,
    required String environment,
    @Default(false) bool mock,
  }) = _CashfreePaymentSession;

  factory CashfreePaymentSession.fromJson(Map<String, dynamic> json) =>
      _$CashfreePaymentSessionFromJson(json);
}
