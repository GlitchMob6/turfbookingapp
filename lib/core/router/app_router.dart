import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/data/auth_repository.dart';
import '../../features/auth/domain/auth_models.dart';
import '../../features/auth/presentation/auth_screens.dart';
import '../../features/booking/domain/booking_models.dart';
import '../../features/booking/presentation/booking_request_screen.dart';
import '../../features/booking/presentation/checkout_screen.dart';
import '../../features/discovery/presentation/discovery_screen.dart';
import '../../features/my_bookings/presentation/my_bookings_screens.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/receipts/presentation/receipt_and_review_screens.dart';
import '../../features/staff/presentation/staff_qr_scanner_screen.dart';
import '../../features/staff/presentation/staff_screens.dart';
import '../../features/venue_detail/presentation/venue_detail_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

bool _isProtectedCustomerPath(String loc) {
  return loc.startsWith('/bookings') ||
      loc.startsWith('/profile/delete-account');
}

/// Centralized GoRouter with role-based redirect guards.
final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authControllerProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    redirect: (context, state) {
      final loc = state.matchedLocation;

      if (authState is AuthHydrating) return null;
      if (authState is AuthWebPortalOnly) {
        return loc == '/staff/web-only' ? null : '/staff/web-only';
      }

      final user = authState is AuthAuthenticated ? authState.user : null;

      if (user != null && user.role == 'STAFF') {
        if (!loc.startsWith('/staff')) return '/staff';
        return null;
      }

      if (loc.startsWith('/staff') &&
          loc != '/staff/login' &&
          loc != '/staff/web-only') {
        return '/';
      }

      if (user == null && _isProtectedCustomerPath(loc)) {
        final next = Uri.encodeComponent(state.uri.toString());
        return '/login?next=$next';
      }

      if (user != null &&
          user.role == 'CUSTOMER' &&
          user.needsUsername &&
          loc != '/login/username') {
        return '/login/username';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (_, _) => const DiscoveryScreen()),
      GoRoute(
        path: '/venues/:idOrSlug',
        builder: (_, state) => VenueDetailScreen(
          idOrSlug: state.pathParameters['idOrSlug']!,
          initialDate: state.uri.queryParameters['date'],
          initialPkgId: state.uri.queryParameters['pkg'],
          initialSlotIso: state.uri.queryParameters['slot'],
        ),
      ),
      GoRoute(
        path: '/venues/:idOrSlug/request',
        builder: (_, state) => BookingRequestScreen(
          venueId: state.pathParameters['idOrSlug']!,
          packageId: state.uri.queryParameters['packageId'] ?? '',
          businessDate: state.uri.queryParameters['date'] ?? '',
          startAtIso: state.uri.queryParameters['startAt'] ?? '',
          endAtIso: state.uri.queryParameters['endAt'] ?? '',
        ),
      ),
      GoRoute(path: '/bookings', builder: (_, _) => const MyBookingsScreen()),
      GoRoute(
        path: '/bookings/:id',
        builder: (_, state) =>
            BookingDetailScreen(bookingId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/bookings/:id/checkout',
        builder: (_, state) {
          final args = state.extra is CheckoutScreenArgs
              ? state.extra as CheckoutScreenArgs
              : null;
          return CheckoutScreen(
            bookingId: state.pathParameters['id']!,
            initialBooking: args?.booking,
            initialPayment: args?.payment,
          );
        },
      ),
      GoRoute(
        path: '/bookings/:id/receipt',
        builder: (_, state) =>
            ReceiptScreen(bookingId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/bookings/:id/review',
        builder: (_, state) =>
            VerifiedReviewScreen(bookingId: state.pathParameters['id']!),
      ),
      GoRoute(path: '/profile', builder: (_, _) => const ProfileScreen()),
      GoRoute(
        path: '/profile/delete-account',
        builder: (_, _) => const DeleteAccountScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (_, state) =>
            LoginScreen(nextRoute: state.uri.queryParameters['next']),
      ),
      GoRoute(
        path: '/login/username',
        builder: (_, _) => const UsernameSetupScreen(),
      ),
      GoRoute(
        path: '/login/phone',
        builder: (_, state) =>
            LinkPhoneScreen(nextRoute: state.uri.queryParameters['next']),
      ),
      GoRoute(
        path: '/staff/login',
        builder: (_, _) => const StaffLoginScreen(),
      ),
      GoRoute(
        path: '/staff/web-only',
        builder: (_, _) => const WebPortalOnlyScreen(),
      ),
      GoRoute(path: '/staff', builder: (_, _) => const StaffOpsHomeScreen()),
      GoRoute(
        path: '/staff/scan',
        builder: (_, _) => const StaffQrScannerScreen(),
      ),
      GoRoute(
        path: '/staff/bookings/:id',
        builder: (_, state) => StaffBookingDetailScreen(
          bookingId: state.pathParameters['id']!,
          initialBooking: state.extra is MarketplaceBooking
              ? state.extra as MarketplaceBooking
              : null,
        ),
      ),
      GoRoute(
        path: '/staff/profile',
        builder: (_, _) => const StaffProfileScreen(),
      ),
    ],
  );
});
