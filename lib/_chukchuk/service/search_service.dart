import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lms_app/_chukchuk/widget/mentor/registration/CompanySearchField.dart';
import 'package:xml2json/xml2json.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:xml2json/xml2json.dart';
// import '../model/company_info.dart'; // 모델 import 경로에 맞게 조정

class CompanySearchService {
  static const _baseUrl =
      'http://apis.data.go.kr/B552015/NpsBplcInfoInqireService';
  static const _apiKey =
      'MddZHiaxjc35CPN%2FiNcU03XFjtkKY0Hjm0s3p%2BjzpZk5%2BRwwPvweqbu19oErPslw323HUcrRit%2BXO%2BXMDIDwpA%3D%3D';

  static Future<List<CompanyInfo>> searchCompanyByName(String keyword) async {
    final url = Uri.parse(
      '$_baseUrl/getBassInfoSearch'
      '?serviceKey=$_apiKey'
      '&wkpl_nm=$keyword',
    );

    final response = await http.get(url);
    if (response.statusCode != 200) {
      throw Exception('API 호출 실패: ${response.statusCode}');
    }

    final xml2json = Xml2Json();
    xml2json.parse(utf8.decode(response.bodyBytes));
    final jsonStr = xml2json.toParker();
    final Map<String, dynamic> decoded = jsonDecode(jsonStr);

    final items = decoded['response']?['body']?['items']?['item'];
    if (items == null) return [];

    if (items is List) {
      return items.map<CompanyInfo>((e) => CompanyInfo.fromJson(e)).toList();
    } else if (items is Map) {
      return [CompanyInfo.fromJson(items)];
    } else {
      return [];
    }
  }
}

// class CompanySearchService {
//   static const _baseUrl =
//       'http://apis.data.go.kr/B552015/NpsBplcInfoInqireService';
//   static const _apiKey =
//       'MddZHiaxjc35CPN%2FiNcU03XFjtkKY0Hjm0s3p%2BjzpZk5%2BRwwPvweqbu19oErPslw323HUcrRit%2BXO%2BXMDIDwpA%3D%3D';

//   /// 사업장 이름으로 국민연금 가입 사업장 검색
//   static Future<List<Map<String, dynamic>>> searchCompanyByName(
//       String keyword) async {
//     final url = Uri.parse(
//       '$_baseUrl/getBassInfoSearch'
//       '?serviceKey=$_apiKey'
//       '&wkpl_nm=$keyword',
//     );

//     final response = await http.get(url);

//     if (response.statusCode == 200) {
//       final xml2json = Xml2Json();
//       xml2json.parse(utf8.decode(response.bodyBytes));
//       final jsonStr = xml2json.toParker();
//       final Map<String, dynamic> decoded = jsonDecode(jsonStr);

//       final items = decoded['response']?['body']?['items']?['item'];

//       if (items == null) return [];

//       if (items is List) {
//         return items.cast<Map<String, dynamic>>();
//       } else if (items is Map) {
//         return [items.cast<String, dynamic>()];
//       } else {
//         return [];
//       }
//     } else {
//       throw Exception('API 호출 실패: ${response.statusCode}');
//     }
//   }
// }
