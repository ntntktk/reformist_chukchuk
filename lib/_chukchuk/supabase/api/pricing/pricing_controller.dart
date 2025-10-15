import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_review_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/pricing/pricing_service.dart';

/// **📌 PricingService Provider**
final pricingServiceProvider = Provider<PricingService>((ref) {
  return PricingService();
});

/// **📌 PricingController Provider**
final pricingControllerProvider = StateNotifierProvider<PricingController,
    AsyncValue<List<CoffeeChatReceipt>>>((ref) {
  final pricingService = ref.watch(pricingServiceProvider);
  return PricingController(pricingService);
});

/// **📌 Pricing Controller**
class PricingController
    extends StateNotifier<AsyncValue<List<CoffeeChatReceipt>>> {
  final PricingService pricingService;

  PricingController(this.pricingService) : super(const AsyncValue.loading()) {
    fetchPricing();
  }

  /// **✅ 전체 Pricing 가져오기**
  Future<void> fetchPricing() async {
    state = const AsyncValue.loading();
    try {
      final pricing = await pricingService.getPricingList();
      state = AsyncValue.data(pricing);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}
