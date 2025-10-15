import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:logger/logger.dart';

class StorageService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final Logger _logger = Logger();

  /// **📂 파일 업로드 (PDF, 이미지 등)**
  Future<String?> uploadFile(File file, String path) async {
    try {
      _logger.i("📂 파일 업로드 시작: $path");

      // Supabase Storage에 파일 업로드
      await _supabase.storage.from('resumes').upload(path, file);

      // 업로드 성공 시 Public URL 반환
      final String publicUrl =
          _supabase.storage.from('resumes').getPublicUrl(path);
      _logger.i("✅ 파일 업로드 성공: $publicUrl");
      return publicUrl;
    } catch (e) {
      _logger.e("❌ 파일 업로드 중 오류 발생: $e");
      return null;
    }
  }

  /// **🗑 파일 삭제**
  Future<bool> deleteFile(String path) async {
    try {
      _logger.i("🗑 파일 삭제 시도: $path");

      await _supabase.storage.from('resumes').remove([path]);

      _logger.i("✅ 파일 삭제 성공");
      return true;
    } catch (e) {
      _logger.e("❌ 파일 삭제 중 오류 발생: $e");
      return false;
    }
  }

  /// **📂 파일 가져오기 (Public URL)**
  String getFileUrl(String path) {
    return _supabase.storage.from('resumes').getPublicUrl(path);
  }
}
