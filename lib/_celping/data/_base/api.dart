import 'dart:io';

import 'package:dio/dio.dart';

import 'package:dio/dio.dart';
// import 'package:lms_app/_data/_review/common.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class ApiClient {
  final Dio _dio;

  ApiClient()
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'http://13.209.213.220:8080', // Swagger 명세의 서버 URL
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {'Content-Type': 'application/json'},
          ),
        );

  /// GET 요청
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, String>? headers,
  }) async {
    try {
      return await _dio.get(
        path,
        // queryParameters: queryParameters,
        options: Options(
          headers: headers == null
              ? token == null || token.isEmpty
                  ? {
                      'X-API-VERSION': '1',
                      'Content-Type': 'application/json',
                    }
                  : {
                      'X-API-VERSION': '1',
                      'Content-Type': 'application/json',
                      'Authorization': 'Bearer $token',
                    }
              : {
                  ...headers,
                  if (token != null && token.isNotEmpty)
                    'Authorization': 'Bearer $token',
                },
          // token == null || token.isEmpty
          //     ? {
          //         'X-API-VERSION': '1',
          //         'Content-Type': 'application/json',
          //       }
          //     : {
          //         'X-API-VERSION': '1',
          //         'Content-Type': 'application/json',
          //         'Authorization': 'Bearer $token',
          //       },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  /// POST 요청
  Future<Response> post(String path,
      {dynamic data,
      Map<String, dynamic>? queryParameters,
      String? token,
      Map<String, String>? headers}) async {
    // Base URL 및 요청 경로 로그
    Logger().d('Full URL: ${_dio.options.baseUrl}$path');

    try {
      // 기본 헤더 정의
      final defaultHeaders = token == null || token.isEmpty
          ? {
              'X-API-VERSION': '1',
              'Content-Type': 'application/json',
            }
          : {
              'X-API-VERSION': '1',
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            };
      // {
      //   'X-API-VERSION': '1',
      //   'Content-Type': 'application/json',
      // };

      // 전달받은 헤더와 병합
      final combinedHeaders = {
        ...defaultHeaders,
        if (headers != null) ...headers
      };

      // POST 요청
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: combinedHeaders),
      );
    } catch (e) {
      Logger().e('POST 요청 실패: $e'); // 에러 로그
      rethrow; // 에러 다시 던짐
    }
  }

  /// PUT 요청
  Future<Response> put(String path,
      {dynamic data,
      Map<String, dynamic>? queryParameters,
      String? token,
      Map<String, String>? headers}) async {
    Logger().d('Full URL: ${_dio.options.baseUrl}$path');
    Logger().d('Data: $data');
    try {
      return await _dio.put(
        path,
        data: data,
        // queryParameters: queryParameters,
        options: headers == null
            ? token == null || token.isEmpty
                ? Options(
                    headers: {
                      'X-API-VERSION': '1',
                      'Content-Type': 'application/json',
                    },
                  )
                : Options(
                    headers: {
                      'X-API-VERSION': '1',
                      'Content-Type': 'application/json',
                      'Authorization': 'Bearer $token',
                    },
                  )
            : Options(
                headers: headers,
              ),
        //  token == null || token.isEmpty
        //     ? Options(
        //         headers: {
        //           'X-API-VERSION': '1',
        //           'Content-Type': 'application/json',
        //         },
        //       )
        //     : Options(
        //         headers: {
        //           'X-API-VERSION': '1',
        //           'Content-Type': 'application/json',
        //           'Authorization': 'Bearer $token',
        //         },
        //       ),
      );
    } catch (e) {
      Logger().e('Error: $e');
      rethrow;
    }
  }

  /// DELETE 요청
  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    String? token,
    // headers 추가
    Map<String, String>? headers,
  }) async {
    try {
      return await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(
          headers: token == null || token.isEmpty
              ? {
                  'X-API-VERSION': '1',
                  'Content-Type': 'application/json',
                }
              : {
                  'X-API-VERSION': '1',
                  'Content-Type': 'application/json',
                  'Authorization': 'Bearer $token',
                },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  /// PATCH 요청 (필요 시 추가)
  Future<Response> patch(String path,
      {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.patch(path,
          data: data, queryParameters: queryParameters);
    } catch (e) {
      rethrow;
    }
  }

  /// 동적 URL 파라미터 지원
  String buildPath(String path, Map<String, dynamic> pathParameters) {
    pathParameters.forEach((key, value) {
      path = path.replaceAll('{$key}', value.toString());
    });
    return path;
  }

  /// 파일 업로드 메서드
  Future<Response> upload(
    String path, {
    required Map<String, String> fields,
    required Map<String, String> headers,
    Map<String, File>? files,
  }) async {
    try {
      final formData = FormData();

      // 필드 추가
      fields.forEach((key, value) {
        formData.fields.add(MapEntry(key, value));
      });

      // 파일 추가
      if (files != null) {
        for (final entry in files.entries) {
          formData.files.add(
            MapEntry(
              entry.key,
              await MultipartFile.fromFile(entry.value.path),
            ),
          );
        }
      }

      // 업로드 요청
      return await _dio.post(
        path,
        data: formData,
        options: Options(headers: headers),
      );
    } catch (e) {
      print("upload 에러: $e");
      rethrow;
    }
  }
}

// class ApiClient {
//   final Dio _dio;

//   ApiClient()
//       : _dio = Dio(
//           BaseOptions(
//             baseUrl: 'http://13.209.213.220:8080', // Swagger 명세의 서버 URL
//             connectTimeout: const Duration(seconds: 10),
//             receiveTimeout: const Duration(seconds: 10),
//             headers: {'Content-Type': 'application/json'},
//           ),
//         );

//   /// 공통 헤더 구성
//   Future<Map<String, String>> _buildHeaders(
//       {Map<String, String>? extraHeaders}) async {
//     final token = await ApiHelper.getAccessToken();
//     final headers = {
//       'X-API-VERSION': '1',
//       'Content-Type': 'application/json',
//       if (token != null) 'Authorization': 'Bearer $token',
//       ...?extraHeaders,
//     };
//     return headers;
//   }

//   /// GET 요청
//   /// GET 요청
//   Future<Response> get(
//     String path, {
//     Map<String, dynamic>? queryParameters,
//     String? token,
//     Map<String, String>? headers,
//   }) async {
//     try {
//       final combinedHeaders = await _buildHeaders(extraHeaders: headers);
//       return await _dio.get(
//         path,
//         // queryParameters: queryParameters,
//         options: Options(
//           headers: combinedHeaders,
//           // headers == null
//           //     ? token == null || token.isEmpty
//           //         ? {
//           //             'X-API-VERSION': '1',
//           //             'Content-Type': 'application/json',
//           //           }
//           //         : {
//           //             'X-API-VERSION': '1',
//           //             'Content-Type': 'application/json',
//           //             'Authorization': 'Bearer $token',
//           //           }
//           //     : {
//           //         ...headers,
//           //         if (token != null && token.isNotEmpty)
//           //           'Authorization': 'Bearer $token',
//           //       },
//           // token == null || token.isEmpty
//           //     ? {
//           //         'X-API-VERSION': '1',
//           //         'Content-Type': 'application/json',
//           //       }
//           //     : {
//           //         'X-API-VERSION': '1',
//           //         'Content-Type': 'application/json',
//           //         'Authorization': 'Bearer $token',
//           //       },
//         ),
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
//   // Future<Response> get(
//   //   String path, {
//   //   Map<String, dynamic>? queryParameters,
//   //   Map<String, String>? headers,
//   //   String? token,
//   // }) async {
//   //   try {
//   //     final combinedHeaders = await _buildHeaders(extraHeaders: headers);
//   //     return await _dio.get(
//   //       path,
//   //       queryParameters: queryParameters,
//   //       options: Options(headers: combinedHeaders),
//   //     );
//   //   } catch (e) {
//   //     Logger().e('GET 요청 실패: $e');
//   //     rethrow;
//   //   }
//   // }

//   /// POST 요청
//   Future<Response> post(String path,
//       {dynamic data,
//       Map<String, dynamic>? queryParameters,
//       Map<String, String>? headers}) async {
//     try {
//       final combinedHeaders = await _buildHeaders(extraHeaders: headers);
//       Logger().d('POST 요청 URL: ${_dio.options.baseUrl}$path');
//       return await _dio.post(
//         path,
//         data: data,
//         queryParameters: queryParameters,
//         options: Options(headers: combinedHeaders),
//       );
//     } catch (e) {
//       Logger().e('POST 요청 실패: $e');
//       rethrow;
//     }
//   }

//   /// PUT 요청
//   Future<Response> put(String path,
//       {dynamic data,
//       Map<String, dynamic>? queryParameters,
//       Map<String, String>? headers}) async {
//     try {
//       final combinedHeaders = await _buildHeaders(extraHeaders: headers);
//       return await _dio.put(
//         path,
//         data: data,
//         queryParameters: queryParameters,
//         options: Options(headers: combinedHeaders),
//       );
//     } catch (e) {
//       Logger().e('PUT 요청 실패: $e');
//       rethrow;
//     }
//   }

//   /// DELETE 요청
//   Future<Response> delete(
//     String path, {
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     Map<String, String>? headers,
//   }) async {
//     try {
//       final combinedHeaders = await _buildHeaders(extraHeaders: headers);
//       return await _dio.delete(
//         path,
//         data: data,
//         queryParameters: queryParameters,
//         options: Options(headers: combinedHeaders),
//       );
//     } catch (e) {
//       Logger().e('DELETE 요청 실패: $e');
//       rethrow;
//     }
//   }

//   /// 파일 업로드
//   Future<Response> upload(
//     String path, {
//     required Map<String, String> fields,
//     Map<String, File>? files,
//     Map<String, String>? headers,
//   }) async {
//     try {
//       final combinedHeaders = await _buildHeaders(extraHeaders: headers);
//       final formData = FormData();

//       // 필드 추가
//       fields.forEach((key, value) {
//         formData.fields.add(MapEntry(key, value));
//       });

//       // 파일 추가
//       if (files != null) {
//         for (final entry in files.entries) {
//           formData.files.add(
//             MapEntry(
//               entry.key,
//               await MultipartFile.fromFile(entry.value.path),
//             ),
//           );
//         }
//       }

//       return await _dio.post(
//         path,
//         data: formData,
//         options: Options(headers: combinedHeaders),
//       );
//     } catch (e) {
//       Logger().e('파일 업로드 실패: $e');
//       rethrow;
//     }
//   }

//   /// 동적 URL 파라미터 지원
//   String buildPath(String path, Map<String, dynamic> pathParameters) {
//     pathParameters.forEach((key, value) {
//       path = path.replaceAll('{$key}', value.toString());
//     });
//     return path;
//   }
// }

// class ApiClient {
//   final Dio _dio;

//   ApiClient()
//       : _dio = Dio(
//           BaseOptions(
//             baseUrl: 'https://api.example.com',
//             connectTimeout: const Duration(seconds: 10),
//             receiveTimeout: const Duration(seconds: 10),
//             headers: {'Content-Type': 'application/json'},
//           ),
//         );

//   Future<Response> get(String path,
//       {Map<String, dynamic>? queryParameters}) async {
//     return await _dio.get(path, queryParameters: queryParameters);
//   }

//   Future<Response> post(String path, {dynamic data}) async {
//     return await _dio.post(path, data: data);
//   }

//   Future<Response> put(String path, {dynamic data}) async {
//     return await _dio.put(path, data: data);
//   }

//   Future<Response> delete(String path, {dynamic data}) async {
//     return await _dio.delete(path, data: data);
//   }
// }
