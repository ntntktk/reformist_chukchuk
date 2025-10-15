import 'dart:convert';

Map<String, dynamic> conversion(String token) {
  // JWT 토큰의 payload 부분 가져오기
  final base64Url = token.split('.')[1];

  // Base64Url을 Base64로 변환
  String base64 = base64Url.replaceAll('-', '+').replaceAll('_', '/');

  // 패딩 추가 (Base64 길이 보정)
  while (base64.length % 4 != 0) {
    base64 += '=';
  }

  // Base64 디코딩
  String decoded = utf8.decode(base64Decode(base64));

  // JSON 파싱 후 반환
  return jsonDecode(decoded);
}
