import 'package:komandor_start/shared/config/flavor.dart';

class EnvConfig {
  const EnvConfig({
    required this.flavor,
    required this.apiBaseUrl,
    required this.keycloakAuthUrl,
    required this.keycloakClientId,
    required this.keycloakScope,
    required this.keycloakRedirectUrl,
    required this.storeUrl,
    required this.enableFirebase,
    required this.enableAnalytics,
    required this.enableCrashlytics,
    required this.enableAmplitude,
    required this.amplitudeApiKey,
    required this.appDisplayName,
  });

  factory EnvConfig.fromEnvironment() {
    return EnvConfig(
      flavor: Flavor.fromString(
        const String.fromEnvironment('FLAVOR', defaultValue: 'dev'),
      ),
      apiBaseUrl: const String.fromEnvironment(
        'API_BASE_URL',
        defaultValue: 'https://dev.start.sm-komandor.ru',
      ),
      keycloakAuthUrl: const String.fromEnvironment(
        'KEYCLOAK_AUTH_URL',
        defaultValue: 'https://auth.solutionfactory.ru/realms/KomandorStart',
      ),
      keycloakClientId: const String.fromEnvironment(
        'KEYCLOAK_CLIENT_ID',
        defaultValue: 'UserClient',
      ),
      keycloakScope: const String.fromEnvironment(
        'KEYCLOAK_SCOPE',
        defaultValue: 'openid',
      ),
      keycloakRedirectUrl: const String.fromEnvironment(
        'KEYCLOAK_REDIRECT_URL',
        defaultValue: 'com.example.komandor.start://login-callback',
      ),
      storeUrl: const String.fromEnvironment(
        'STORE_URL',
        defaultValue: 'https://apps.apple.com',
      ),
      enableFirebase: _boolFromEnv('ENABLE_FIREBASE', defaultValue: true),
      enableAnalytics: _boolFromEnv('ENABLE_ANALYTICS', defaultValue: true),
      enableCrashlytics: _boolFromEnv('ENABLE_CRASHLYTICS'),
      enableAmplitude: _boolFromEnv('ENABLE_AMPLITUDE'),
      amplitudeApiKey: const String.fromEnvironment('AMPLITUDE_API_KEY'),
      appDisplayName: const String.fromEnvironment(
        'APP_DISPLAY_NAME',
        defaultValue: 'Командор.Старт',
      ),
    );
  }

  final Flavor flavor;
  final String apiBaseUrl;
  final String keycloakAuthUrl;
  final String keycloakClientId;
  final String keycloakScope;
  final String keycloakRedirectUrl;
  final String storeUrl;
  final bool enableFirebase;
  final bool enableAnalytics;
  final bool enableCrashlytics;
  final bool enableAmplitude;
  final String amplitudeApiKey;
  final String appDisplayName;

  /// Tomcell Keycloak: `{ssoUrl}/protocol/openid-connect/token`.
  String get keycloakTokenUrl =>
      '$keycloakAuthUrl/protocol/openid-connect/token';

  String get keycloakAuthEndpoint =>
      '$keycloakAuthUrl/protocol/openid-connect/auth';

  String get keycloakLogoutEndpoint =>
      '$keycloakAuthUrl/protocol/openid-connect/logout';

  String get keycloakDiscoveryUrl =>
      '$keycloakAuthUrl/.well-known/openid-configuration';

  static bool _boolFromEnv(String key, {bool defaultValue = false}) {
    const map = <String, String>{
      'ENABLE_FIREBASE': String.fromEnvironment(
        'ENABLE_FIREBASE',
        defaultValue: 'true',
      ),
      'ENABLE_ANALYTICS': String.fromEnvironment(
        'ENABLE_ANALYTICS',
        defaultValue: 'true',
      ),
      'ENABLE_CRASHLYTICS': String.fromEnvironment(
        'ENABLE_CRASHLYTICS',
        defaultValue: 'false',
      ),
      'ENABLE_AMPLITUDE': String.fromEnvironment(
        'ENABLE_AMPLITUDE',
        defaultValue: 'false',
      ),
    };
    final raw = (map[key] ?? '$defaultValue').toLowerCase();
    return raw == 'true' || raw == '1' || raw == 'yes';
  }
}
