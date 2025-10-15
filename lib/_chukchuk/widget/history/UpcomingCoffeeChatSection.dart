import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **✅ 임박한 커피챗 섹션**
class UpcomingCoffeeChatSection extends ConsumerWidget {
  final List<Map<String, dynamic>> upcomingChats; // ✅ 임박한 커피챗 목록
  // final List<Map<String, String>> upcomingChats; // ✅ 임박한 커피챗 목록
  final VoidCallback onEnterChat; // ✅ 커피챗 입장 콜백

  const UpcomingCoffeeChatSection({
    super.key,
    required this.upcomingChats,
    required this.onEnterChat,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    final now = DateTime.now(); // ✅ 현재 시간
    final formattedNow = _formatDateWithSeconds(now); // ✅ 포맷 변환

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// **📌 타이틀 섹션**
          const Text(
            "임박 커피챗",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            "커피챗 시작 30분 전부터 입장할 수 있습니다.",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 12),

          /// **📌 커피챗 카드 리스트**
          ...upcomingChats.map(
            (chat) => _buildChatCard(chat, themeRef),
          ),

          const SizedBox(height: 12),

          /// **📌 커피챗 진행 가이드 & 현재 시간**
          _buildGuideAndTimeSection(themeRef, formattedNow),
        ],
      ),
    );
  }

  /// **✅ 커피챗 카드 UI**
  Widget _buildChatCard(
      Map<String, dynamic> chat, ThemeProviderState themeRef) {
    // Widget _buildChatCard(Map<String, String> chat, ThemeProviderState themeRef) {
    final dateTime =
        _parseTimestamp((chat["date"]! as DateTime).toIso8601String());
    final formattedDate = _formatDate(dateTime);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// **📌 상단 멘토 정보**
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${chat["mentor"]} 멘토",
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                child: const Text("더보기 >", style: TextStyle(fontSize: 14)),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// **📌 일정 정보**
          _buildDetailRow("일시", formattedDate),
          const SizedBox(height: 4),
          _buildDetailRow("시간", chat["duration"]!),

          const SizedBox(height: 16),

          /// **📌 커피챗 입장 버튼**
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: onEnterChat,
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: themeRef.primaryColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text("커피챗 입장",
                  style: TextStyle(fontSize: 16, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  /// **✅ 일정 정보 Row UI**
  Widget _buildDetailRow(String label, String value) {
    return Row(
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(fontSize: 14)),
      ],
    );
  }

  /// **✅ 커피챗 진행 가이드 & 현재 시간 UI**
  Widget _buildGuideAndTimeSection(
      ThemeProviderState themeRef, String currentTime) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// **📌 커피챗 진행 가이드**
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            child: Text(
              "커피챗 진행 가이드",
              style: TextStyle(
                fontSize: 14,
                color: themeRef.primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        /// **📌 현재 시간**
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                currentTime,
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                "커피챗은 국내 표준 시간을 기준으로 합니다.",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// **📌 `timestamptz` 문자열을 `DateTime` 객체로 변환**
  DateTime _parseTimestamp(String timestamp) {
    return DateTime.parse(timestamp).toLocal();
  }

  /// **📌 `DateTime`을 `2025년 2월 20일 18:00` 형식으로 변환**
  String _formatDate(DateTime dateTime) {
    return DateFormat("yyyy년 M월 d일 HH:mm").format(dateTime);
  }

  /// **📌 `DateTime`을 `2025년 2월 20일 18:00:12` 형식으로 변환**
  String _formatDateWithSeconds(DateTime dateTime) {
    return DateFormat("yyyy년 M월 d일 HH:mm:ss").format(dateTime);
  }
}
