import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StoredSessionTokens {
  const StoredSessionTokens({
    required this.accessToken,
    required this.refreshToken,
    required this.role,
  });

  final String accessToken;
  final String refreshToken;
  final String role; // 'CUSTOMER' | 'STAFF'
}

/// Abstract vault so unit tests can substitute an in-memory fake cleanly.
abstract class TokenVault {
  Future<StoredSessionTokens?> read();
  Future<void> write(StoredSessionTokens tokens);
  Future<void> clear();
}

class SecureTokenVault implements TokenVault {
  SecureTokenVault([FlutterSecureStorage? storage])
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
          );

  final FlutterSecureStorage _storage;

  static const _kAccess = 'byt_access_token';
  static const _kRefresh = 'byt_refresh_token';
  static const _kRole = 'byt_session_role';

  @override
  Future<StoredSessionTokens?> read() async {
    final access = await _storage.read(key: _kAccess);
    final refresh = await _storage.read(key: _kRefresh);
    final role = await _storage.read(key: _kRole);
    if (access == null || refresh == null || role == null) return null;
    return StoredSessionTokens(
      accessToken: access,
      refreshToken: refresh,
      role: role,
    );
  }

  @override
  Future<void> write(StoredSessionTokens tokens) async {
    await Future.wait([
      _storage.write(key: _kAccess, value: tokens.accessToken),
      _storage.write(key: _kRefresh, value: tokens.refreshToken),
      _storage.write(key: _kRole, value: tokens.role),
    ]);
  }

  @override
  Future<void> clear() async {
    await Future.wait([
      _storage.delete(key: _kAccess),
      _storage.delete(key: _kRefresh),
      _storage.delete(key: _kRole),
    ]);
  }
}

/// Encrypted-at-rest local cache for upcoming approved QR passes so players
/// can display their pass at the venue gate even with zero connectivity.
class OfflinePassCache {
  OfflinePassCache([FlutterSecureStorage? storage])
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
          );

  final FlutterSecureStorage _storage;
  static const _kPasses = 'byt_offline_passes_v1';

  Future<void> savePasses(List<Map<String, dynamic>> passes) async {
    final payload = jsonEncode({
      'syncedAt': DateTime.now().toUtc().toIso8601String(),
      'items': passes,
    });
    await _storage.write(key: _kPasses, value: payload);
  }

  Future<({DateTime? syncedAt, List<Map<String, dynamic>> items})>
  readPasses() async {
    final raw = await _storage.read(key: _kPasses);
    if (raw == null || raw.isEmpty) {
      return (syncedAt: null, items: const <Map<String, dynamic>>[]);
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final synced = DateTime.tryParse(decoded['syncedAt'] as String? ?? '');
      final list = (decoded['items'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .toList();
      return (syncedAt: synced, items: list);
    } catch (_) {
      return (syncedAt: null, items: const <Map<String, dynamic>>[]);
    }
  }

  Future<void> clear() => _storage.delete(key: _kPasses);
}

final tokenVaultProvider = Provider<TokenVault>((ref) => SecureTokenVault());
final offlinePassCacheProvider = Provider<OfflinePassCache>(
  (ref) => OfflinePassCache(),
);
