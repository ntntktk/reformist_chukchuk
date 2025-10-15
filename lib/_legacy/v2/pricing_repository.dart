// import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
// import 'package:lms_app/_chukchuk/supabase/model/pricing.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/pricing_model.dart';
// import 'package:logger/logger.dart';

// class PricingRepository {
//   final ApiClient apiClient = ApiClient();

//   /// **📌 전체 Pricing 리스트 가져오기**
//   Future<List<PricingModel>> fetchPricing() async {
//     try {
//       final response = await apiClient.get('/pricing');
//       List<dynamic> data = response.data;
//       return data.map((json) => PricingModel.fromJson(json)).toList();
//     } catch (e) {
//       Logger().e("❌ Pricing 목록 가져오기 실패: $e");
//       return [];
//     }
//   }

//   /// **📌 특정 Duration 가격 가져오기**
//   Future<PricingModel?> getPriceByDuration(int duration) async {
//     try {
//       final response = await apiClient.get('/pricing/$duration');
//       if (response.statusCode == 200) {
//         return PricingModel.fromJson(response.data);
//       }
//       return null;
//     } catch (e) {
//       Logger().e("❌ 특정 Duration 가격 가져오기 실패: $e");
//       return null;
//     }
//   }
// }
