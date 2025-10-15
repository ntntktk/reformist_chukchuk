import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:dio/dio.dart';

class RealNameApi {
  final ApiClient _apiClient;

  RealNameApi(this._apiClient);

  Future<Response> getRealNames() {
    return _apiClient.get('/api/real-names');
  }

  Future<Response> postRealName(Map<String, dynamic> data) {
    return _apiClient.post('/api/real-names', data: data);
  }

  Future<Response> updateRealName(int idx, Map<String, dynamic> data) {
    final path = _apiClient.buildPath('/api/real-names/{idx}', {'idx': idx});
    return _apiClient.post(path, data: data);
  }
}
