import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/token_vault.dart';
import '../../config/data/config_repository.dart';
import '../domain/auth_models.dart';
import 'google_auth_service.dart';

class AuthRepository {
  AuthRepository(this._dio, this._vault, this._passCache, this._googleAuth);

  final Dio _dio;
  final TokenVault _vault;
  final OfflinePassCache _passCache;
  final GoogleAuthService _googleAuth;

  Future<({bool sent, int cooldownSeconds, String? devOtp})> requestOtp(
    String phoneE164,
  ) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.otpRequest,
        data: {'phone': phoneE164},
      );
      final data = res.data ?? const {};
      return (
        sent: data['sent'] == true || data['ok'] == true,
        cooldownSeconds:
            (data['cooldownSeconds'] as num?)?.toInt() ??
            (data['resendAfterSeconds'] as num?)?.toInt() ??
            60,
        devOtp: data['devOtp'] as String?,
      );
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<AuthUser?> signInWithGoogle({
    required String serverClientId,
    String deviceName = 'Android',
  }) async {
    final idToken = await _googleAuth.requestIdToken(
      serverClientId: serverClientId,
    );
    if (idToken == null) return null;
    return googleSignIn(idToken: idToken, deviceName: deviceName);
  }

  Future<AuthUser> googleSignIn({
    required String idToken,
    String deviceName = 'Android',
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.googleAuth,
        data: {'idToken': idToken, 'deviceName': deviceName},
        options: Options(
          headers: {'X-Auth-Mode': 'bearer', 'X-Device-Name': deviceName},
        ),
      );
      final data = res.data!;
      await _vault.write(
        StoredSessionTokens(
          accessToken: data['accessToken'] as String,
          refreshToken: data['refreshToken'] as String,
          role: 'CUSTOMER',
        ),
      );
      return AuthUser.fromJson({
        ...(data['user'] as Map<String, dynamic>),
        'role': 'CUSTOMER',
        'needsUsername': data['needsUsername'] == true,
        'needsPhone': data['needsPhone'] == true,
      });
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<AuthUser> linkPhone({
    required String phoneE164,
    required String code,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.linkPhone,
        data: {'phone': phoneE164, 'code': code},
      );
      final u = res.data!['user'] as Map<String, dynamic>;
      return AuthUser.fromJson({
        ...u,
        'role': 'CUSTOMER',
        'needsPhone': u['needsPhone'] == true,
      });
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<AuthUser> staffLogin({
    required String email,
    required String password,
    String? totpCode,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        ApiPaths.staffLogin,
        data: {
          'email': email,
          'password': password,
          if (totpCode != null && totpCode.trim().isNotEmpty)
            'totpCode': totpCode.trim(),
          'deviceName': 'Android',
        },
      );
      final data = res.data!;
      await _vault.write(
        StoredSessionTokens(
          accessToken: data['accessToken'] as String,
          refreshToken: data['refreshToken'] as String,
          role: 'STAFF',
        ),
      );
      return AuthUser.fromJson(data['user'] as Map<String, dynamic>);
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<AuthUser?> restoreSession() async {
    final stored = await _vault.read();
    if (stored == null) return null;
    try {
      if (stored.role == 'CUSTOMER') {
        final res = await _dio.get<Map<String, dynamic>>(ApiPaths.authMe);
        final u = res.data?['user'] as Map<String, dynamic>?;
        if (u == null) return null;
        return AuthUser.fromJson({...u, 'role': 'CUSTOMER'});
      }
      final res = await _dio.get<Map<String, dynamic>>(ApiPaths.staffMe);
      final u = res.data?['user'] as Map<String, dynamic>?;
      if (u == null) return null;
      return AuthUser.fromJson(u);
    } on ApiException {
      await _vault.clear();
      await _passCache.clear();
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<AuthUser> updateUsername(String username) async {
    try {
      final res = await _dio.patch<Map<String, dynamic>>(
        ApiPaths.authProfile,
        data: {'username': username},
      );
      final u = res.data!['user'] as Map<String, dynamic>;
      return AuthUser.fromJson({
        ...u,
        'role': 'CUSTOMER',
        'needsUsername': false,
      });
    } catch (e) {
      throw mapDioError(e);
    }
  }

  Future<void> logout() async {
    try {
      final tokens = await _vault.read();
      await _dio.post<void>(
        ApiPaths.authLogout,
        data: {'refreshToken': tokens?.refreshToken},
      );
    } catch (_) {
      // Always wipe local credentials even when offline
    } finally {
      await _googleAuth.signOut();
      await _vault.clear();
      await _passCache.clear();
    }
  }

  Future<void> deleteAccount() async {
    try {
      await _dio.delete<void>(ApiPaths.authAccount);
      await _googleAuth.signOut();
      await _vault.clear();
      await _passCache.clear();
    } catch (e) {
      throw mapDioError(e);
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(
    ref.watch(apiClientProvider),
    ref.watch(tokenVaultProvider),
    ref.watch(offlinePassCacheProvider),
    ref.watch(googleAuthServiceProvider),
  ),
);

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    ref.listen<int>(sessionExpiredSignalProvider, (prev, next) {
      if (prev != next) {
        state = const AuthState.guest();
      }
    });
    _bootstrap();
    return const AuthState.hydrating();
  }

  Future<void> _bootstrap() async {
    final user = await ref.read(authRepositoryProvider).restoreSession();
    if (user == null) {
      state = const AuthState.guest();
    } else {
      state = AuthState.authenticated(user);
    }
  }

  Future<AuthUser?> signInWithGoogle() async {
    final env = ref.read(envConfigProvider);
    final cfg = ref.read(platformConfigProvider).valueOrNull;
    final serverClientId = env.googleServerClientId.isNotEmpty
        ? env.googleServerClientId
        : (cfg?.auth.googleWebClientId ?? '');
    final user = await ref
        .read(authRepositoryProvider)
        .signInWithGoogle(serverClientId: serverClientId);
    if (user != null) {
      state = AuthState.authenticated(user);
    }
    return user;
  }

  Future<AuthUser> linkPhone({
    required String phoneE164,
    required String code,
  }) async {
    final user = await ref
        .read(authRepositoryProvider)
        .linkPhone(phoneE164: phoneE164, code: code);
    state = AuthState.authenticated(user);
    return user;
  }

  Future<void> staffLogin({
    required String email,
    required String password,
    String? totpCode,
  }) async {
    try {
      final user = await ref
          .read(authRepositoryProvider)
          .staffLogin(email: email, password: password, totpCode: totpCode);
      state = AuthState.authenticated(user);
    } on ForbiddenException catch (e) {
      if (e.code == 'MOBILE_ROLE_NOT_ALLOWED') {
        state = const AuthState.webPortalOnly();
        return;
      }
      rethrow;
    }
  }

  Future<void> updateUsername(String username) async {
    final updated = await ref
        .read(authRepositoryProvider)
        .updateUsername(username);
    state = AuthState.authenticated(updated);
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AuthState.guest();
  }

  Future<void> deleteAccount() async {
    await ref.read(authRepositoryProvider).deleteAccount();
    state = const AuthState.guest();
  }

  void returnToGuest() {
    state = const AuthState.guest();
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);
