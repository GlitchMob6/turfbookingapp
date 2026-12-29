enum AppEnv { dev, staging, prod }

class EnvConfig {
  const EnvConfig({
    required this.env,
    required this.apiBaseUrl,
    required this.cashfreeEnv,
    this.googleServerClientId = '',
  });

  final AppEnv env;
  final String apiBaseUrl;
  final String cashfreeEnv;
  final String googleServerClientId;

  bool get isDev => env == AppEnv.dev;
  bool get isProd => env == AppEnv.prod;

  factory EnvConfig.fromDartDefine() {
    const rawEnv = String.fromEnvironment('APP_ENV', defaultValue: 'dev');
    const rawBaseUrl = String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'http://10.0.2.2:3000',
    );
    const rawCashfreeEnv = String.fromEnvironment(
      'CASHFREE_ENV',
      defaultValue: 'SANDBOX',
    );
    const rawGoogleServerClientId = String.fromEnvironment(
      'GOOGLE_SERVER_CLIENT_ID',
      defaultValue: '',
    );

    final parsedEnv = switch (rawEnv.toLowerCase()) {
      'prod' || 'production' => AppEnv.prod,
      'staging' => AppEnv.staging,
      _ => AppEnv.dev,
    };

    // Enforce HTTPS-only outside dev
    if (parsedEnv != AppEnv.dev && !rawBaseUrl.startsWith('https://')) {
      throw StateError(
        'API_BASE_URL must use HTTPS in ${parsedEnv.name} builds.',
      );
    }

    return EnvConfig(
      env: parsedEnv,
      apiBaseUrl: rawBaseUrl.endsWith('/')
          ? rawBaseUrl.substring(0, rawBaseUrl.length - 1)
          : rawBaseUrl,
      cashfreeEnv: parsedEnv == AppEnv.prod ? 'PRODUCTION' : rawCashfreeEnv,
      googleServerClientId: rawGoogleServerClientId.trim(),
    );
  }
}
