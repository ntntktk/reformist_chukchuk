import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:dio/dio.dart';

class MessageApi {
  final ApiClient _apiClient;

  MessageApi(this._apiClient);

  Future<Response> sendMessage(Map<String, dynamic> data) {
    return _apiClient.post('/api/message', data: data);
  }
}
