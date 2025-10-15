import 'package:flutter/material.dart';

class MentorProfileProgress extends StatefulWidget {
  final double progress; // 프로필 완성률 (0.0 ~ 1.0)
  final Function(double) onProgressUpdated; // ✅ 진행률 업데이트 콜백 추가

  const MentorProfileProgress({
    super.key,
    required this.progress,
    required this.onProgressUpdated, // ✅ 필수 인자로 추가
  });

  @override
  _MentorProfileProgressState createState() => _MentorProfileProgressState();
}

class _MentorProfileProgressState extends State<MentorProfileProgress> {
  late double currentProgress;

  @override
  void initState() {
    super.initState();
    currentProgress = widget.progress; // 초기 값 설정
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 프로필 진행률 안내 문구
          const Text(
            "프로필 항목을 완성하고\n더 많은 커피챗을 경험해 보세요",
            style: TextStyle(fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 8),

          /// 🔹 진행률 바 (드래그 가능)
          GestureDetector(
            onHorizontalDragUpdate: (details) {
              _updateProgress(details);
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10), // 둥근 프로그래스 바 스타일
              child: LinearProgressIndicator(
                value: currentProgress, // 진행률 반영
                minHeight: 8,
                backgroundColor: Colors.grey[300], // 배경색
                valueColor: AlwaysStoppedAnimation<Color>(Colors.grey[600]!),
              ),
            ),
          ),
          const SizedBox(height: 8),

          /// 🔹 진행률 % 텍스트
          Text(
            "${(currentProgress * 100).toInt()}% 완성",
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  /// **📌 프로필 진행률 업데이트**
  void _updateProgress(DragUpdateDetails details) {
    setState(() {
      currentProgress += details.primaryDelta! / 200; // 드래그에 따라 증가
      currentProgress = currentProgress.clamp(0.0, 1.0); // 0~1 범위로 제한
    });

    widget.onProgressUpdated(currentProgress); // ✅ 변경된 진행률 부모에 전달
  }
}
