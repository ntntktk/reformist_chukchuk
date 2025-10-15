import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:dio/dio.dart';

class QuickSelpingApi {
  final ApiClient _apiClient;

  QuickSelpingApi(this._apiClient);

  Future<Response> getProposals() {
    return _apiClient.get('/api/business-proposals');
  }

  Future<Response> createProposal(Map<String, dynamic> data) {
    return _apiClient.post('/api/business-proposals', data: data);
  }

  Future<Response> deleteProposal(int idx) {
    final path =
        _apiClient.buildPath('/api/business-proposals/{idx}', {'idx': idx});
    return _apiClient.delete(path);
  }

  Future<Response> acceptProposal(int idx, Map<String, dynamic> data) {
    final path =
        _apiClient.buildPath('/api/business-proposals/{idx}', {'idx': idx});
    return _apiClient.put(path, data: data);
  }
}
