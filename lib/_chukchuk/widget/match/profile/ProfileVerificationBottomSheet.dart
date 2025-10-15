import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_chukchuk/page/profile/ProfileInfoScreen.dart';

// enum ProfileFormMode { education, certificate, link }

class ProfileVerificationBottomSheet extends StatelessWidget {
  final ProfileInfoMode mode;
  // final ProfileFormMode mode;
  final bool hasAttachment;
  final VoidCallback? onContinue;

  const ProfileVerificationBottomSheet({
    super.key,
    required this.mode,
    required this.hasAttachment,
    this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    // 링크는 인증 프로세스 없음
    if (mode == ProfileInfoMode.link) return const SizedBox.shrink();
    // if (mode == ProfileFormMode.link) return const SizedBox.shrink();

    final titleText = mode == ProfileInfoMode.education
        ? '학력 인증 결과는\n영업일 기준 5일 내로 알려드려요'
        : '자격증 인증 결과는\n영업일 기준 5일 내로 알려드려요';

    final helpText = mode == ProfileInfoMode.education
        ? '다만, 아래의 경우 학력 인증을 해드릴 수 없으며,\n도움이 필요하신 경우 chuckchuck@gmail.com으로 연락주시면 도움을 드려요'
        : '다만, 아래의 경우 자격증 인증을 해드릴 수 없으며,\n도움이 필요하신 경우 chuckchuck@gmail.com으로 연락주시면 도움을 드릴게요';

    if (hasAttachment) {
      // ✅ 인증 결과 안내 모달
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
                titleText,
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16.h),
              Divider(),
              SizedBox(height: 16.h),
              Text(helpText,
                  style: TextStyle(fontSize: 13.sp, color: Colors.grey[600])),
              SizedBox(height: 20.h),
              Text(
                '제출하신 서류 간의 정보가 일치하지 않는 경우\n제출하신 서류가 도용 및 위조한 것으로 의심되는 경우\n잘못된 인증 및 비정상적인 인증이 의심되는 경우',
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
    } else {
      // ✅ 증빙 첨부 추천 모달
      final badgeName =
          mode == ProfileInfoMode.education ? '학력 인증 멘토' : '자격증 인증 멘토';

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
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16.h),
              Text(
                '멘토님의 증명서를 첨부하여 인증을 완료하면\n$badgeName 배지를 받고\n더 많은 커피챗을 할 수 있는 확률이 높아져요',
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
}
