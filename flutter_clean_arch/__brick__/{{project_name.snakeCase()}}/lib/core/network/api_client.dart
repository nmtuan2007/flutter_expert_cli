import 'package:dio/dio.dart';
import 'package:{{project_name.snakeCase()}}/config/app_config.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api_client.g.dart';

@riverpod
Dio apiClient(ApiClientRef ref) {
  final options = BaseOptions(
    baseUrl: AppConfig.instance.apiBaseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'Content-Type': 'application/json'},
  );

  final dio = Dio(options);

  if (AppConfig.instance.flavor == AppFlavor.dev) {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }

  return dio;
}
