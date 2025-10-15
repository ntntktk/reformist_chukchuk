// 🎯 학력 등록 완료 후 보여줄 바텀 시트 모달 위젯들
import 'package:flutter/material.dart';

/// ✅ 학력 인증 결과 알림 모달
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// ✅ 학력 인증 결과 안내 모달
class EducationVerificationResultModal extends StatelessWidget {
  const EducationVerificationResultModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(Icons.check_circle_rounded,
                  color: Colors.deepPurpleAccent, size: 32.r),
            ),
            SizedBox(height: 16.h),
            Text(
              '학력 인증 결과는\n영업일 기준 5일 내로 알려드려요',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            Divider(),
            SizedBox(height: 16.h),
            Text(
              '다만, 아래의 경우 학력 인증을 해드릴 수 없으며,\n도움이 필요하신 경우 chuckchuck@gmail.com으로 연락주시면 도움을 드려요',
              style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
            ),
            SizedBox(height: 20.h),
            Text(
              '제출하신 서류 간의 정보가 일치하지 않는 경우\n제출하신 서류가 도용 및 위조한 것으로 의심되는 경우\n찾은 인증 및 비정상적인 인증이 의심되는 경우',
              style: TextStyle(fontSize: 13.sp, color: Colors.black),
            ),
            SizedBox(height: 24.h),
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('확인'),
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// ✅ 증빙 첨부 추천 모달
class EducationVerificationRecommendModal extends StatelessWidget {
  final VoidCallback onContinue;
  const EducationVerificationRecommendModal(
      {super.key, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(Icons.check_circle_rounded,
                  color: Colors.deepPurpleAccent, size: 32.r),
            ),
            SizedBox(height: 16.h),
            Text(
              '증빙 자료 첨부하고\n인증 멘토 배지를 받아보세요',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              '멘토님의 증명서를 첨부하여 학력을 인증하면\n인증 멘토 배지를 받고\n더 많은 커피챗을 할 수 있는 확률이 높아져요',
              style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
            ),
            SizedBox(height: 24.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey.shade400),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text('괜찮아요'),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: onContinue,
                    child: const Text('계속하기'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
// class EducationVerificationResultModal extends StatelessWidget {
//   const EducationVerificationResultModal({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Icon(Icons.verified, color: Colors.blueAccent, size: 36),
//           const SizedBox(height: 16),
//           const Text(
//             '학력 인증 결과는\n영업일 기준 5일 내로 알려드려요',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 16),
//           const Text(
//             '다만, 아래의 경우 학력 인증을 해드릴 수 없으며,\n도움이 필요하신 경우 chuckchuck@gmail.com으로\n연락주시면 도움을 드려요\n\n- 제출하신 서류 간의 정보가 일치하지 않는 경우\n- 제출하신 서류가 도용 및 위조한 것으로 의심되는 경우\n- 잦은 인증 및 비정상적인 인증이 의심되는 경우',
//             style: TextStyle(fontSize: 14, color: Colors.black87),
//           ),
//           const SizedBox(height: 24),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blue,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12))),
//               child: const Text('확인'),
//               onPressed: () => Navigator.pop(context),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// ✅ 증빙 자료 권장 안내 모달
// class EducationVerificationRecommendModal extends StatelessWidget {
//   final VoidCallback onContinue;
//   const EducationVerificationRecommendModal(
//       {super.key, required this.onContinue});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Icon(Icons.verified_outlined,
//               color: Colors.blueAccent, size: 36),
//           const SizedBox(height: 16),
//           const Text(
//             '증빙 자료 첨부하고\n인증 멘토 배지를 받아보세요',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 16),
//           const Text(
//             '멘토님의 증명서를 첨부하여 학력을 인증하면\n인증 멘토 배지를 받고\n더 많은 커피챗을 할 수 있는 확률이 높아져요',
//             style: TextStyle(fontSize: 14, color: Colors.black87),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 24),
//           Row(
//             children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text('괜찮아요'),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12))),
//                   onPressed: onContinue,
//                   child: const Text('계속하기'),
//                 ),
//               ),
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }
