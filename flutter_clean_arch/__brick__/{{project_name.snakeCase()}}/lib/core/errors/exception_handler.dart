import 'package:dio/dio.dart';
import 'package:{{project_name.snakeCase()}}/core/errors/failures.dart';

class ExceptionHandler {
  static Failure handle(Object error, [StackTrace? stackTrace]) {
    if (error is Failure) return error;

    if (error is DioException) {
      return switch (error.type) {
        DioExceptionType.connectionTimeout => const ServerFailure(
          'Connection timed out',
        ),
        DioExceptionType.badResponse => ServerFailure(
          'Server error: ${error.response?.statusCode}',
          statusCode: error.response?.statusCode,
        ),
        _ => ServerFailure('Network error: ${error.message}'),
      };
    }

    return UnexpectedFailure(
      error.toString(),
      stackTrace ?? StackTrace.current,
    );
  }
}
