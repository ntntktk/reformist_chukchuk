import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **✅ 작성한 질문 미리보기 Bottom Sheet**
class PreQuestionPreviewBottomSheet extends ConsumerWidget {
  final List<String> questions;
  final VoidCallback onSubmit;

  const PreQuestionPreviewBottomSheet({
    super.key,
    required this.questions,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return DraggableScrollableSheet(
      initialChildSize: 0.6, // 초기 높이 (화면의 60%)
      minChildSize: 0.6, // 최소 높이
      maxChildSize: 0.9, // 최대 높이
      builder: (context, scrollController) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// **📌 제목 & 설명**
              const Text(
                "작성내용을 확인해주세요",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                "멘토가 커피챗을 수락하기 전까지\n사전질문을 수정할 수 있어요.",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 16),

              /// **📌 질문 리스트 (스크롤 가능)**
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    children: questions.map((question) {
                      return _buildQuestionTile(question);
                    }).toList(),
                  ),
                ),
              ),

              /// **📌 제출 버튼**
              _buildSubmitButton(context, color: themeRef.primaryColor),
            ],
          ),
        );
      },
    );
  }

  /// **✅ 질문 항목 UI**
  Widget _buildQuestionTile(String question) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        question,
        style: TextStyle(fontSize: 16.sp, color: Colors.black),
      ),
    );
  }

  /// **✅ 제출 버튼 UI**
  Widget _buildSubmitButton(BuildContext context, {required Color color}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: SizedBox(
        width: double.infinity,
        height: 50.h,
        child: ElevatedButton(
          onPressed: onSubmit,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            //  Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
          child: Text(
            "제출하기",
            style: TextStyle(fontSize: 18.sp, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
