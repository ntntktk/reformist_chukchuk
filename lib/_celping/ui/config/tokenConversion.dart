import 'dart:convert';

/// JWT 토큰의 Payload를 디코딩하여 변환하는 함수
/// [token]: JWT 토큰 문자열
/// 반환: 디코딩된 JSON 형태의 Payload
Map<String, dynamic> decodeJwt(String token) {
  // 토큰의 Payload 부분을 추출
  final String base64Url = token.split('.')[1];

  // Base64Url 형식을 Base64 표준 형식으로 변환
  final String base64String =
      base64Url.replaceAll('-', '+').replaceAll('_', '/');

  // Base64 디코딩
  final String decodedString = utf8.decode(base64.decode(base64String));

  // JSON 문자열을 파싱하여 반환
  return jsonDecode(decodedString);
}
