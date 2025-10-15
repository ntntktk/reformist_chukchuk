import 'dart:convert';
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
      if (refreshToken == null) return handler.next(err);

      try {
        final refreshDio = Dio();
        final refreshResponse = await refreshDio.post(
          'http://43.200.68.45:8080/oauth/token',
          options: Options(
            headers: {
              'Authorization':
                  'Basic ${base64Encode(utf8.encode('my-client:my-secret'))}',
              'Content-Type': 'application/x-www-form-urlencoded',
            },
          ),
          data: {
            'grant_type': 'refresh_token',
            'refresh_token': refreshToken,
          },
        );

        final newAccessToken = refreshResponse.data['access_token'];
        final newRefreshToken = refreshResponse.data['refresh_token'];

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
        Logger().e('❌ 토큰 갱신 실패: $e');
        return handler.next(err);
      }
    }

    return handler.next(err);
  }
}
