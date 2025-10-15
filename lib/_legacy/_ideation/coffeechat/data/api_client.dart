// import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';

// class ApiClient {
//   final Dio _dio = Dio(BaseOptions(
//     baseUrl: "https://api.example.com", // 실제 API 주소 입력
//     connectTimeout: Duration(seconds: 5),
//     receiveTimeout: Duration(seconds: 5),
//   ));

//   ApiClient() {
//     _dio.interceptors.add(InterceptorsWrapper(
//       onRequest: (options, handler) {
//         if (kDebugMode) {
//           print("📤 요청: ${options.method} ${options.path}");
//         }
//         return handler.next(options);
//       },
//       onResponse: (response, handler) {
//         if (kDebugMode) {
//           print("✅ 응답: ${response.statusCode} ${response.data}");
//         }
//         return handler.next(response);
//       },
//       onError: (DioException e, handler) {
//         if (kDebugMode) {
//           print("❌ 오류: ${e.message}");
//         }
//         return handler.next(e);
//       },
//     ));
//   }

//   Future<Response> get(String endpoint) async {
//     return await _dio.get(endpoint);
//   }
// }
