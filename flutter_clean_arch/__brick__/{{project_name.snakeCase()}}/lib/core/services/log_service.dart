import 'package:{{project_name.snakeCase()}}/config/app_config.dart';
import 'package:logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'log_service.g.dart';

class LogService {
  final Logger _logger;
  final bool _enableLogs;

  LogService()
    : _enableLogs = AppConfig.instance.enableLogs,
      _logger = Logger(
        printer: PrettyPrinter(
          methodCount: 0,
          errorMethodCount: 5,
          lineLength: 80,
          colors: true,
          printEmojis: true,
        ),
      );

  void d(String message) {
    if (_enableLogs) _logger.d(message);
  }

  void i(String message) {
    if (_enableLogs) _logger.i(message);
  }

  void w(String message, [dynamic error, StackTrace? stackTrace]) {
    if (_enableLogs) _logger.w(message, error: error, stackTrace: stackTrace);
  }

  void e(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }
}

@Riverpod(keepAlive: true)
LogService logService(LogServiceRef ref) {
  return LogService();
}
