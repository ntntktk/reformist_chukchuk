import 'dart:io'; // ✅ 플랫폼 감지를 위해 추가
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:lms_app/_chukchuk/supabase/api/auth_interceptor.dart';

class ApiClient {
  final Dio dio;
  final SupabaseClient supabase = Supabase.instance.client;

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
    const String productionUrl = "https://tivyqgztrevrdprqgwpq.supabase.co";
    const String localUrl = "http://localhost:8080";
    const String androidEmulatorUrl = "http://10.0.2.2:8080";

    if (Platform.isAndroid) return androidEmulatorUrl;
    if (Platform.isIOS) return localUrl;
    return productionUrl;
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

// class ApiClient {
//   final Dio dio;
//   String? authToken; // ✅ JWT 토큰 저장
//   final SupabaseClient supabase = Supabase.instance.client;

//   ApiClient({Dio? dio})
//       : dio = dio ??
//             Dio(BaseOptions(
//               baseUrl: _getBaseUrl(), // ✅ 플랫폼에 맞는 API URL 자동 선택
//               connectTimeout: const Duration(seconds: 10),
//               receiveTimeout: const Duration(seconds: 10),
//               headers: {'Content-Type': 'application/json'},
//             ));

//   /// **📌 플랫폼에 맞는 API URL 자동 선택**
//   static String _getBaseUrl() {
//     const String productionUrl =
//         "https://tivyqgztrevrdprqgwpq.supabase.co"; // 🔹 실제 배포 URL
//     const String localUrl = "http://localhost:8080";
//     const String androidEmulatorUrl = "http://10.0.2.2:8080";

//     if (Platform.isAndroid) return androidEmulatorUrl; // ✅ Android 에뮬레이터
//     if (Platform.isIOS) return localUrl; // ✅ iOS Simulator
//     return productionUrl; // ✅ 기본값 (배포 환경)
//   }

//   /// **📌 인증 토큰 설정**
//   void setAuthToken(String token) {
//     authToken = token;
//   }

//   // ─────────────────────────────────────────────────────────
//   // ✅ API 요청 메서드 (POST, GET, PATCH)
//   // ─────────────────────────────────────────────────────────

//   /// **📌 POST 요청**
//   Future<Response> post(String path, {dynamic data}) async {
//     Logger().i('🚀 POST 요청: $path, $data');
//     try {
//       final response = await dio.post(path, data: data);
//       Logger().i('✅ POST 요청 성공: ${response.data}');
//       return response;
//     } on DioException catch (e) {
//       _handleDioError(e, path);
//       throw Exception('API 요청 실패: $e');
//     }
//   }

//   /// **📌 GET 요청 (Access Token 자동 체크)**
//   Future<Response> get(String path,
//       {Map<String, dynamic>? headers,
//       Map<String, dynamic>? queryParams}) async {
//     Logger().i('🚀 GET 요청: $path, params: $queryParams');

//     final prefs = await SharedPreferences.getInstance();
//     String? accessToken = prefs.getString('access_token');
//     String? refreshToken = prefs.getString('refresh_token');

//     if ((accessToken == null || refreshToken == null) &&
//         (!path.contains('/signin') && !path.contains('/social-signin'))) {
//       Logger().e("❌ 토큰 없음: 로그아웃 필요");
//       await _forceLogout();
//       throw Exception("인증 정보 없음: 다시 로그인해주세요.");
//     }

//     headers ??= {};
//     headers['Authorization'] = 'Bearer $accessToken';

//     try {
//       final response = await dio.get(
//         path,
//         queryParameters: queryParams,
//         options: Options(headers: headers),
//       );
//       Logger().i('✅ GET 요청 성공: ${response.data}');
//       return response;
//     } on DioException catch (e) {
//       if (e.response?.statusCode == 401) {
//         Logger().w("⚠️ Access Token 만료, Refresh Token으로 갱신 시도...");
//         bool refreshed = await _refreshToken();
//         if (refreshed)
//           return get(path, headers: headers, queryParams: queryParams);
//         Logger().e("❌ 토큰 갱신 실패, 강제 로그아웃 처리");
//         await _forceLogout();
//       }
//       _handleDioError(e, path);
//       throw Exception('API 요청 실패: $e');
//     }
//   }

//   /// **📌 PATCH 요청 (유저 프로필 업데이트)**
//   Future<Response> patch(String path, {Map<String, dynamic>? data}) async {
//     Logger().i('🚀 PATCH 요청: $path, $data');
//     try {
//       final response = await dio.patch(
//         path,
//         data: data,
//         options: Options(headers: {'Authorization': 'Bearer $authToken'}),
//       );
//       Logger().i('✅ PATCH 성공: ${response.data}');
//       return response;
//     } catch (e) {
//       Logger().e('❌ PATCH 실패: $e');
//       throw Exception('API 요청 실패: $e');
//     }
//   }

//   // ─────────────────────────────────────────────────────────
//   // ✅ 인증 관련 기능 (Access Token 자동 갱신, 강제 로그아웃)
//   // ─────────────────────────────────────────────────────────

//   /// **📌 Refresh Token을 사용하여 Access Token 갱신**
//   Future<bool> _refreshToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     String? refreshToken = prefs.getString('refresh_token');

//     if (refreshToken == null) {
//       Logger().e("❌ Refresh Token 없음, 로그인 필요");
//       await _forceLogout();
//       return false;
//     }

//     try {
//       Logger().w("⚠️ Refresh Token 갱신 시도...");
//       final session = await supabase.auth.setSession(refreshToken);

//       if (session.session == null) {
//         Logger().e("❌ Refresh Token 갱신 실패: 세션 없음");
//         await _forceLogout();
//         return false;
//       }

//       // ✅ 갱신된 Access Token과 Refresh Token 저장
//       await prefs.setString('access_token', session.session!.accessToken);
//       await prefs.setString(
//           'refresh_token', session.session!.refreshToken ?? refreshToken);
//       Logger().i("✅ Access Token 갱신 성공");
//       return true;
//     } catch (e) {
//       Logger().e("❌ Refresh Token 갱신 실패: $e");
//       await _forceLogout();
//       return false;
//     }
//   }

//   /// **📌 강제 로그아웃 처리 (토큰 삭제 후 로그인 화면 이동)**
//   Future<void> _forceLogout() async {
//     Logger().w("⚠️ 강제 로그아웃 처리...");
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('access_token');
//     await prefs.remove('refresh_token');
//     await supabase.auth.signOut();
//   }

//   // ─────────────────────────────────────────────────────────
//   // ✅ 에러 핸들링
//   // ─────────────────────────────────────────────────────────

//   /// **📌 Dio 에러 처리**
//   void _handleDioError(DioException e, String path) {
//     Logger().e("❌ 요청 실패: $path, 상태 코드: ${e.response?.statusCode}");
//     Logger().e("❌ 응답 데이터: ${e.response?.data}");
//   }
// }
