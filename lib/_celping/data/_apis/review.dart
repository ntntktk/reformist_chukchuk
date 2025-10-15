import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:dio/dio.dart';

class ReviewApi {
  final ApiClient _apiClient;

  ReviewApi(this._apiClient);

  Future<Response> getReviews() {
    return _apiClient.get('/api/reviews');
  }

  Future<Response> createReview(Map<String, dynamic> data) {
    return _apiClient.post('/api/reviews', data: data);
  }

  Future<Response> updateReview(int idx, Map<String, dynamic> data) {
    final path = _apiClient.buildPath('/api/reviews/{idx}', {'idx': idx});
    return _apiClient.put(path, data: data);
  }

  Future<Response> deleteReview(int idx) {
    final path = _apiClient.buildPath('/api/reviews/{idx}', {'idx': idx});
    return _apiClient.delete(path);
  }
}
