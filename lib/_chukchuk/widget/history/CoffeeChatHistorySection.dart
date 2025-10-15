import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_detail_model.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
import 'package:lms_app/_chukchuk/widget/history/CoffeeChatTile.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **✅ 커피챗 내역 위젯 섹션**
class CoffeeChatHistorySection extends ConsumerStatefulWidget {
  final List<CoffeeChatDetail> sessions;

  const CoffeeChatHistorySection({super.key, required this.sessions});

  @override
  _CoffeeChatHistorySectionState createState() =>
      _CoffeeChatHistorySectionState();
}

class _CoffeeChatHistorySectionState
    extends ConsumerState<CoffeeChatHistorySection>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool showCancelledOnly = false; // ✅ 취소 내역 필터 상태

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<CoffeeChatDetail> allSessions = widget.sessions;
    // widget.sessions.isNotEmpty
    //     ? widget.sessions
    //     : _dummyData(); // ✅ 더미 데이터 사용

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 📌 상단 제목 + 필터 버튼
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Text(
                "커피챗 내역",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
            ],
          ),
        ),
        const SizedBox(height: 8),

        /// 📌 탭바
        TabBar(
          controller: _tabController,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.black,
          indicatorSize: TabBarIndicatorSize.tab,
          labelStyle: pretendardTextTheme.bodyMedium?.copyWith(),
          tabs: const [
            Tab(text: "확정 대기"),
            Tab(text: "확정"),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            /// ✅ 취소 내역 버튼
            if (!showCancelledOnly)
              TextButton.icon(
                onPressed: () => setState(() => showCancelledOnly = true),
                icon: const Icon(Icons.close, size: 14, color: Colors.grey),
                label:
                    const Text("취소 내역", style: TextStyle(color: Colors.grey)),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.grey.shade200,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              )
            else
              TextButton(
                  style: TextButton.styleFrom(
                    // backgroundColor: Colors.grey.shade200,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  onPressed: () => setState(() => showCancelledOnly = false),
                  child: Row(
                    children: [
                      Text("취소 내역", style: TextStyle(color: Colors.grey)),
                      Icon(Icons.close, size: 14, color: Colors.grey),
                    ],
                  )
                  // const Text("취소 내역 ❌"),
                  ),
            SizedBox(width: 24),
          ],
        ),

        /// 📌 탭별 콘텐츠
        SizedBox(
          height: 400,
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildChatList(
                _filterSessions(allSessions, "pending"),
              ),
              _buildChatList(
                _filterSessions(allSessions, "confirmed"),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// ✅ 상태별 세션 필터링 + 취소 여부 적용
  List<CoffeeChatDetail> _filterSessions(
      List<CoffeeChatDetail> sessions, String status) {
    return sessions.where((chat) {
      if (showCancelledOnly) {
        return chat.form?.status == "cancelled";
      } else {
        return chat.form?.status == status;
      }
    }).toList();
  }

  /// **📌 더미 데이터**
  List<CoffeeChatDetail> _dummyData() {
    return [
      CoffeeChatDetail(
        idx: 1,
        coffeeChatRequestFormIdx: 101,
        type: '질문답변',
        content: 'PM 직무 관련 질문이 있습니다.',
        registerDate: DateTime.now().subtract(const Duration(days: 2)),
        form: CoffeeChatRequestForm(
          idx: 101,
          mentorIdx: 10,
          menteeIdx: 20,
          progressTime: '20분',
          price: '10000',
          fixSchedule: DateTime.now().add(const Duration(days: 3)),
          tempSchedule1: DateTime.now().add(const Duration(days: 2)),
          tempSchedule2: null,
          tempSchedule3: null,
          changeScheduleContent: null,
          isChangeSchedule: false,
          isAccept: true,
          isDelete: false,
          isComplete: false,
          registerDate: DateTime.now().subtract(const Duration(days: 2)),
          modifyDate: null,
          deleteDate: null,
        ),
      ),
      CoffeeChatDetail(
        idx: 2,
        coffeeChatRequestFormIdx: 102,
        type: '경험 공유',
        content: '대기업 PM 업무 경험 공유를 듣고 싶어요.',
        registerDate: DateTime.now().subtract(const Duration(days: 5)),
        form: CoffeeChatRequestForm(
          idx: 102,
          mentorIdx: 11,
          menteeIdx: 21,
          progressTime: '30분',
          price: '15000',
          fixSchedule: DateTime.now().add(const Duration(days: 1)),
          tempSchedule1: DateTime.now().add(const Duration(days: 1)),
          tempSchedule2: DateTime.now().add(const Duration(days: 2)),
          tempSchedule3: null,
          changeScheduleContent: '해당 시간 외 일정도 조율 가능',
          isChangeSchedule: true,
          isAccept: false,
          isDelete: false,
          isComplete: false,
          registerDate: DateTime.now().subtract(const Duration(days: 5)),
          modifyDate: null,
          deleteDate: null,
        ),
      ),
      CoffeeChatDetail(
        idx: 3,
        coffeeChatRequestFormIdx: 103,
        type: '완료된 커피챗',
        content: 'IT 스타트업 업무 방향성 조언',
        registerDate: DateTime.now().subtract(const Duration(days: 10)),
        form: CoffeeChatRequestForm(
          idx: 103,
          mentorIdx: 12,
          menteeIdx: 22,
          progressTime: '40분',
          price: '20000',
          fixSchedule: DateTime.now().subtract(const Duration(days: 2)),
          tempSchedule1: null,
          tempSchedule2: null,
          tempSchedule3: null,
          changeScheduleContent: null,
          isChangeSchedule: false,
          isAccept: true,
          isDelete: false,
          isComplete: true,
          registerDate: DateTime.now().subtract(const Duration(days: 10)),
          modifyDate: null,
          deleteDate: null,
        ),
      ),
    ];
  }

  // List<CoffeeChatDetail> _dummyData() {
  //   const jsonString = '''
  //   [
  //     {
  //       "id": "1",
  //       "duration": 20,
  //       "start_time": "2025-02-20T18:00:00+00",
  //       "mentor_id": "닉네임 멘토",
  //       "mentee_id": "user_1",
  //       "status": "pending"
  //     },
  //     {
  //       "id": "2",
  //       "duration": 20,
  //       "start_time": "2025-02-20T18:00:00+00",
  //       "mentor_id": "닉네임 멘토",
  //       "mentee_id": "user_1",
  //       "status": "pending"
  //     },
  //     {
  //       "id": "3",
  //       "duration": 30,
  //       "start_time": "2025-02-19T16:30:00+00",
  //       "mentor_id": "닉네임 멘토",
  //       "mentee_id": "user_1",
  //       "status": "confirmed"
  //     }
  //   ]
  //   ''';

  //   final List<dynamic> parsedJson = jsonDecode(jsonString);
  //   return parsedJson.map((json) => CoffeeChatDetail.fromJson(json)).toList();
  // }

  Widget _buildChatList(List<CoffeeChatDetail> filterSessions) {
    if (filterSessions.isEmpty) {
      return const Center(
        child: Text("커피챗 내역이 없습니다.",
            style: TextStyle(fontSize: 14, color: Colors.grey)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: filterSessions.length,
      itemBuilder: (context, index) {
        final chat = filterSessions[index];
        final mentor =
            ref.watch(mentorProfileProvider(chat.form?.mentorIdx ?? 0));

        return mentor.when(
          data: (mentor) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: CoffeeChatTile(
                mentorName: mentor?.name ?? '',
                date: chat.form?.fixSchedule.toIso8601String() ??
                    DateTime.now().toIso8601String(),
                duration: "${chat.form?.duration}분",
                isUpcoming: true,
                // chat.status == "upcoming",
                showPendingTag:
                    chat.form?.status == "pending", // ✅ `확정 대기` 태그 표시 여부
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => const Center(
            child: Text("멘토 정보를 불러오지 못했습니다.",
                style: TextStyle(fontSize: 14, color: Colors.grey)),
          ),
        );
      },
    );
  }
}
