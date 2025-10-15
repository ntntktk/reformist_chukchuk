// import 'package:dio/dio.dart';
// import 'package:lms_app/utils/next_screen.dart';
// import 'package:logger/logger.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class ApiClient {
//   final Dio dio;
//   String? authToken; // ✅ JWT 토큰 저장

//   ApiClient({Dio? dio})
//       : dio = dio ??
//             Dio(BaseOptions(
//               baseUrl:
//                   //  'http://localhost:3000', // ✅ NestJS API URL
//                   // 'http://localhost:3000/auth', // ✅ NestJS API URL
//                   'https://agora-transcription-server.vercel.app', // ✅ Vercel 배포 서버
//               connectTimeout: const Duration(seconds: 10),
//               receiveTimeout: const Duration(seconds: 10),
//               headers: {'Content-Type': 'application/json'},
//             ));

//   final SupabaseClient supabase = Supabase.instance.client;

//   /// ✅ **토큰 설정**
//   void setAuthToken(String token) {
//     authToken = token;
//   }

//   /// **📌 POST 요청 메서드**
//   Future<Response> post(String path, {Map<String, dynamic>? data}) async {
//     Logger().i('🚀 POST 요청: $path, $data');
//     try {
//       final ref = await dio.post(path, data: data);
//       Logger().i('✅ POST 요청 성공: ${ref.data}');
//       return ref; // ✅ POST 요청 성공 시 Response 객체
//     } catch (e) {
//       Logger().e('❌ POST 요청 실패: $e');
//       throw Exception('API 요청 실패: $e');
//     }
//   }

//   /// **📌 GET 요청 추가**
//   /// **📌 GET 요청 (토큰 체크 및 자동 갱신 포함)**
//   /// **📌 GET 요청 (토큰 체크 및 자동 갱신 포함)**
//   Future<Response> get(String path, {Map<String, dynamic>? headers}) async {
//     Logger().i('🚀 GET 요청: $path');

//     final prefs = await SharedPreferences.getInstance();
//     String? accessToken = prefs.getString('access_token');
//     String? refreshToken = prefs.getString('refresh_token');
//     if ((accessToken == null || refreshToken == null) &&
//         !path.contains('/signin')) {
//       // if (accessToken == null || refreshToken == null) {
//       Logger().e("❌ 토큰 없음: 로그아웃 필요");
//       await _forceLogout(); // ✅ 강제 로그아웃 처리
//       throw Exception("인증 정보 없음: 다시 로그인해주세요.");
//     }

//     headers ??= {};
//     headers['Authorization'] = 'Bearer $accessToken';

//     try {
//       final response = await dio.get(path, options: Options(headers: headers));
//       Logger().i('✅ GET 요청 성공: ${response.data}');
//       return response;
//     } catch (e) {
//       if (e is DioException && e.response?.statusCode == 401) {
//         Logger().w("⚠️ Access Token 만료, Refresh Token으로 갱신 시도...");

//         bool refreshed = await _refreshToken();

//         if (refreshed) {
//           accessToken = prefs.getString('access_token');
//           headers['Authorization'] = 'Bearer $accessToken';

//           final retryResponse =
//               await dio.get(path, options: Options(headers: headers));
//           Logger().i('✅ GET 요청 재시도 성공: ${retryResponse.data}');
//           return retryResponse;
//         }

//         Logger().e("❌ 토큰 갱신 실패, 강제 로그아웃 처리");
//         await _forceLogout(); // ✅ 강제 로그아웃 처리
//         throw Exception("토큰 갱신 실패, 로그아웃 후 다시 로그인하세요.");
//       }

//       Logger().e('❌ GET 요청 실패: $e');
//       throw Exception('API 요청 실패: $e');
//     }
//   }

//   // Future<Response> get(String path, {Map<String, dynamic>? headers}) async {
//   //   Logger().i('🚀 GET 요청: $path');

//   //   final prefs = await SharedPreferences.getInstance();
//   //   String? accessToken = prefs.getString('access_token');
//   //   String? refreshToken = prefs.getString('refresh_token');

//   //   if (accessToken == null || refreshToken == null) {
//   //     Logger().e("❌ 토큰 없음: 로그아웃 필요");
//   //     throw Exception("인증 정보 없음: 다시 로그인해주세요.");
//   //   }

//   //   // ✅ Authorization 헤더 설정
//   //   headers ??= {};
//   //   headers['Authorization'] = 'Bearer $accessToken';

//   //   try {
//   //     final response = await dio.get(path, options: Options(headers: headers));
//   //     Logger().i('✅ GET 요청 성공: ${response.data}');
//   //     return response;
//   //   } catch (e) {
//   //     if (e is DioException && e.response?.statusCode == 401) {
//   //       // 🔥 토큰 만료 → Refresh Token 사용하여 Access Token 갱신 시도
//   //       Logger().w("⚠️ Access Token 만료, Refresh Token으로 갱신 시도...");
//   //       bool refreshed = await _refreshToken(
//   //           // refreshToken,
//   //           );

