import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:dio/dio.dart';

class AlarmApi {
  final ApiClient _apiClient;

  AlarmApi(this._apiClient);

  Future<Response> getAlarms() {
    return _apiClient.get('/api/alarms');
  }
}
