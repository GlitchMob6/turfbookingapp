import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/dio_client.dart';
import '../domain/platform_config.dart';

class ConfigRepository {
  ConfigRepository(this._dio);
  final Dio _dio;

  Future<PlatformConfig> fetchConfig() async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(ApiPaths.config);
      final data = res.data;
      if (data == null) return const PlatformConfig();
      return PlatformConfig.fromJson(data);
    } catch (_) {
      return const PlatformConfig();
    }
  }
}

final configRepositoryProvider = Provider<ConfigRepository>(
  (ref) => ConfigRepository(ref.watch(apiClientProvider)),
);

final platformConfigProvider = FutureProvider<PlatformConfig>((ref) {
  return ref.watch(configRepositoryProvider).fetchConfig();
});
