// career_verification_service.dart
import 'career_verification_repository.dart';

class CareerVerificationService {
  final CareerVerificationRepository repository;

  CareerVerificationService({required this.repository});

  Future<Map<String, dynamic>> requestSimpleAuth({
    required String name,
    required String birthDate,
    required String phone,
    required int authType,
  }) async {
    return await repository.requestSimpleAuth(
      name: name,
      birthDate: birthDate,
      phone: phone,
      authType: authType,
    );
  }

  Future<Map<String, dynamic>?> getSimpleAuthResult({
    required String token,
    required String txId,
    required String reqTxId,
  }) {
    return repository.getSimpleAuthResult(
      token: token,
      txId: txId,
      reqTxId: reqTxId,
    );
  }

  /// ✅ 자격득실내역 조회
  Future<Map<String, dynamic>?> requestQualificationRecord({
    required String token,
    required String txId,
    required String reqTxId,
    required String cxId,
    required String authType,
    required String name,
    required String birthDate,
    required String phone,
  }) {
    return repository.requestQualificationRecord(
      token: token,
      txId: txId,
      reqTxId: reqTxId,
      cxId: cxId,
      authType: authType,
      name: name,
      birthDate: birthDate,
      phone: phone,
    );
  }
}
