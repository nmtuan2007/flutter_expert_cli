import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:{{project_name.snakeCase()}}/app.dart';
import 'package:{{project_name.snakeCase()}}/config/app_config.dart';
import 'package:{{project_name.snakeCase()}}/core/services/log_service.dart';
import 'package:{{project_name.snakeCase()}}/core/utils/app_log_observer.dart';
import 'package:{{project_name.snakeCase()}}/core/utils/shared_prefs_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap({
  required AppFlavor flavor,
  required String appName,
  required String apiBaseUrl,
  required bool enableLogs,
}) async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      // 1. Initialize Config
      AppConfig.init(
        flavor: flavor,
        appName: appName,
        apiBaseUrl: apiBaseUrl,
        enableLogs: enableLogs,
      );

      // 2. Init Dependencies
      final prefs = await SharedPreferences.getInstance();
      final logService = LogService();

      // 3. Error Handling
      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        logService.e('Flutter Error', details.exception, details.stack);
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        logService.e('Async Error', error, stack);
        return true;
      };

      runApp(
        ProviderScope(
          observers: [
            AppLogObserver(logService),
          ],
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
          ],
          child: const {{project_name.pascalCase()}}App(),
        ),
      );
    },
    (error, stack) {
      debugPrint('FATAL ZONE ERROR: $error');
    },
  );
}
