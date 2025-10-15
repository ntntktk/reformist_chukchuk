import 'package:lms_app/_celping/data/_base/api.dart';
// import 'package:lms_app/_api/base/service.dart';

// import 'api_service.dart';

abstract class BaseRepository {
  final ApiClient apiClient;

  BaseRepository(this.apiClient);

  Future<dynamic> get(String path,
      {Map<String, dynamic>? queryParameters}) async {
    return await apiClient.get(path, queryParameters: queryParameters);
  }

  Future<dynamic> post(String path, {dynamic data}) async {
    return await apiClient.post(path, data: data);
  }

  Future<dynamic> put(String path, {dynamic data}) async {
    return await apiClient.put(path, data: data);
  }

  Future<dynamic> delete(String path, {dynamic data}) async {
    return await apiClient.delete(path, data: data);
  }
}

// class BaseRepository {
//   final ApiService apiService;

//   BaseRepository(this.apiService);

//   Future<dynamic> fetchData(String endpoint,
//       {Map<String, dynamic>? params}) async {
//     final response = await apiService.get(endpoint, queryParameters: params);
//     return response.data;
//   }

//   Future<dynamic> createData(String endpoint, dynamic data) async {
//     final response = await apiService.post(endpoint, data: data);
//     return response.data;
//   }

//   Future<dynamic> updateData(String endpoint, dynamic data) async {
//     final response = await apiService.put(endpoint, data: data);
//     return response.data;
//   }

//   Future<dynamic> deleteData(String endpoint, dynamic data) async {
//     final response = await apiService.delete(endpoint, data: data);
//     return response.data;
//   }
// }
