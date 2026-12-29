import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/errors/api_exception.dart';

/// Abstract wrapper so unit tests can mock Google Sign-In cleanly.
abstract class GoogleAuthService {
  /// Launches native Google Sign-In (Android Credential Manager) and returns
  /// an ID token, or `null` if the user dismissed/canceled the account picker.
  Future<String?> requestIdToken({required String serverClientId});

  /// Best-effort sign out from Google so account switching works on next login.
  Future<void> signOut();
}

class PlatformGoogleAuthService implements GoogleAuthService {
  PlatformGoogleAuthService();

  String? _initializedServerClientId;

  Future<void> _ensureInitialized(String serverClientId) async {
    if (_initializedServerClientId == serverClientId) return;
    await GoogleSignIn.instance.initialize(serverClientId: serverClientId);
    _initializedServerClientId = serverClientId;
  }

  @override
  Future<String?> requestIdToken({required String serverClientId}) async {
    if (serverClientId.trim().isEmpty) {
      throw const ServerException(
        message: 'Google Sign-In is not configured for this build.',
        code: 'GOOGLE_AUTH_DISABLED',
      );
    }

    try {
      await _ensureInitialized(serverClientId.trim());
      final account = await GoogleSignIn.instance.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        throw const UnauthorizedException(
          message: 'Google did not return an ID token. Please try again.',
          code: 'GOOGLE_TOKEN_INVALID',
        );
      }
      return idToken;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return null;
      }
      throw UnauthorizedException(
        message: e.description?.isNotEmpty == true
            ? e.description!
            : 'Google Sign-In could not be completed. Please try again.',
        code: 'GOOGLE_SIGN_IN_FAILED',
      );
    }
  }

  @override
  Future<void> signOut() async {
    try {
      if (_initializedServerClientId != null) {
        await GoogleSignIn.instance.signOut();
      }
    } catch (_) {
      // Never block local logout if Google Play services sign-out fails
    }
  }
}

final googleAuthServiceProvider = Provider<GoogleAuthService>(
  (ref) => PlatformGoogleAuthService(),
);
