import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/env_config.dart';
import '../errors/api_exception.dart';
import '../storage/token_vault.dart';
import 'auth_interceptor.dart';

final envConfigProvider = Provider<EnvConfig>(
  (ref) => EnvConfig.fromDartDefine(),
);

/// Callback invoked when refresh fails / session is revoked so AuthController wipes state.
final sessionExpiredSignalProvider = StateProvider<int>((ref) => 0);

final apiClientProvider = Provider<Dio>((ref) {
  final env = ref.watch(envConfigProvider);
  final vault = ref.watch(tokenVaultProvider);
  final passCache = ref.watch(offlinePassCacheProvider);

  BaseOptions options() => BaseOptions(
    baseUrl: env.apiBaseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 20),
    sendTimeout: const Duration(seconds: 15),
    headers: const {
      'Content-Type': 'application/json',
      'X-Client-Platform': 'android',
      'X-Auth-Mode': 'bearer',
    },
  );

  final dio = Dio(options());
  final refreshDio = Dio(options());

  dio.interceptors.add(
    AuthInterceptor(
      dio: dio,
      refreshDio: refreshDio,
      vault: vault,
      onSessionExpired: () async {
        await vault.clear();
        await passCache.clear();
        ref.read(sessionExpiredSignalProvider.notifier).state++;
      },
    ),
  );

  return dio;
});

ApiException mapDioError(Object err) {
  if (err is ApiException) return err;
  if (err is DioException) {
    if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      return const NetworkException();
    }

    final status = err.response?.statusCode;
    final data = err.response?.data;
    final message = (data is Map<String, dynamic> && data['error'] is String)
        ? data['error'] as String
        : 'Something went wrong. Please try again.';
    final code = (data is Map<String, dynamic> && data['code'] is String)
        ? data['code'] as String
        : null;

    return switch (status) {
      401 => UnauthorizedException(message: message, code: code),
      403 => ForbiddenException(message: message, code: code),
      409 => ConflictException(
        message: message,
        code: code ?? 'RESOURCE_CONFLICT',
        blockingBookings:
            (data is Map<String, dynamic> && data['blockingBookings'] is List)
            ? (data['blockingBookings'] as List)
                  .whereType<Map<String, dynamic>>()
                  .toList()
            : const [],
      ),
      429 => RateLimitException(message: message),
      400 || 422 => ValidationException(
        message: message,
        code: code ?? 'VALIDATION_ERROR',
        statusCode: status,
      ),
      _ => ServerException(message: message, code: code, statusCode: status),
    };
  }
  return ServerException(message: err.toString());
}

final isOnlineProvider = StreamProvider<bool>((ref) async* {
  final connectivity = Connectivity();
  final initial = await connectivity.checkConnectivity();
  yield !initial.contains(ConnectivityResult.none);
  await for (final results in connectivity.onConnectivityChanged) {
    yield !results.contains(ConnectivityResult.none);
  }
});
