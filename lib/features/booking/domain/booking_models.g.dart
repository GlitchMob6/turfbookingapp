// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuoteBreakdownLine _$QuoteBreakdownLineFromJson(Map<String, dynamic> json) =>
    _QuoteBreakdownLine(
      label: json['label'] as String? ?? '',
      offsetStartMinutes: (json['offsetStartMinutes'] as num?)?.toInt() ?? 0,
      offsetEndMinutes: (json['offsetEndMinutes'] as num?)?.toInt() ?? 0,
      ratePerHourPaise: (json['ratePerHourPaise'] as num?)?.toInt() ?? 0,
      amountPaise: (json['amountPaise'] as num?)?.toInt() ?? 0,
      isPeak: json['isPeak'] as bool? ?? false,
    );

Map<String, dynamic> _$QuoteBreakdownLineToJson(_QuoteBreakdownLine instance) =>
    <String, dynamic>{
      'label': instance.label,
      'offsetStartMinutes': instance.offsetStartMinutes,
      'offsetEndMinutes': instance.offsetEndMinutes,
      'ratePerHourPaise': instance.ratePerHourPaise,
      'amountPaise': instance.amountPaise,
      'isPeak': instance.isPeak,
    };

_MarketplaceQuote _$MarketplaceQuoteFromJson(Map<String, dynamic> json) =>
    _MarketplaceQuote(
      venueId: json['venueId'] as String,
      packageId: json['packageId'] as String,
      dayType: json['dayType'] as String,
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      subtotalPaise: (json['subtotalPaise'] as num).toInt(),
      discountPaise: (json['discountPaise'] as num).toInt(),
      totalPaise: (json['totalPaise'] as num).toInt(),
      reservationFeeMode: json['reservationFeeMode'] as String,
      suggestedReservationFeePaise:
          (json['suggestedReservationFeePaise'] as num).toInt(),
      remainingPayableIfFeePaidPaise:
          (json['remainingPayableIfFeePaidPaise'] as num).toInt(),
      breakdown:
          (json['breakdown'] as List<dynamic>?)
              ?.map(
                (e) => QuoteBreakdownLine.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MarketplaceQuoteToJson(_MarketplaceQuote instance) =>
    <String, dynamic>{
      'venueId': instance.venueId,
      'packageId': instance.packageId,
      'dayType': instance.dayType,
      'durationMinutes': instance.durationMinutes,
      'subtotalPaise': instance.subtotalPaise,
      'discountPaise': instance.discountPaise,
      'totalPaise': instance.totalPaise,
      'reservationFeeMode': instance.reservationFeeMode,
      'suggestedReservationFeePaise': instance.suggestedReservationFeePaise,
      'remainingPayableIfFeePaidPaise': instance.remainingPayableIfFeePaidPaise,
      'breakdown': instance.breakdown,
    };

_MarketplaceBooking _$MarketplaceBookingFromJson(Map<String, dynamic> json) =>
    _MarketplaceBooking(
      id: json['id'] as String,
      bookingCode: json['bookingCode'] as String,
      venueId: json['venueId'] as String,
      venueName: json['venueName'] as String? ?? '',
      venueSlug: json['venueSlug'] as String? ?? '',
      packageId: json['packageId'] as String,
      venueTimezone: json['venueTimezone'] as String? ?? 'Asia/Kolkata',
      businessDate: json['businessDate'] as String,
      startAt: DateTime.parse(json['startAt'] as String),
      endAt: DateTime.parse(json['endAt'] as String),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      status: $enumDecode(_$BookingStatusEnumMap, json['status']),
      approvalDeadlineAt: json['approvalDeadlineAt'] == null
          ? null
          : DateTime.parse(json['approvalDeadlineAt'] as String),
      checkoutExpiresAt: json['checkoutExpiresAt'] == null
          ? null
          : DateTime.parse(json['checkoutExpiresAt'] as String),
      totalPaise: (json['totalPaise'] as num?)?.toInt() ?? 0,
      reservationFeeMode: json['reservationFeeMode'] as String? ?? 'NONE',
      reservationFeeStatus:
          json['reservationFeeStatus'] as String? ?? 'NOT_REQUIRED',
      reservationFeePaise: (json['reservationFeePaise'] as num?)?.toInt() ?? 0,
      remainingDuePaise: (json['remainingDuePaise'] as num?)?.toInt() ?? 0,
      actualCollectedPaise: (json['actualCollectedPaise'] as num?)?.toInt(),
      collectionStatus: json['collectionStatus'] as String? ?? 'DUE',
      varianceReason: json['varianceReason'] as String?,
      disputeStatus: json['disputeStatus'] as String? ?? 'NONE',
      rejectedReason: json['rejectedReason'] as String?,
      cancelledReason: json['cancelledReason'] as String?,
      qrPayload: json['qrPayload'] as String?,
    );

Map<String, dynamic> _$MarketplaceBookingToJson(_MarketplaceBooking instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookingCode': instance.bookingCode,
      'venueId': instance.venueId,
      'venueName': instance.venueName,
      'venueSlug': instance.venueSlug,
      'packageId': instance.packageId,
      'venueTimezone': instance.venueTimezone,
      'businessDate': instance.businessDate,
      'startAt': instance.startAt.toIso8601String(),
      'endAt': instance.endAt.toIso8601String(),
      'durationMinutes': instance.durationMinutes,
      'status': _$BookingStatusEnumMap[instance.status]!,
      'approvalDeadlineAt': instance.approvalDeadlineAt?.toIso8601String(),
      'checkoutExpiresAt': instance.checkoutExpiresAt?.toIso8601String(),
      'totalPaise': instance.totalPaise,
      'reservationFeeMode': instance.reservationFeeMode,
      'reservationFeeStatus': instance.reservationFeeStatus,
      'reservationFeePaise': instance.reservationFeePaise,
      'remainingDuePaise': instance.remainingDuePaise,
      'actualCollectedPaise': instance.actualCollectedPaise,
      'collectionStatus': instance.collectionStatus,
      'varianceReason': instance.varianceReason,
      'disputeStatus': instance.disputeStatus,
      'rejectedReason': instance.rejectedReason,
      'cancelledReason': instance.cancelledReason,
      'qrPayload': instance.qrPayload,
    };

const _$BookingStatusEnumMap = {
  BookingStatus.pendingPayment: 'PENDING_PAYMENT',
  BookingStatus.pendingApproval: 'PENDING_APPROVAL',
  BookingStatus.approved: 'APPROVED',
  BookingStatus.attendanceConfirmed: 'ATTENDANCE_CONFIRMED',
  BookingStatus.checkedIn: 'CHECKED_IN',
  BookingStatus.completed: 'COMPLETED',
  BookingStatus.rejected: 'REJECTED',
  BookingStatus.approvalExpired: 'APPROVAL_EXPIRED',
  BookingStatus.cancelledByCustomer: 'CANCELLED_BY_CUSTOMER',
  BookingStatus.autoCancelledNoConfirm: 'AUTO_CANCELLED_NO_CONFIRM',
  BookingStatus.cancelledByVenue: 'CANCELLED_BY_VENUE',
  BookingStatus.noShow: 'NO_SHOW',
  BookingStatus.paymentFailed: 'PAYMENT_FAILED',
};

_DigitalReceipt _$DigitalReceiptFromJson(Map<String, dynamic> json) =>
    _DigitalReceipt(
      id: json['id'] as String,
      bookingId: json['bookingId'] as String,
      bookingCode: json['bookingCode'] as String,
      totalPaise: (json['totalPaise'] as num).toInt(),
      reservationFeePaise: (json['reservationFeePaise'] as num).toInt(),
      remainingDuePaise: (json['remainingDuePaise'] as num).toInt(),
      actualCollectedPaise: (json['actualCollectedPaise'] as num).toInt(),
      collectionMethod: json['collectionMethod'] as String,
      variancePaise: (json['variancePaise'] as num?)?.toInt() ?? 0,
      varianceReason: json['varianceReason'] as String?,
      customerAckStatus: json['customerAckStatus'] as String? ?? 'PENDING',
      issuedAt: DateTime.parse(json['issuedAt'] as String),
    );

Map<String, dynamic> _$DigitalReceiptToJson(_DigitalReceipt instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bookingId': instance.bookingId,
      'bookingCode': instance.bookingCode,
      'totalPaise': instance.totalPaise,
      'reservationFeePaise': instance.reservationFeePaise,
      'remainingDuePaise': instance.remainingDuePaise,
      'actualCollectedPaise': instance.actualCollectedPaise,
      'collectionMethod': instance.collectionMethod,
      'variancePaise': instance.variancePaise,
      'varianceReason': instance.varianceReason,
      'customerAckStatus': instance.customerAckStatus,
      'issuedAt': instance.issuedAt.toIso8601String(),
    };

_CashfreePaymentSession _$CashfreePaymentSessionFromJson(
  Map<String, dynamic> json,
) => _CashfreePaymentSession(
  cfOrderId: json['cfOrderId'] as String,
  paymentSessionId: json['paymentSessionId'] as String,
  amountPaise: (json['amountPaise'] as num).toInt(),
  environment: json['environment'] as String,
  mock: json['mock'] as bool? ?? false,
);

Map<String, dynamic> _$CashfreePaymentSessionToJson(
  _CashfreePaymentSession instance,
) => <String, dynamic>{
  'cfOrderId': instance.cfOrderId,
  'paymentSessionId': instance.paymentSessionId,
  'amountPaise': instance.amountPaise,
  'environment': instance.environment,
  'mock': instance.mock,
};