//   //       if (refreshed) {
//   //         // ✅ 갱신된 Access Token으로 요청 다시 보내기
//   //         accessToken = prefs.getString('access_token');
//   //         headers['Authorization'] = 'Bearer $accessToken';

//   //         final retryResponse =
//   //             await dio.get(path, options: Options(headers: headers));
//   //         Logger().i('✅ GET 요청 재시도 성공: ${retryResponse.data}');
//   //         return retryResponse;
//   //       }

//   //       throw Exception("토큰 갱신 실패, 로그아웃 필요");
//   //     }

//   //     Logger().e('❌ GET 요청 실패: $e');
//   //     throw Exception('API 요청 실패: $e');
//   //   }
//   // }

//   /// **📌 Refresh Token을 사용하여 Access Token 갱신**
//   Future<bool> _refreshToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     String? refreshToken = prefs.getString('refresh_token');

//     if (refreshToken == null) {
//       Logger().e("❌ Refresh Token 없음, 로그인 필요");
//       await _forceLogout(); // ✅ 강제 로그아웃 처리
//       return false;
//     }

//     try {
//       Logger().w("⚠️ Refresh Token 갱신 시도...");

//       // ✅ Supabase의 setSession을 사용해 새 세션 요청
//       final session = await supabase.auth.setSession(refreshToken);

//       if (session.session == null) {
//         Logger().e("❌ Refresh Token 갱신 실패: 세션 없음");
//         await _forceLogout(); // ✅ 강제 로그아웃 처리
//         return false;
//       }

//       // ✅ 갱신된 Access Token과 Refresh Token 저장
//       final newAccessToken = session.session!.accessToken;
//       final newRefreshToken = session.session!.refreshToken;

//       await prefs.setString('access_token', newAccessToken);
//       await prefs.setString('refresh_token', newRefreshToken ?? refreshToken);

//       Logger().i("✅ Access Token 갱신 성공");
//       return true;
//     } catch (e) {
//       Logger().e("❌ Refresh Token 갱신 실패: $e");

//       // 🔥 Refresh Token 오류 발생 → 강제 로그아웃
//       await _forceLogout(); // ✅ 강제 로그아웃 처리
//       return false;
//     }
//   }

//   /// **📌 강제 로그아웃 처리 (토큰 삭제 후 로그인 화면 이동)**
//   Future<void> _forceLogout() async {
//     Logger().w("⚠️ 강제 로그아웃 처리...");

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('access_token');
//     await prefs.remove('refresh_token');

//     // ✅ Supabase 로그아웃 처리
//     await supabase.auth.signOut();

//     // ✅ 로그인 화면으로 이동 (Flutter에서 사용)
//     // navigatorKey.currentState
//     //     ?.pushNamedAndRemoveUntil('/login', (route) => false);
//   }

//   // Future<bool> _refreshToken() async {
//   //   final prefs = await SharedPreferences.getInstance();
//   //   String? refreshToken = prefs.getString('refresh_token');

//   //   if (refreshToken == null) {
//   //     Logger().e("❌ Refresh Token 없음, 로그인 필요");
//   //     return false;
//   //   }

//   //   try {
//   //     Logger().w("⚠️ Refresh Token 갱신 시도...");

//   //     // 1️⃣ Refresh Token을 사용하여 새 세션 설정
//   //     final session = await supabase.auth.setSession(refreshToken);

//   //     if (session.session == null) {
//   //       Logger().e("❌ Refresh Token 갱신 실패: 세션 없음");
//   //       return false;
//   //     }

//   //     // 2️⃣ 새 Access Token과 Refresh Token 저장
//   //     final newAccessToken = session.session!.accessToken;
//   //     final newRefreshToken = session.session!.refreshToken;

//   //     await prefs.setString('access_token', newAccessToken);
//   //     await prefs.setString('refresh_token', newRefreshToken ?? refreshToken);

//   //     Logger().i("✅ Access Token 갱신 성공");
//   //     return true;
//   //   } catch (e) {
//   //     Logger().e("❌ Refresh Token 갱신 실패: $e");
//   //     return false;
//   //   }
//   // }

//   // Future<bool> _refreshToken() async {
//   //   final prefs = await SharedPreferences.getInstance();
//   //   String? refreshToken = prefs.getString('refresh_token');
//   //   Logger().i("🔑 Refresh Token: $refreshToken");

//   //   if (refreshToken == null) {
//   //     Logger().e("❌ Refresh Token 없음, 로그인 필요");
//   //     return false;
//   //   }

