import 'dart:io'; // ✅ 플랫폼 감지를 위해 추가
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:lms_app/_chukchuk/supabase/api/auth_interceptor.dart';

class ApiClient {
  final Dio dio;

  ApiClient()
      : dio = Dio(BaseOptions(
          baseUrl: _getBaseUrl(),
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {'Content-Type': 'application/json'},
        )) {
    dio.interceptors.clear();
    dio.interceptors.add(AuthInterceptor());
  }

  static String _getBaseUrl() {
    // 🟡 Swagger 기반 백엔드 API 서버 주소
    return "http://43.200.68.45:8080";
  }

  Future<Response> post(String path, {dynamic data}) async {
    Logger().i('🚀 POST 요청: $path, $data');
    return await dio.post(path, data: data);
  }

  Future<Response> get(String path, {Map<String, dynamic>? queryParams}) async {
    Logger().i('🚀 GET 요청: $path');
    return await dio.get(path, queryParameters: queryParams);
  }

  Future<Response> patch(String path, {dynamic data}) async {
    Logger().i('🚀 PATCH 요청: $path, $data');
    return await dio.patch(path, data: data);
  }

  Future<Response> delete(String path,
      {Map<String, dynamic>? queryParams}) async {
    Logger().i('🚀 DELETE 요청: $path');
    return await dio.delete(path, queryParameters: queryParams);
  }
}
