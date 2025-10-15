import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// 서버 URL 설정
const String serverUrl = "https://your-server-url.com";

// 액세스 토큰 가져오기
Future<String?> getAccessToken() async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('accessToken');
  } catch (e) {
    print("토큰을 가져오는 중 오류 발생: $e");
    return null;
  }
}

// Celper 갤러리 조회
Future<http.Response?> getCelperGalleryByCelperIdx(
    int page, int celperIdx) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx/gallery').replace(
      queryParameters: {
        'page': page.toString(),
        'size': '10',
        'sort': 'registerDate,DESC',
      },
    );

    final response = await http.get(
      uri,
      headers: {
        'X-API-VERSION': '1',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
    );

    return response;
  } catch (e) {
    print("getCelperGalleryByCelperIdx 에러: $e");
    return null;
  }
}

// Celper 갤러리 등록
Future<http.Response?> postCelperGallery(
    int celperIdx, Map<String, dynamic> celperGalleryDto) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/celpers/$celperIdx/gallery');

    final request = http.MultipartRequest('POST', uri)
      ..headers.addAll({
        'X-API-VERSION': '1',
        'Authorization': 'Bearer $accessToken',
      });

    celperGalleryDto.forEach((key, value) {
      if (value is List<int>) {
        // 파일 데이터 추가
        request.files.add(http.MultipartFile.fromBytes(key, value));
      } else {
        // 일반 데이터 추가
        request.fields[key] = value.toString();
      }
    });

    final response = await http.Response.fromStream(await request.send());
    return response;
  } catch (e) {
    print("postCelperGallery 에러: $e");
    return null;
  }
}

// Celper 갤러리 삭제
Future<http.Response?> deleteCelperGalleryByIdx(int galleryIdx) async {
  try {
    String? accessToken = await getAccessToken();
    if (accessToken == null) throw Exception("토큰이 없습니다.");

    final uri = Uri.parse('$serverUrl/api/celpers/gallery/$galleryIdx');

    final response = await http.delete(
      uri,
      headers: {
        'X-API-VERSION': '1',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
    );

    return response;
  } catch (e) {
    print("deleteCelperGalleryByIdx 에러: $e");
    return null;
  }
}
