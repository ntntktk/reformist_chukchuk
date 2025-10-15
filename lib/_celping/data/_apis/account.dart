// import 'package:lms_app/_data/_base/api.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_providers/user_providers.dart';

// class AccountApi {
//   final ApiClient _client;

//   AccountApi(this._client);

//   Future<Response> deleteAccount(int idx) {
//     return _client.delete('/api/accounts/$idx');
//   }

//   Future<Response> getAccounts(Map<String, dynamic> queryDto) {
//     return _client.get('/api/accounts', queryParameters: queryDto);
//   }

//   Future<Response> registerAccountByIdx(int idx, Map<String, dynamic> data) {
//     return _client.post('/api/accounts/$idx', data: data);
//   }

//   Future<Response> registerAccount(Map<String, dynamic> data) {
//     return _client.post('/api/accounts', data: data);
//   }
// }

// final accountApiProvider = Provider((ref) {
//   final apiClient = ref.watch(apiClientProvider);
//   return AccountApi(apiClient);
// });


// // class AccountApi {
// //   final ApiClient _apiClient;

// //   AccountApi(this._apiClient);

// //   Future<Response> getAccounts() {
// //     return _apiClient.get('/api/accounts');
// //   }

// //   Future<Response> postAccount(Map<String, dynamic> data) {
// //     return _apiClient.post('/api/accounts', data: data);
// //   }

// //   Future<Response> deleteAccount(int idx) {
// //     final path = _apiClient.buildPath('/api/accounts/{idx}', {'idx': idx});
// //     return _apiClient.delete(path);
// //   }

// //   Future<Response> updateAccount(int idx, Map<String, dynamic> data) {
// //     final path = _apiClient.buildPath('/api/accounts/{idx}', {'idx': idx});
// //     return _apiClient.post(path, data: data);
// //   }
// // }

