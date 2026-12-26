import 'dart:async';

import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import '../storage/token_vault.dart';

/// Attaches Bearer JWT to protected requests and performs single-flight
/// refresh token rotation when concurrent requests receive 401.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.dio,
    required this.refreshDio,
    required this.vault,
    required this.onSessionExpired,
  });

  final Dio dio;
  final Dio refreshDio;
  final TokenVault vault;
  final Future<void> Function() onSessionExpired;

  Completer<StoredSessionTokens?>? _refreshInFlight;

  static bool _isPublicAuthPath(String path) {
    return path.contains(ApiPaths.otpRequest) ||
        path.contains(ApiPaths.otpVerify) ||
        path.contains(ApiPaths.staffLogin) ||
        path.contains(ApiPaths.authRefresh) ||
        path.contains(ApiPaths.config);
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_isPublicAuthPath(options.path)) {
      final tokens = await vault.read();
      if (tokens != null && tokens.accessToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer ${tokens.accessToken}';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final status = err.response?.statusCode;
    final req = err.requestOptions;
    final alreadyRetried = req.extra['_bytRetried'] == true;

    if (status != 401 || alreadyRetried || _isPublicAuthPath(req.path)) {
      handler.next(err);
      return;
    }

    final refreshed = await _refreshSingleFlight();
    if (refreshed == null) {
      await onSessionExpired();
      handler.next(err);
      return;
    }

    try {
      final retryOptions = req.copyWith(
        headers: {
          ...req.headers,
          'Authorization': 'Bearer ${refreshed.accessToken}',
        },
        extra: {...req.extra, '_bytRetried': true},
      );
      final response = await dio.fetch<dynamic>(retryOptions);
      handler.resolve(response);
    } on DioException catch (retryErr) {
      handler.next(retryErr);
    }
  }

  Future<StoredSessionTokens?> _refreshSingleFlight() async {
    if (_refreshInFlight != null) {
      return _refreshInFlight!.future;
    }

    final completer = Completer<StoredSessionTokens?>();
    _refreshInFlight = completer;

    try {
      final current = await vault.read();
      if (current == null || current.refreshToken.isEmpty) {
        completer.complete(null);
        return null;
      }

      final res = await refreshDio.post<Map<String, dynamic>>(
        ApiPaths.authRefresh,
        data: {'refreshToken': current.refreshToken},
      );
      final data = res.data;
      if (data == null ||
          data['accessToken'] == null ||
          data['refreshToken'] == null) {
        await vault.clear();
        completer.complete(null);
        return null;
      }

      final next = StoredSessionTokens(
        accessToken: data['accessToken'] as String,
        refreshToken: data['refreshToken'] as String,
        role: (data['role'] as String?) ?? current.role,
      );
      await vault.write(next);
      completer.complete(next);
      return next;
    } catch (_) {
      await vault.clear();
      completer.complete(null);
      return null;
    } finally {
      _refreshInFlight = null;
    }
  }
}
