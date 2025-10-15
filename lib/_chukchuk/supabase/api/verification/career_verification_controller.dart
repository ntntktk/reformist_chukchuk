// career_verification_controller.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'career_verification_service.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';

import 'career_verification_repository.dart';

final careerVerificationRepositoryProvider = Provider(
  (ref) => CareerVerificationRepository(apiClient: ApiClient()),
);

final careerVerificationServiceProvider = Provider(
  (ref) => CareerVerificationService(
    repository: ref.watch(careerVerificationRepositoryProvider),
  ),
);

final careerVerificationControllerProvider = Provider(
  (ref) => CareerVerificationController(
    ref.watch(careerVerificationServiceProvider),
  ),
);

class CareerVerificationController {
  final CareerVerificationService service;

  CareerVerificationController(this.service);

  Future<Map<String, dynamic>> startAuth({
    required String name,
    required String birthDate,
    required String phone,
    required int authType,
  }) async {
    return await service.requestSimpleAuth(
      name: name,
      birthDate: birthDate,
      phone: phone,
      authType: authType,
    );
  }
}
