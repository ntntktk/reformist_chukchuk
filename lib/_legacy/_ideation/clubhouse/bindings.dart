import 'package:get/get.dart';
import 'controllers/controllers.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() async {
    Get.put<UserController>(UserController(), permanent: true);
    Get.put<OnboardingController>(OnboardingController(), permanent: true);
  }
}
