import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:{{project_name.snakeCase()}}/core/services/log_service.dart';

class AppLogObserver extends ProviderObserver {
  final LogService _logger;

  AppLogObserver(this._logger);

  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    if (newValue is AsyncError) {
      _logger.e(
        'Provider [${provider.name ?? provider.runtimeType}] failed',
        (newValue).error,
        newValue.stackTrace,
      );
    }
  }
}
