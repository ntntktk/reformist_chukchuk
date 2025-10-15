import 'dart:convert';
import 'package:http/http.dart' as http;

// Firebase Dynamic Links API 키
const String firebaseApiKey = "AIzaSyATDtylu_WSneBMjQ9paHhyw67vMsiv8e8";

// Firebase Dynamic Links 단축 링크 생성
Future<String?> getLink(int accountIdx) async {
  try {
    // 요청 데이터
    final Map<String, dynamic> data = {
      "longDynamicLink":
          "https://celping.page.link/?link=https://www.celping.com/profileInfo?idx=$accountIdx/&"
              "ofl=https://www.celping.com&"
              "apn=com.reformist.celping&"
              "ibi=com.reformist.celping&"
              "isi=1643641911&"
              "st=도움이 필요할 땐 셀핑! CELPING&"
              "sd=셀핑에서 나를 도와줄 셀퍼를 찾아, 화상통화, 음성, 채팅으로 DIY, 길찾기, 제품리뷰, 육아 등 일상의 어려움을 실시간으로 해결하세요.&"
              "si=https://www.celping.com/staticfiles/images/celping%20thumbnail%201200x630.png",
      "suffix": {"option": "SHORT"}
    };

    // 요청 URL
    final String url =
        'https://firebasedynamiclinks.googleapis.com/v1/shortLinks?key=$firebaseApiKey';

    // POST 요청
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(data),
    );

    // 응답 처리
    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      return responseData['shortLink'];
    } else {
      print("Firebase Dynamic Links API 호출 실패: ${response.body}");
      return null;
    }
  } catch (e) {
    print("getLink 에러: $e");
    return null;
  }
}
