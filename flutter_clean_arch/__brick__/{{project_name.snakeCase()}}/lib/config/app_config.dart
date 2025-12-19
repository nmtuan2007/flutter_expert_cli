enum AppFlavor { dev, staging, prod }

class AppConfig {
  final AppFlavor flavor;
  final String apiBaseUrl;
  final String appName;
  final bool enableLogs;

  static late AppConfig _instance;

  static AppConfig get instance => _instance;

  AppConfig._({
    required this.flavor,
    required this.apiBaseUrl,
    required this.appName,
    required this.enableLogs,
  });

  static void init({
    required AppFlavor flavor,
    required String apiBaseUrl,
    required String appName,
    bool enableLogs = false,
  }) {
    _instance = AppConfig._(
      flavor: flavor,
      apiBaseUrl: apiBaseUrl,
      appName: appName,
      enableLogs: enableLogs,
    );
  }
}
