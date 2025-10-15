import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:logger/logger.dart';

final sttServiceProvider = Provider<SttService>((ref) {
  return SttService(apiClient: ApiClient());
});

class SttService {
  final ApiClient apiClient;
  SttService({required this.apiClient});

  /// ✅ **녹음된 오디오 파일을 Whisper STT로 변환**
  Future<String> transcribeWithWhisper(
      String filePath, String chatSessionId) async {
    try {
      final file =
          await MultipartFile.fromFile(filePath, filename: "audio.wav");
      final formData =
          FormData.fromMap({'file': file, 'chatSessionId': chatSessionId});

      final response = await apiClient.post('/stt/whisper', data: formData);
      Logger().i("✅ Whisper 변환 완료: ${response.data['transcript']}");
      return response.data['transcript'];
    } catch (e) {
      Logger().e("❌ Whisper STT 요청 실패: $e");
      throw Exception("STT 변환 실패");
    }
  }

  /// ✅ **녹음된 오디오 파일을 Daglo STT로 변환**
  Future<String> transcribeWithDaglo(
      String filePath, String chatSessionId) async {
    try {
      final file =
          await MultipartFile.fromFile(filePath, filename: "audio.wav");
      final formData =
          FormData.fromMap({'file': file, 'chatSessionId': chatSessionId});

      final response = await apiClient.post('/stt/daglo', data: formData);
      Logger().i("✅ Daglo 변환 완료: ${response.data['transcript']}");
      return response.data['transcript'];
    } catch (e) {
      Logger().e("❌ Daglo STT 요청 실패: $e");
      throw Exception("STT 변환 실패");
    }
  }
}
