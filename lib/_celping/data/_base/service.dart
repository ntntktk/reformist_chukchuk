// import 'package:dio/dio.dart';
import 'package:lms_app/_celping/data/_base/repository.dart';

abstract class BaseService<TRepository extends BaseRepository> {
  final TRepository repository;

  BaseService(this.repository);

  // 예: 공통으로 사용할 데이터 처리 메서드
  Future<dynamic> fetchData(String path,
      {Map<String, dynamic>? queryParameters}) async {
    return await repository.get(path, queryParameters: queryParameters);
  }
}

// class ApiService {
//   final Dio _dio;

//   ApiService()
//       : _dio = Dio(BaseOptions(
//           baseUrl: 'https://api.example.com', // API의 기본 URL
//           connectTimeout: const Duration(seconds: 10),
//           receiveTimeout: const Duration(seconds: 10),
//           headers: {'Content-Type': 'application/json'},
//         ));

//   Future<Response> get(String path,
//       {Map<String, dynamic>? queryParameters}) async {
//     try {
//       return await _dio.get(path, queryParameters: queryParameters);
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<Response> post(String path, {dynamic data}) async {
//     try {
//       return await _dio.post(path, data: data);
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<Response> put(String path, {dynamic data}) async {
//     try {
//       return await _dio.put(path, data: data);
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<Response> delete(String path, {dynamic data}) async {
//     try {
//       return await _dio.delete(path, data: data);
//     } catch (e) {
//       rethrow;
//     }
//   }
// }
