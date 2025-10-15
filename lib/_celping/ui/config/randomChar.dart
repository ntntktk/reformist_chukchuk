import 'dart:math';

/// 랜덤한 문자열을 생성하는 함수
/// [length]: 생성할 문자열의 길이
///
/// 알파벳 대소문자와 숫자('A-Z', 'a-z', '0-9')를 포함한 문자열을 반환합니다.
String getRandomChar(int length) {
  const characters =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  final random = Random();
  final charactersLength = characters.length;

  String result = '';

  for (int i = 0; i < length; i++) {
    // 랜덤 인덱스를 생성하여 해당 문자를 추가
    result += characters[random.nextInt(charactersLength)];
  }

  return result;
}
