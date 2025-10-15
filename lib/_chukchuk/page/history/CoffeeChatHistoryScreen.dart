import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_detail_model.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';
import 'package:lms_app/_chukchuk/model/member_model.dart';
import 'package:lms_app/_chukchuk/page/coffeechat/CoffeeChatScreen.dart';
import 'package:lms_app/_chukchuk/page/coffeechat/SttTestScreen.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/api/mentor/mentor_controller.dart';
import 'package:lms_app/_chukchuk/widget/history/CoffeeChatHistorySection.dart';
import 'package:lms_app/_chukchuk/widget/history/CoffeeChatTabBar.dart';
import 'package:lms_app/_chukchuk/widget/history/PastCoffeeChatSection.dart';
import 'package:lms_app/_chukchuk/widget/history/UpcomingCoffeeChatSection.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:lms_app/utils/next_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'coffee_chat_tile.dart';
import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';

class CoffeeChatHistoryScreen extends ConsumerStatefulWidget {
  final int userIdx;
  const CoffeeChatHistoryScreen({super.key, required this.userIdx});

  @override
  _CoffeeChatHistoryScreenState createState() =>
      _CoffeeChatHistoryScreenState();
}

class _CoffeeChatHistoryScreenState
    extends ConsumerState<CoffeeChatHistoryScreen>
    with SingleTickerProviderStateMixin {
  bool isOngoingTab = true;
  int? _selectedFilter;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final chatSessions = ref
          .read(coffeeChatControllerProvider.notifier)
          .getUserChatSessions(widget.userIdx);
    });

    _tabController = TabController(length: 2, vsync: this);

    /// 현재 탭 인덱스에 따라 UI 업데이트
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          isOngoingTab = _tabController.index == 0;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final coffeeChatState = ref.watch(coffeeChatControllerProvider);
    final user = ref.watch(currentUserProvider);
    final themeRef = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          "커피챗 내역",
          style: pretendardTextTheme.headlineLarge?.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          // "나의 커피챗",
        ),
        backgroundColor: themeRef.whiteColor,
        //  Colors.grey[200],
        elevation: 0,
        actions: [
          IconButton(
            icon: Stack(
              children: [
                Image.asset('assets/images/ic_notification.png', width: 24),
                // const Icon(Icons.notifications_outlined, color: Colors.black),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.red, // 알림 배지
                      shape: BoxShape.circle,
                    ),
                  ),
                )
              ],
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: coffeeChatState.when(
        data: (chatData) => _buildBody(context, chatData, user),
        error: (error, _) => Center(child: Text(error.toString())),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// **📌 바디 UI 빌드 (진행중/지난 커피챗)**
  Widget _buildBody(
      BuildContext context, MentorCoffeeChatState chatData, user) {
    return SingleChildScrollView(
      child: SizedBox(
        // height: MediaQuery.of(context).size.height + 172,
        child: Column(
          children: [
            Divider(),
            CoffeeChatTabBar(
              tabController: _tabController,
              onTabChanged: (index) {
                setState(() {
                  isOngoingTab = index == 0;
                });
              },
            ),
            if (isOngoingTab)
              _buildOngoingChatSection(chatData, user)
            else
              PastCoffeeChatSection(
                sessions: chatData.pastSessions,
              ),

            /// **📌 내역 섹션 추가**
            if (isOngoingTab)
              CoffeeChatHistorySection(sessions: chatData.pastSessions),
          ],
        ),
      ),
    );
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

  /// **📌 진행중인 커피챗 섹션**
  Widget _buildOngoingChatSection(MentorCoffeeChatState chatData, user) {
    final ongoingSessions = chatData.ongoingSessions.isEmpty
        ? _dummyData()
        : chatData.ongoingSessions;
    return _buildUpcomingChats(
      ongoingSessions,
      // chatData.ongoingSessions,
      user,
    );
  }

  /// **📌 임박한 커피챗 목록**
  Widget _buildUpcomingChats(List<CoffeeChatDetail> ongoingChats, Member user) {
    if (ongoingChats.isEmpty) return _buildEmptyState();
    // const SizedBox();

    return UpcomingCoffeeChatSection(
      upcomingChats: ongoingChats
          .map((coffeeChat) {
            final mentor = ref
                .watch(mentorProfileProvider(coffeeChat.form?.mentorIdx ?? 0));
            return mentor.when(
              data: (mentor) => {
                "mentor": mentor?.name ?? "멘토",
                "date": coffeeChat.form?.fixSchedule, // ✅ `timestamptz` 변환 지원
                "duration": "${coffeeChat.form?.duration}분",
              },
              loading: () => null,
              error: (error, _) => null,
            );
          })
          .where((chat) => chat != null)
          .cast<Map<String, dynamic>>()
          // .cast<Map<String, String>>()
          .toList(), // ✅ null 제거

      /// **📌 커피챗 입장 버튼 클릭 시 이동**
      onEnterChat: () {
        NextScreen.iOS(
          context,
          SttTestScreen(
              // userIdx: user.idx ?? 0,
              // sessionIdx: ongoingChats.first.idx,
              // mentorIdx: ongoingChats.first.form?.mentorIdx ?? 0,
              ),
          // CoffeeChatScreen(
          //   menteeIdx: user!.idx ?? 0,
          //   mentorIdx: ongoingChats.first.form?.mentorIdx ?? 0,
          //   userIdx: user.idx ?? 0,
          //   sessionIdx: ongoingChats.first.idx,
          // ),
        );
      },
    );
  }

  /// **📌 임박한 커피챗 없음 안내 UI**
  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.coffee_outlined,
              size: 64, color: Colors.grey.withOpacity(0.3)), // ☕ 대체 이미지 가능
          const SizedBox(height: 16),
          const Text(
            "진행 중인 커피챗이 없습니다.",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "나의 커피챗이 여기에 표시됩니다.",
            style: TextStyle(fontSize: 14, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
