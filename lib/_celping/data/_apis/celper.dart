import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:dio/dio.dart';

class CelperApi {
  final ApiClient _apiClient;

  CelperApi(this._apiClient);

  Future<Response> getCelpers() {
    return _apiClient.get('/api/celpers');
  }

  Future<Response> getCelper(int idx) {
    final path = _apiClient.buildPath('/api/celpers/{idx}', {'idx': idx});
    return _apiClient.get(path);
  }

  Future<Response> createCelper(Map<String, dynamic> data) {
    return _apiClient.post('/api/celpers', data: data);
  }

  Future<Response> updateCelper(int idx, Map<String, dynamic> data) {
    final path = _apiClient.buildPath('/api/celpers/{idx}', {'idx': idx});
    return _apiClient.put(path, data: data);
  }

  Future<Response> deleteCelper(int idx) {
    final path = _apiClient.buildPath('/api/celpers/{idx}', {'idx': idx});
    return _apiClient.delete(path);
  }
}
