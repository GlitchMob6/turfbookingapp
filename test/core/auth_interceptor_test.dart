import 'dart:async';
import 'dart:typed_data';

import 'package:bookyourplace/core/network/auth_interceptor.dart';
import 'package:bookyourplace/core/storage/token_vault.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeVault implements TokenVault {
  _FakeVault(this.current);
  StoredSessionTokens? current;
  bool cleared = false;

  @override
  Future<void> clear() async {
    current = null;
    cleared = true;
  }

  @override
  Future<StoredSessionTokens?> read() async => current;

  @override
  Future<void> write(StoredSessionTokens tokens) async {
    current = tokens;
  }
}

class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.handler);
  final Future<ResponseBody> Function(RequestOptions options) handler;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => handler(options);
}

void main() {
  test(
    '4 concurrent 401 responses trigger EXACTLY ONE single-flight refresh',
    () async {
      final vault = _FakeVault(
        const StoredSessionTokens(
          accessToken: 'expired-jwt',
          refreshToken: 'old-refresh',
          role: 'CUSTOMER',
        ),
      );
      var refreshCalls = 0;
      var expiredSignaled = false;

      final dio = Dio(BaseOptions(baseUrl: 'https://api.example'));
      final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.example'));

      refreshDio.httpClientAdapter = _StubAdapter((options) async {
        refreshCalls++;
        await Future<void>.delayed(const Duration(milliseconds: 25));
        return ResponseBody.fromString(
          '{"accessToken":"fresh-jwt","refreshToken":"new-refresh","role":"CUSTOMER"}',
          200,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        );
      });

      dio.httpClientAdapter = _StubAdapter((options) async {
        if (options.headers['Authorization'] == 'Bearer fresh-jwt') {
          return ResponseBody.fromString(
            '{"ok":true}',
            200,
            headers: {
              Headers.contentTypeHeader: ['application/json'],
            },
          );
        }
        return ResponseBody.fromString(
          '{"error":"expired","code":"TOKEN_EXPIRED"}',
          401,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        );
      });

      dio.interceptors.add(
        AuthInterceptor(
          dio: dio,
          refreshDio: refreshDio,
          vault: vault,
          onSessionExpired: () async {
            expiredSignaled = true;
          },
        ),
      );

      final responses = await Future.wait([
        dio.get<Map<String, dynamic>>('/api/marketplace/bookings'),
        dio.get<Map<String, dynamic>>('/api/marketplace/bookings'),
        dio.get<Map<String, dynamic>>('/api/marketplace/bookings'),
        dio.get<Map<String, dynamic>>('/api/marketplace/bookings'),
      ]);

      expect(refreshCalls, 1);
      expect(expiredSignaled, isFalse);
      expect(vault.current?.accessToken, 'fresh-jwt');
      expect(vault.current?.refreshToken, 'new-refresh');
      expect(responses.every((r) => r.statusCode == 200), isTrue);
    },
  );

  test('failed refresh (REFRESH_REUSED / revoked) clears vault and triggers expiry callback', () async {
    final vault = _FakeVault(
      const StoredSessionTokens(
        accessToken: 'expired-jwt',
        refreshToken: 'reused-refresh',
        role: 'CUSTOMER',
      ),
    );
    var expiredSignaled = false;

    final dio = Dio(BaseOptions(baseUrl: 'https://api.example'));
    final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.example'));

    refreshDio.httpClientAdapter = _StubAdapter(
      (_) async => ResponseBody.fromString(
        '{"error":"reuse","code":"REFRESH_REUSED"}',
        401,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      ),
    );
    dio.httpClientAdapter = _StubAdapter(
      (_) async => ResponseBody.fromString(
        '{"error":"expired","code":"TOKEN_EXPIRED"}',
        401,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      ),
    );

    dio.interceptors.add(
      AuthInterceptor(
        dio: dio,
        refreshDio: refreshDio,
        vault: vault,
        onSessionExpired: () async {
          expiredSignaled = true;
        },
      ),
    );

    await expectLater(
      dio.get<dynamic>('/api/marketplace/bookings'),
      throwsA(isA<DioException>()),
    );
    expect(vault.cleared, isTrue);
    expect(expiredSignaled, isTrue);
  });
}
