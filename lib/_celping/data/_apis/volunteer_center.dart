import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:dio/dio.dart';

class VolunteerCenterApi {
  final ApiClient _apiClient;

  VolunteerCenterApi(this._apiClient);

  Future<Response> getVolunteerCenters() {
    return _apiClient.get('/api/volunteer-centers');
  }

  Future<Response> createVolunteerCenter(Map<String, dynamic> data) {
    return _apiClient.post('/api/volunteer-centers', data: data);
  }

  Future<Response> deleteVolunteerCenter(int idx) {
    final path =
        _apiClient.buildPath('/api/volunteer-centers/{idx}', {'idx': idx});
    return _apiClient.delete(path);
  }
}
