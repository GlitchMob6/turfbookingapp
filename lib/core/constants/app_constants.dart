class ApiPaths {
  static const config = '/api/config';
  static const venues = '/api/venues';
  static String venueDetail(String idOrSlug) => '/api/venues/$idOrSlug';
  static String venueAvailability(String idOrSlug) =>
      '/api/venues/$idOrSlug/availability';
  static String venueReviews(String idOrSlug) =>
      '/api/venues/$idOrSlug/reviews';

  static const otpRequest = '/api/auth/otp/request';
  static const googleAuth = '/api/auth/google';
  static const linkPhone = '/api/auth/phone/link';
  static const authMe = '/api/auth/me';
  static const authProfile = '/api/auth/profile';
  static const authRefresh = '/api/auth/refresh';
  static const authLogout = '/api/auth/logout';
  static const authAccount = '/api/auth/account';
  static const staffLogin = '/api/auth/staff/login';

  static const marketplaceQuote = '/api/marketplace/quote';
  static const marketplaceBookings = '/api/marketplace/bookings';
  static String bookingDetail(String id) => '/api/marketplace/bookings/$id';
  static String bookingVerifyPayment(String id) =>
      '/api/marketplace/bookings/$id/verify-payment';
  static String bookingMockPay(String id) =>
      '/api/marketplace/bookings/$id/mock-pay';
  static String bookingCancel(String id) =>
      '/api/marketplace/bookings/$id/cancel';
  static String confirmAttendance(String id) =>
      '/api/marketplace/bookings/$id/confirm-attendance';
  static String bookingReceipt(String id) =>
      '/api/marketplace/bookings/$id/receipt';
  static String receiptAck(String id) =>
      '/api/marketplace/bookings/$id/receipt/acknowledge';
  static String bookingDisputes(String id) =>
      '/api/marketplace/bookings/$id/disputes';
  static String bookingReview(String id) =>
      '/api/marketplace/bookings/$id/review';

  static const staffMe = '/api/staff/me';
  static const staffBookings = '/api/staff/bookings';
  static const staffLookup = '/api/staff/bookings/lookup';
  static String staffCheckIn(String id) => '/api/staff/bookings/$id/check-in';
  static String staffComplete(String id) => '/api/staff/bookings/$id/complete';
  static String staffNoShow(String id) => '/api/staff/bookings/$id/no-show';
  static String ownerApprove(String id) => '/api/owner/bookings/$id/approve';
  static String ownerReject(String id) => '/api/owner/bookings/$id/reject';
}

/// Centralized English UI strings ready for future ARB/l10n extraction.
class AppStrings {
  static const defaultBrandName = 'BookYourPlay';
  static const defaultShortName = 'BYP';

  static const approvalRequiredNotice =
      'Every booking requires manual approval from the venue owner or manager '
      '(usually within 15 minutes). Paying a reservation fee never bypasses '
      'approval — rejected or unanswered requests are refunded 100%.';

  static const postpaidNote =
      'Any paid reservation fee is an advance deducted from your final bill.';

  static const attendanceConfirmationNote =
      'Confirming attendance keeps your approved booking active without any '
      'extra charge or second approval.';

  static const webPortalRedirectTitle = 'Use the Web Portal';
  static const webPortalRedirectBody =
      'Owner, Manager, and Super Admin accounts are managed on the '
      'BookYourPlay Web Portal. This Android app supports Customers and '
      'Venue Staff only.';
}
