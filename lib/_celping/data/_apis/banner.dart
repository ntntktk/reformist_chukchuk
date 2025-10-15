import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:dio/dio.dart';

class BannerApi {
  final ApiClient _apiClient;

  BannerApi(this._apiClient);

  Future<Response> getBanners() {
    return _apiClient.get('/api/banners');
  }

  Future<Response> getBanner(int idx) {
    final path = _apiClient.buildPath('/api/banners/{idx}', {'idx': idx});
    return _apiClient.get(path);
  }

  Future<Response> createBanner(Map<String, dynamic> data) {
    return _apiClient.post('/api/banners', data: data);
  }

  Future<Response> updateBanner(int idx, Map<String, dynamic> data) {
    final path = _apiClient.buildPath('/api/banners/{idx}', {'idx': idx});
    return _apiClient.put(path, data: data);
  }

  Future<Response> deleteBanner(int idx) {
    final path =
        _apiClient.buildPath('/api/banners/{idx}/components', {'idx': idx});
    return _apiClient.delete(path);
  }
}
