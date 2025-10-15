import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_detail_model.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
import 'package:lms_app/_chukchuk/widget/history/CoffeeChatTile.dart';

class PastCoffeeChatSection extends ConsumerWidget {
  final List<CoffeeChatDetail> sessions;

  const PastCoffeeChatSection({super.key, required this.sessions});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<CoffeeChatDetail> chatSessions =
        sessions.isNotEmpty ? sessions : _dummyData();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CoffeeChatSearchBar(
          onSearch: (query) {
            // ✅ 검색 기능 추가
          },
        ),
        ...chatSessions.map((chat) {
          final mentor =
              ref.watch(mentorProfileProvider(chat.form?.mentorIdx ?? 0));

          return mentor.when(
            data: (mentor) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// ✅ 완료 뱃지 + 더보기 버튼
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F4FF),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              "완료",
                              style: TextStyle(
                                  color: Color(0xFF476BFF),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () {
                              // 👉 더보기 액션
                            },
                            child: const Text(
                              "더보기 >",
                              style: TextStyle(
                                  fontSize: 12, color: Color(0xFFB1B4B7)),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      /// ✅ 멘토 이름
                      Text(
                        "${mentor?.name ?? '닉네임'} 멘토",
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),

                      /// ✅ 일시 & 시간
                      _buildDetailRow(
                          "일시",
                          _formatKoreanDateTime(chat.form?.fixSchedule ??
                              DateTime.now())), // 🕓 포맷 변환
                      const SizedBox(height: 4),
                      _buildDetailRow("시간", "${chat.form?.duration ?? 0}분"),

                      /// ✅ 하단 버튼: 리뷰 작성 | 구매 확정
                      const SizedBox(height: 12),
                      PastChatActionBar(
                        onWriteReview: () {
                          // 👉 리뷰 작성 이동
                        },
                        onConfirmPurchase: () {
                          // 👉 구매 확정 로직
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            loading: () => const SizedBox(),
            error: (error, stackTrace) => const SizedBox(),
          );
        }).toList(),
      ],
    );
  }

  /// ✅ 일정 날짜 포맷: 2025년 2월 20일 18:00
  String _formatKoreanDateTime(DateTime dateTime) {
    return "${dateTime.year}년 ${dateTime.month}월 ${dateTime.day}일 ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
  }

  List<CoffeeChatDetail> _dummyData() {
    return [
      CoffeeChatDetail(
        idx: 1,
        coffeeChatRequestFormIdx: 101,
        type: '질문답변',
        content: 'PM 직무 관련 경험 나눔',
        registerDate: DateTime.now().subtract(const Duration(days: 7)),
        form: CoffeeChatRequestForm(
          idx: 101,
          mentorIdx: 10,
          menteeIdx: 20,
          progressTime: '20분',
          price: '10000',
          fixSchedule:
              DateTime.now().subtract(const Duration(days: 2)), // 지난 일정
          tempSchedule1: DateTime.now().subtract(const Duration(days: 4)),
          tempSchedule2: null,
          tempSchedule3: null,
          changeScheduleContent: null,
          isChangeSchedule: false,
          isAccept: true,
          isDelete: false,
          isComplete: true, // ✅ 완료된 커피챗
          registerDate: DateTime.now().subtract(const Duration(days: 7)), // 등록일
          modifyDate: null,
          deleteDate: null,
        ),
      ),
    ]; // ⬅️ 기존 더미 데이터 그대로 사용
  }

  Widget _buildDetailRow(String title, String value) {
    return Row(
      children: [
        Text(title,
            style: const TextStyle(fontSize: 14, color: Color(0xFF666666))),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(fontSize: 14, color: Colors.black)),
      ],
    );
  }
}

// class PastCoffeeChatSection extends ConsumerWidget {
//   final List<CoffeeChatDetail> sessions;

//   const PastCoffeeChatSection({super.key, required this.sessions});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final List<CoffeeChatDetail> chatSessions =
//         sessions.isNotEmpty ? sessions : _dummyData();

//     return Column(
//       children: [
//         CoffeeChatSearchBar(
//           onSearch: (query) {
//             // ✅ 검색 기능 추가
//           },
//         ),
//         ...chatSessions.map((chat) {
//           final mentor =
//               ref.watch(mentorProfileProvider(chat.form?.mentorIdx ?? 0));

//           return mentor.when(
//             data: (mentor) => Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//               child: CoffeeChatTile(
//                 mentorName: mentor?.name ?? '',
//                 date: chat.form?.fixSchedule.toIso8601String() ?? '',
//                 duration: "${chat.form?.duration}분",
//                 isUpcoming: false,
//               ),
//             ),
//             loading: () => const SizedBox(),
//             error: (error, stackTrace) => const SizedBox(),
//           );
//         }).toList()
//       ],
//     );
//   }

