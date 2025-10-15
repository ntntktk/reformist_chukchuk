import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';

class AuthInterceptor extends Interceptor {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final accessToken = await secureStorage.read(key: 'ACCESS_TOKEN');
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioError err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final refreshToken = await secureStorage.read(key: 'REFRESH_TOKEN');
      if (refreshToken == null) {
        return handler.next(err);
      }

      try {
        final refreshDio = Dio();
        final refreshResponse = await refreshDio.get(
          'https://https://tivyqgztrevrdprqgwpq.supabase.co/token/refresh',
          options: Options(headers: {'Refresh': 'Bearer $refreshToken'}),
        );

        final newAccessToken = refreshResponse.headers['Authorization']?.first;
        final newRefreshToken = refreshResponse.headers['Refresh']?.first;

        if (newAccessToken != null) {
          await secureStorage.write(key: 'ACCESS_TOKEN', value: newAccessToken);
        }
        if (newRefreshToken != null) {
          await secureStorage.write(
              key: 'REFRESH_TOKEN', value: newRefreshToken);
        }

        Logger().i("✅ Access Token 갱신 성공: $newAccessToken");

        final clonedRequest = await Dio().request(
          err.requestOptions.path,
          options: Options(
            method: err.requestOptions.method,
            headers: {
              ...err.requestOptions.headers,
              'Authorization': 'Bearer $newAccessToken',
            },
          ),
          data: err.requestOptions.data,
          queryParameters: err.requestOptions.queryParameters,
        );

        return handler.resolve(clonedRequest);
      } catch (e) {
        return handler.next(err);
      }
    }

    return handler.next(err);
  }
}
