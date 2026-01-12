/// Application configuration constants
class AppConfig {
  // App Info
  static const String appName = 'Sharify';
  static const String appVersion = '1.0.0';

  // Network Configuration
  static const int serverPort = 8080;
  static const int discoveryPort = 8081;
  static const String serverHost = '0.0.0.0';

  // Transfer Configuration
  static const int chunkSize = 1024 * 1024; // 1MB chunks
  static const int maxFileSize = 1024 * 1024 * 1024 * 10; // 10GB
  static const Duration transferTimeout = Duration(minutes: 30);
  static const Duration sessionTimeout = Duration(minutes: 10);

  // Discovery Configuration
  static const Duration discoveryInterval = Duration(seconds: 5);
  static const Duration qrCodeDisplayDuration = Duration(minutes: 5);

  // Storage
  static const String downloadFolder = 'Sharify';
  static const String historyDbName = 'transfer_history.db';

  // Security
  static const int tokenLength = 32;
  static const String sessionHeader = 'X-Sharify-Session';

  // UI
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const double borderRadius = 12.0;
}
