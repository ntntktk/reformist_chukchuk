// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_chukchuk/supabase/api/pricing/pricing_service.dart';
// import 'package:lms_app/_chukchuk/supabase/model/pricing.dart';
// // import 'package:lms_app/_legacy/_ideation/ui/_chukchuk/supabase/model/pricing_model.dart';

// /// **📌 PricingService Provider**
// final pricingServiceProvider = Provider<PricingService>((ref) {
//   return PricingService();
// });

// /// **📌 PricingController Provider**
// final pricingControllerProvider =
//     StateNotifierProvider<PricingController, AsyncValue<List<PricingModel>>>(
//         (ref) {
//   final pricingService = ref.watch(pricingServiceProvider);
//   return PricingController(pricingService);
// });

// /// **📌 Pricing Controller**
// class PricingController extends StateNotifier<AsyncValue<List<PricingModel>>> {
//   final PricingService pricingService;

//   PricingController(this.pricingService) : super(const AsyncValue.loading()) {
//     fetchPricing();
//   }

//   /// **✅ 전체 Pricing 가져오기**
//   Future<void> fetchPricing() async {
//     state = const AsyncValue.loading();
//     try {
//       final pricing = await pricingService.getPricingList();
//       state = AsyncValue.data(pricing);
//     } catch (e) {
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }
// }