//   List<CoffeeChatDetail> _dummyData() {
//     return [
//       CoffeeChatDetail(
//         idx: 1,
//         coffeeChatRequestFormIdx: 101,
//         type: '질문답변',
//         content: 'PM 직무 관련 경험 나눔',
//         registerDate: DateTime.now().subtract(const Duration(days: 7)),
//         form: CoffeeChatRequestForm(
//           idx: 101,
//           mentorIdx: 10,
//           menteeIdx: 20,
//           progressTime: '20분',
//           price: '10000',
//           fixSchedule:
//               DateTime.now().subtract(const Duration(days: 2)), // 지난 일정
//           tempSchedule1: DateTime.now().subtract(const Duration(days: 4)),
//           tempSchedule2: null,
//           tempSchedule3: null,
//           changeScheduleContent: null,
//           isChangeSchedule: false,
//           isAccept: true,
//           isDelete: false,
//           isComplete: true, // ✅ 완료된 커피챗
//           registerDate: DateTime.now().subtract(const Duration(days: 7)),
//           modifyDate: null,
//           deleteDate: null,
//         ),
//       ),
//       CoffeeChatDetail(
//         idx: 2,
//         coffeeChatRequestFormIdx: 102,
//         type: '피드백 요청',
//         content: '포트폴리오 피드백 받고 싶어요.',
//         registerDate: DateTime.now().subtract(const Duration(days: 10)),
//         form: CoffeeChatRequestForm(
//           idx: 102,
//           mentorIdx: 11,
//           menteeIdx: 21,
//           progressTime: '30분',
//           price: '15000',
//           fixSchedule:
//               DateTime.now().subtract(const Duration(days: 1)), // 지난 일정
//           tempSchedule1: null,
//           tempSchedule2: null,
//           tempSchedule3: null,
//           changeScheduleContent: '다른 일정으로 조율됐어요',
//           isChangeSchedule: true,
//           isAccept: true,
//           isDelete: false,
//           isComplete: true, // ✅ 완료
//           registerDate: DateTime.now().subtract(const Duration(days: 10)),
//           modifyDate: null,
//           deleteDate: null,
//         ),
//       ),
//       CoffeeChatDetail(
//         idx: 3,
//         coffeeChatRequestFormIdx: 103,
//         type: '자기소개서 코칭',
//         content: '지원한 회사 맞춤 자소서 코칭 요청',
//         registerDate: DateTime.now().subtract(const Duration(days: 20)),
//         form: CoffeeChatRequestForm(
//           idx: 103,
//           mentorIdx: 12,
//           menteeIdx: 22,
//           progressTime: '40분',
//           price: '20000',
//           fixSchedule: DateTime.now().subtract(const Duration(days: 5)),
//           tempSchedule1: null,
//           tempSchedule2: null,
//           tempSchedule3: null,
//           changeScheduleContent: null,
//           isChangeSchedule: false,
//           isAccept: true,
//           isDelete: false,
//           isComplete: true, // ✅ 완료
//           registerDate: DateTime.now().subtract(const Duration(days: 20)),
//           modifyDate: null,
//           deleteDate: null,
//         ),
//       ),
//     ];
//   }
// }

class CoffeeChatSearchBar extends StatelessWidget {
  final void Function(String)? onSearch;

  const CoffeeChatSearchBar({super.key, this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(12),
      ),
      height: 48,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onSubmitted: onSearch,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "IT 기업 PM 직무가 궁금하신가요?",
                hintStyle: TextStyle(color: Color(0xFFB1B4B7)),
              ),
              style: const TextStyle(fontSize: 14),
            ),
          ),
          const Icon(Icons.search, color: Color(0xFFB1B4B7)),
        ],
      ),
    );
  }
}

class PastChatActionBar extends StatelessWidget {
  final VoidCallback onWriteReview;
  final VoidCallback onConfirmPurchase;

  const PastChatActionBar({
    super.key,
    required this.onWriteReview,
    required this.onConfirmPurchase,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE0E0E0)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            _buildButton("리뷰 작성", onWriteReview),
            Container(width: 1, color: const Color(0xFFE0E0E0)),
            _buildButton("구매 확정", onConfirmPurchase),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String text, VoidCallback onPressed) {
    return Expanded(
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(fontSize: 14, color: Color(0xFF999999)),
        ),
      ),
    );
  }
}
