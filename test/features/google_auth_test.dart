import 'dart:typed_data';

import 'package:bookyourplace/core/constants/app_constants.dart';
import 'package:bookyourplace/core/network/auth_interceptor.dart';
import 'package:bookyourplace/core/storage/token_vault.dart';
import 'package:bookyourplace/features/auth/data/auth_repository.dart';
import 'package:bookyourplace/features/auth/data/google_auth_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeVault implements TokenVault {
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

class _FakePassCache extends OfflinePassCache {
  bool cleared = false;

  @override
  Future<void> clear() async {
    cleared = true;
  }
}

class _FakeGoogleAuthService implements GoogleAuthService {
  _FakeGoogleAuthService({this.tokenToReturn});
  final String? tokenToReturn;
  bool signedOut = false;

  @override
  Future<String?> requestIdToken({required String serverClientId}) async =>
      tokenToReturn;

  @override
  Future<void> signOut() async {
    signedOut = true;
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
    'googleSignIn stores tokens and parses nullable phoneE164 / needsPhone',
    () async {
      final vault = _FakeVault();
      final passCache = _FakePassCache();
      final googleAuth = _FakeGoogleAuthService(
        tokenToReturn: 'fake-google-id-token',
      );
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example'));
      RequestOptions? captured;

      dio.httpClientAdapter = _StubAdapter((options) async {
        captured = options;
        return ResponseBody.fromString(
          '''
        {
          "accessToken": "byt-access-jwt",
          "refreshToken": "byt-refresh-tok",
          "needsUsername": false,
          "needsPhone": true,
          "user": {
            "id": "u-1",
            "role": "CUSTOMER",
            "phoneE164": null,
            "email": "player@gmail.com",
            "avatarUrl": "https://lh3.googleusercontent.com/pic.png",
            "username": "Rahul"
          }
        }
        ''',
          200,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        );
      });

      final repo = AuthRepository(dio, vault, passCache, googleAuth);
      final user = await repo.signInWithGoogle(
        serverClientId: 'web-client-id.apps.googleusercontent.com',
      );

      expect(captured?.path, ApiPaths.googleAuth);
      expect(captured?.headers['X-Auth-Mode'], 'bearer');
      expect(vault.current?.accessToken, 'byt-access-jwt');
      expect(vault.current?.refreshToken, 'byt-refresh-tok');
      expect(vault.current?.role, 'CUSTOMER');
      expect(user?.email, 'player@gmail.com');
      expect(user?.phoneE164, isNull);
      expect(user?.needsPhone, isTrue);
    },
  );

  test(
    'canceling Google account picker returns null without storing tokens',
    () async {
      final vault = _FakeVault();
      final passCache = _FakePassCache();
      final googleAuth = _FakeGoogleAuthService(tokenToReturn: null);
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example'));

      final repo = AuthRepository(dio, vault, passCache, googleAuth);
      final user = await repo.signInWithGoogle(
        serverClientId: 'web-client-id.apps.googleusercontent.com',
      );

      expect(user, isNull);
      expect(vault.current, isNull);
    },
  );

  test(
    'AuthInterceptor does not attach Bearer header on /api/auth/google',
    () async {
      final vault = _FakeVault()
        ..current = const StoredSessionTokens(
          accessToken: 'stale-token',
          refreshToken: 'stale-refresh',
          role: 'CUSTOMER',
        );
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example'));
      String? sentAuth;

      dio.httpClientAdapter = _StubAdapter((options) async {
        sentAuth = options.headers['Authorization'] as String?;
        return ResponseBody.fromString(
          '{"ok":true}',
          200,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        );
      });
      dio.interceptors.add(
        AuthInterceptor(
          dio: dio,
          refreshDio: Dio(BaseOptions(baseUrl: 'https://api.example')),
          vault: vault,
          onSessionExpired: () async {},
        ),
      );

      await dio.post<dynamic>(ApiPaths.googleAuth, data: {'idToken': 'abc'});
      expect(sentAuth, isNull);
    },
  );

  test(
    'logout calls GoogleAuthService.signOut and wipes vault & pass cache',
    () async {
      final vault = _FakeVault()
        ..current = const StoredSessionTokens(
          accessToken: 'tok',
          refreshToken: 'ref',
          role: 'CUSTOMER',
        );
      final passCache = _FakePassCache();
      final googleAuth = _FakeGoogleAuthService();
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example'));
      dio.httpClientAdapter = _StubAdapter(
        (_) async => ResponseBody.fromString(
          '{"ok":true}',
          200,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        ),
      );

      final repo = AuthRepository(dio, vault, passCache, googleAuth);
      await repo.logout();

      expect(googleAuth.signedOut, isTrue);
      expect(vault.cleared, isTrue);
      expect(passCache.cleared, isTrue);
    },
  );
}
