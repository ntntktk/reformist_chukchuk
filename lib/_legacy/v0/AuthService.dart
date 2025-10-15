// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class AuthService {
//   static const String baseUrl =
//       "http://your-nestjs-server.com/api/auth"; // 🔥 NestJS API URL

//   /// **✅ 사용자 로그인 (NestJS → Supabase)**
//   Future<dynamic> signIn(String email, String password) async {
//     final url = Uri.parse('$baseUrl/signin');
//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({"email": email, "password": password}),
//     );

//     if (response.statusCode == 200) {
//       return jsonDecode(response.body);
//     } else {
//       throw Exception("로그인 실패: ${response.body}");
//     }
//   }
// }
