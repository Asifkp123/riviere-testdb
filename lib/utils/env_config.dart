/// Centralized compile-time environment configuration via `--dart-define`
/// or `--dart-define-from-file`.
///
/// All defaults point to **Production** (`riviere-a1ff4`) so standard
/// `flutter run` / `flutter build` commands without flags remain unchanged.
class EnvConfig {
  EnvConfig._();

  /// Set `--dart-define=USE_TEST_DB=true` to connect to `riviere-test-59dd9`.
  static const bool useTestDb =
      bool.fromEnvironment('USE_TEST_DB', defaultValue: false);

  /// Set `--dart-define=BACKEND_URL=http://localhost:8080` for local backend.
  static const String backendUrl = String.fromEnvironment(
    'BACKEND_URL',
    defaultValue:
        'https://riviere-clound-functions-286707382981.us-central1.run.app',
  );

  /// Base URL for the WhatsApp OTP Cloud Run service (no trailing slash).
  static const String otpBackendUrl = String.fromEnvironment(
    'OTP_BACKEND_URL',
    defaultValue:
        'https://otp-backend-riviere-286707382981.us-central1.run.app',
  );

  /// Optional Realtime Database URL override for the test project.
  static const String testDatabaseUrl = String.fromEnvironment(
    'TEST_DATABASE_URL',
    defaultValue: 'https://riviere-test-59dd9-default-rtdb.firebaseio.com',
  );

  static const String prodDatabaseUrl =
      'https://riviere-a1ff4-default-rtdb.firebaseio.com';

  /// Active Firebase project ID (used for FCM HTTP v1 endpoint, etc.).
  static String get firebaseProjectId =>
      useTestDb ? 'riviere-test-59dd9' : 'riviere-a1ff4';

  /// Active Realtime Database URL.
  static String get databaseUrl =>
      useTestDb ? testDatabaseUrl : prodDatabaseUrl;
}
