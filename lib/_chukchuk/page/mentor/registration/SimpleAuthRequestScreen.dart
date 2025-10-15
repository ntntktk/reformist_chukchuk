import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/page/mentor/registration/QualificationResultScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/verification/career_verification_controller.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/AuthTypeSelector.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/CautionNote.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/IntroSection.dart';
// import 'package:lms_app/_chukchuk/widget/mentor/registration/InputFields.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/AgreementCheckboxes.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/InputFields.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/AuthTypeSelector.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/IntroSection.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:logger/logger.dart';

class SimpleAuthRequestScreen extends ConsumerStatefulWidget {
  const SimpleAuthRequestScreen({super.key});

  @override
  ConsumerState<SimpleAuthRequestScreen> createState() =>
      _SimpleAuthRequestScreenState();
}

class _SimpleAuthRequestScreenState
    extends ConsumerState<SimpleAuthRequestScreen> {
  final nameController = TextEditingController();
  final birthController = TextEditingController();
  final phoneController = TextEditingController();

  int? selectedAuthType;
  bool agreedHealth = false;
  bool agreedAuth = false;
  bool isLoading = false;

  // 폴링 및 요청값 저장용
  String? pollingToken;
  String? pollingTxId;
  String? pollingReqTxId;
  String? pollingCxId;

  void _submitRequest() async {
    if (selectedAuthType == null ||
        nameController.text.isEmpty ||
        birthController.text.isEmpty ||
        phoneController.text.isEmpty ||
        !agreedHealth ||
        !agreedAuth) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('모든 항목을 입력하고 동의해 주세요.')),
      );
      return;
    }

    try {
      setState(() => isLoading = true);

      final service = ref.read(careerVerificationServiceProvider);

      final response = await service.requestSimpleAuth(
        name: nameController.text.trim(),
        birthDate: birthController.text.trim(),
        phone: phoneController.text.trim(),
        authType: selectedAuthType!,
      );

      final token = response['Token'];
      final txId = response['TxId'];
      final reqTxId = response['ReqTxId'];
      final cxId = response['CxId'];

      if (token != null && txId != null && reqTxId != null && cxId != null) {
        pollingToken = token;
        pollingTxId = txId;
        pollingReqTxId = reqTxId;
        pollingCxId = cxId;

        // ✅ 인증 대기 다이얼로그 표시
        showLoadingDialog(context);
      } else {
        throw Exception("응답값 누락: 인증 요청 실패");
      }
    } catch (e) {
      Logger().e("❌ 인증 요청 중 오류 발생: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("인증 요청에 실패했습니다: $e")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text(
              '경력을 불러오는 중입니다.\n잠시만 기다려주세요.\n(약 15~20초 소요 예정)',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final result = await ref
                    .read(careerVerificationServiceProvider)
                    .requestQualificationRecord(
                      token: pollingToken!,
                      txId: pollingTxId!,
                      reqTxId: pollingReqTxId!,
                      cxId: pollingCxId!,
                      authType: selectedAuthType.toString(),
                      // 'KakaoTalk', // authType 값 문자열
                      name: nameController.text.trim(),
                      birthDate: birthController.text.trim(),
                      phone: phoneController.text.trim(),
                    );

                Navigator.pop(context); // 다이얼로그 닫기

                if (result == null || result['Status'] != 'OK') {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text("조회 실패: ${result?['Message'] ?? '오류'}")),
                  );
                  return;
                }

                // ✅ 다음 페이지 이동
                NextScreen.iOS(
                    context,
                    QualificationResultScreen(
                        resultList: result['ResultList']));

                // Navigator.pushNamed(
                //   context,
                //   '/qualificationResult',
                //   arguments: result['ResultList'],
                // );
              },
              child: const Text('인증완료'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "인증 요청",
          style: pretendardTextTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            // color: Colors.white,
          ),
        ),
        leading: const BackButton(),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const IntroSection(),
            const SizedBox(height: 16),
            AuthTypeSelector(
              selectedType: selectedAuthType,
              onChanged: (val) => setState(() => selectedAuthType = val),
            ),
            const SizedBox(height: 16),
            InputFields(
              nameController: nameController,
              birthController: birthController,
              phoneController: phoneController,
            ),
            const SizedBox(height: 8),
            AgreementCheckboxes(
              agreedHealth: agreedHealth,
              agreedAuth: agreedAuth,
              onChanged: (health, auth) {
                setState(() {
                  agreedHealth = health;
                  agreedAuth = auth;
                });
              },
            ),
            const SizedBox(height: 16),
            const CautionNote(),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: isLoading ? null : _submitRequest,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            backgroundColor: const Color(0xFF447BFE),
          ),
          child: const Text("인증요청"),
        ),
      ),
    );
  }
}

// class SimpleAuthRequestScreen extends ConsumerStatefulWidget {
//   const SimpleAuthRequestScreen({super.key});

//   @override
//   ConsumerState<SimpleAuthRequestScreen> createState() =>
//       _SimpleAuthRequestScreenState();
// }

// class _SimpleAuthRequestScreenState
//     extends ConsumerState<SimpleAuthRequestScreen> {
//   final nameController = TextEditingController();
//   final birthController = TextEditingController();
//   final phoneController = TextEditingController();

