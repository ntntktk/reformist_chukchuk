import 'package:lms_app/_chukchuk/model/coffee_chat_review_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/pricing/pricing_repository.dart';

class PricingService {
  final PricingRepository pricingRepository = PricingRepository();

  /// **📌 모든 Pricing 가져오기**
  Future<List<CoffeeChatReceipt>> getPricingList() async {
    return await pricingRepository.fetchPricing();
  }

  /// **📌 특정 시간 가격 가져오기**
  Future<CoffeeChatReceipt?> getPriceByDuration(int duration) async {
    return await pricingRepository.getPriceByDuration(duration);
  }
}