//   //   try {
//   //     Logger().w("⚠️ Refresh Token 갱신 시도...");
//   //     final session = await supabase.auth.refreshSession();

//   //     if (session.session == null) {
//   //       Logger().e("❌ Refresh Token 갱신 실패: 세션 없음");
//   //       return false;
//   //     }

//   //     final newAccessToken = session.session!.accessToken;
//   //     final newRefreshToken = session.session!.refreshToken;

//   //     await prefs.setString('access_token', newAccessToken);
//   //     await prefs.setString('refresh_token', newRefreshToken ?? refreshToken);

//   //     Logger().i("✅ Access Token 갱신 성공");
//   //     return true;
//   //   } catch (e) {
//   //     Logger().e("❌ Refresh Token 갱신 실패 client: $e");
//   //     return false;
//   //   }
//   // }

//   // Future<bool> _refreshToken() async {
//   //   try {
//   //     Logger().w("⚠️ Refresh Token 갱신 시도...");

//   //     final session = await supabase.auth.refreshSession();
//   //     final newAccessToken = session.session?.accessToken;
//   //     final newRefreshToken = session.session?.refreshToken;

//   //     if (newAccessToken != null && newRefreshToken != null) {
//   //       // ✅ 새로운 토큰 저장
//   //       final prefs = await SharedPreferences.getInstance();
//   //       await prefs.setString('access_token', newAccessToken);
//   //       await prefs.setString('refresh_token', newRefreshToken);

//   //       Logger().i("✅ Access Token 갱신 성공");
//   //       return true;
//   //     }

//   //     Logger().e("❌ Refresh Token 갱신 실패: 토큰 없음");
//   //     return false;
//   //   } catch (e) {
//   //     Logger().e("❌ Refresh Token 갱신 실패: $e");
//   //     return false;
//   //   }
//   // }
//   // Future<bool> _refreshToken(String refreshToken) async {
//   //   try {
//   //     final response = await dio.post('/auth/refresh', data: {
//   //       'refresh_token': refreshToken,
//   //     });

//   //     if (response.statusCode == 200) {
//   //       final newAccessToken = response.data['access_token'];
//   //       final newRefreshToken = response.data['refresh_token'];

//   //       // ✅ 갱신된 토큰 저장
//   //       final prefs = await SharedPreferences.getInstance();
//   //       await prefs.setString('access_token', newAccessToken);
//   //       await prefs.setString('refresh_token', newRefreshToken);

//   //       Logger().i("✅ Access Token 갱신 성공");
//   //       return true;
//   //     }

//   //     return false;
//   //   } catch (e) {
//   //     Logger().e("❌ Refresh Token 갱신 실패: $e");
//   //     return false;
//   //   }
//   // }
//   // Future<Response> get(String path, {Map<String, dynamic>? headers}) async {
//   //   Logger().i('🚀 GET 요청: $path');
//   //   try {
//   //     final response = await dio.get(path, options: Options(headers: headers));
//   //     Logger().i('✅ GET 요청 성공: ${response.data}');
//   //     return response;
//   //   } catch (e) {
//   //     Logger().e('❌ GET 요청 실패: $e');
//   //     throw Exception('API 요청 실패: $e');
//   //   }
//   // }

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
// }

// // class ApiClient {
// //   final Dio dio;

// //   ApiClient({Dio? dio})
// //       : dio = dio ??
// //             Dio(BaseOptions(
// //               baseUrl: 'http://localhost:3000/auth', // ✅ NestJS API URL
// //               connectTimeout: const Duration(seconds: 10),
// //               receiveTimeout: const Duration(seconds: 10),
// //               headers: {'Content-Type': 'application/json'},
// //             ));

// //   /// **📌 POST 요청 메서드**
// //   Future<Response> post(String path, {Map<String, dynamic>? data}) async {
// //     Logger().i('🚀 POST 요청: $path, $data');
// //     try {
// //       final ref = await dio.post(path, data: data);
// //       Logger().i('✅ POST 요청 성공: ${ref.data}');
// //       return ref; // ✅ POST 요청 성공 시 Response 객체
// //     } catch (e) {
// //       Logger().e('❌ POST 요청 실패: $e');
// //       throw Exception('API 요청 실패: $e');
// //     }
// //   }

// //   /// **📌 GET 요청 추가 (해결 방법)**
// //   Future<Response> get(String path, {Map<String, dynamic>? headers}) async {
// //     Logger().i('🚀 GET 요청: $path');
// //     try {
// //       final response = await dio.get(path, options: Options(headers: headers));
// //       Logger().i('✅ GET 요청 성공: ${response.data}');
// //       return response;
// //     } catch (e) {
// //       Logger().e('❌ GET 요청 실패: $e');
// //       throw Exception('API 요청 실패: $e');
// //     }
// //   }
// // }