//   int? selectedAuthType;
//   bool agreedHealth = false;
//   bool agreedAuth = false;
//   bool isLoading = false;
//   bool isPolling = false;
//   String? pollingError;
//   String? pollingResult;
//   String? pollingStatus;
//   String? pollingTxId;
//   String? pollingReqTxId;
//   String? pollingToken;
//   String? pollingErrorCode;
//   String? pollingErrorMessage;
//   String? pollingErrorDetail;
//   String? pollingErrorDetailMessage;
//   Future<void> _startPolling({
//     required String token,
//     required String txId,
//     required String reqTxId,
//   }) async {
//     final service = ref.read(careerVerificationServiceProvider);
//     const interval = Duration(seconds: 5);
//     const maxAttempts = 12; // 최대 1분

//     for (int i = 0; i < maxAttempts; i++) {
//       final result = await service.getSimpleAuthResult(
//         token: token,
//         txId: txId,
//         reqTxId: reqTxId,
//       );

//       if (result != null && result['StatusSeq'] == 200) {
//         Logger().i("🎉 인증 완료: $result");

//         // TODO: 다음 스텝으로 이동
//         Navigator.pushNamed(context, '/nextStep');

//         return;
//       }

//       Logger().i("⏳ 아직 인증 대기 중... (시도 ${i + 1})");
//       await Future.delayed(interval);
//     }

//     Logger().w("⏰ 인증 시간 초과");
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("인증 시간이 초과되었습니다. 다시 시도해주세요.")),
//     );
//   }

//   void _submitRequest() async {
//     if (selectedAuthType == null ||
//         nameController.text.isEmpty ||
//         birthController.text.isEmpty ||
//         phoneController.text.isEmpty ||
//         !agreedHealth ||
//         !agreedAuth) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('모든 항목을 입력하고 동의해 주세요.')),
//       );
//       return;
//     }

//     try {
//       setState(() => isLoading = true);

//       final service = ref.read(careerVerificationServiceProvider);

//       final response = await service.requestSimpleAuth(
//         name: nameController.text.trim(),
//         birthDate: birthController.text.trim(),
//         phone: phoneController.text.trim(),
//         authType: selectedAuthType!,
//       );

//       showLoadingDialog(context);

//       final token = response['Token'];
//       final txId = response['TxId'];
//       final reqTxId = response['ReqTxId'];

//       if (token != null && txId != null && reqTxId != null) {
//         // ✅ 폴링 시작
//         _startPolling(token: token, txId: txId, reqTxId: reqTxId);
//       } else {
//         throw Exception("인증 요청 실패: 응답값 누락");
//       }
//     } catch (e) {
//       Logger().e("❌ 인증 요청 중 오류 발생: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("인증 요청에 실패했습니다: $e")),
//       );
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }

//   // void _submitRequest() {
//   //   if (selectedAuthType == null ||
//   //       nameController.text.isEmpty ||
//   //       birthController.text.isEmpty ||
//   //       phoneController.text.isEmpty ||
//   //       !agreedHealth ||
//   //       !agreedAuth) {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       const SnackBar(content: Text('모든 항목을 입력하고 동의해 주세요.')),
//   //     );
//   //     return;
//   //   }

//   //   // TODO: 인증 요청 처리
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("인증 요청"),
//         leading: const BackButton(),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const IntroSection(),
//             const SizedBox(height: 16),
//             AuthTypeSelector(
//               selectedType: selectedAuthType,
//               onChanged: (val) => setState(() => selectedAuthType = val),
//             ),
//             const SizedBox(height: 16),
//             InputFields(
//               nameController: nameController,
//               birthController: birthController,
//               phoneController: phoneController,
//             ),
//             const SizedBox(height: 8),
//             AgreementCheckboxes(
//               agreedHealth: agreedHealth,
//               agreedAuth: agreedAuth,
//               onChanged: (health, auth) {
//                 setState(() {
//                   agreedHealth = health;
//                   agreedAuth = auth;
//                 });
//               },
//             ),
//             const SizedBox(height: 16),
//             const CautionNote(),
//           ],
//         ),
//       ),
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ElevatedButton(
//           onPressed: _submitRequest,
//           style: ElevatedButton.styleFrom(
//             minimumSize: const Size.fromHeight(48),
//             backgroundColor: const Color(0xFF447BFE),
//           ),
//           child: const Text("인증요청"),
//         ),
//       ),
//     );
//   }

//   void showLoadingDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const CircularProgressIndicator(),
//             const SizedBox(height: 16),
//             const Text('경력을 불러오는 중입니다.\n잠시만 기다려주세요.\n(약 15~20초 소요 예정)',
//                 textAlign: TextAlign.center),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () async {
//                 final result = await ref
//                     .read(careerVerificationRepositoryProvider)
//                     .requestQualificationRecord(
//                       token: pollingToken!,
//                       txId: pollingTxId!,
//                       reqTxId: pollingReqTxId!,
//                       cxId: 'CxId값', // 저장해둔 값
//                       authType: 'KakaoTalk',
//                       name: nameController.text.trim(),
//                       birthDate: birthController.text.trim(),
//                       phone: phoneController.text.trim(),
//                     );

//                 Navigator.pop(context); // 다이얼로그 닫기

//                 if (result == null) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text("결과 조회 실패")),
//                   );
//                   return;
//                 }

//                 if (result['Status'] == 'OK') {
//                   // ✅ 결과 화면 이동
//                   Navigator.pushNamed(context, '/qualificationResult',
//                       arguments: result['ResultList']);
//                 } else {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text("결과 조회 실패: ${result['Message']}")),
//                   );
//                 }
//               },
//               child: const Text('인증완료'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
