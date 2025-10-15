import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_detail_model.dart';
import 'package:lms_app/_chukchuk/model/coffee_chat_request_form_model.dart';

import 'package:lms_app/_chukchuk/widget/history/mentor/MentorCoffeeChatTile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'coffee_chat_tile.dart';
import 'package:lms_app/_chukchuk/supabase/api/coffeechat/coffeechat_controller.dart';

class MentorCoffeeChatHistoryScreen extends ConsumerStatefulWidget {
  final int mentorIdx;
  const MentorCoffeeChatHistoryScreen({super.key, required this.mentorIdx});

  @override
  _MentorCoffeeChatHistoryScreenState createState() =>
      _MentorCoffeeChatHistoryScreenState();
}

class _MentorCoffeeChatHistoryScreenState
    extends ConsumerState<MentorCoffeeChatHistoryScreen> {
  bool isOngoingTab = true;
  int? _selectedFilter;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(coffeeChatControllerProvider.notifier)
          .getMentorChatRequests(widget.mentorIdx);
    });
  }

  @override
  Widget build(BuildContext context) {
    final coffeeChatState = ref.watch(coffeeChatControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("나의 커피챗"),
        backgroundColor: Colors.grey[200],
        elevation: 0,
      ),
      body: coffeeChatState.when(
        data: (chatData) => _buildBody(context, chatData),
        error: (error, _) => Center(child: Text(error.toString())),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  /// **📌 바디 UI 빌드 (요청된/진행중/지난 커피챗)**
  Widget _buildBody(context, MentorCoffeeChatState chatData) {
    return Column(
      children: [
        _buildTabs(),
        if (!isOngoingTab)
          Expanded(child: _buildPastChats(chatData.pastSessions))
        else
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildRequestedChats(chatData.pendingRequests), // ✅ 요청된 커피챗
                _buildOngoingChats(chatData.ongoingSessions), // ✅ 진행 중 커피챗
              ],
            ),
          ),
      ],
    );
  }

  /// **📌 바디 UI 빌드 (요청된/진행중/지난 커피챗)**
  // Widget _buildBody(context, chatData) {
  //   return Column(
  //     children: [
  //       _buildTabs(),
  //       if (!isOngoingTab)
  //         Expanded(child: _buildPastChats(chatData))
  //       else
  //         Expanded(
  //           child: ListView(
  //             padding: const EdgeInsets.all(16),
  //             children: [
  //               _buildRequestedChats(chatData), // 🔹 요청된 커피챗
  //               _buildOngoingChats(chatData),
  //             ],
  //           ),
  //         ),
  //     ],
  //   );
  // }

  /// **📌 상단 탭 UI**
  Widget _buildTabs() {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () => setState(() => isOngoingTab = true),
            style: TextButton.styleFrom(
              backgroundColor: isOngoingTab ? Colors.black : Colors.transparent,
            ),
            child: Text(
              "진행중인 커피챗",
              style:
                  TextStyle(color: isOngoingTab ? Colors.white : Colors.black),
            ),
          ),
        ),
        Expanded(
          child: TextButton(
            onPressed: () => setState(() => isOngoingTab = false),
            style: TextButton.styleFrom(
              backgroundColor:
                  !isOngoingTab ? Colors.black : Colors.transparent,
            ),
            child: Text(
              "지난 커피챗",
              style:
                  TextStyle(color: !isOngoingTab ? Colors.white : Colors.black),
            ),
          ),
        ),
      ],
    );
  }

  /// **📌 요청된 커피챗 목록**
  Widget _buildRequestedChats(List<CoffeeChatRequestForm> pendingRequests) {
    if (pendingRequests.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "요청된 커피챗",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...pendingRequests.map(
          (request) => MentorCoffeeChatTile(
            menteeIdx: request.menteeIdx,
            duration: "요청 상태",
            date: request.fixSchedule.toIso8601String(),
            isConfirmed: false,
            onAcceptRequest: () {
              ref
                  .read(coffeeChatControllerProvider.notifier)
                  .acceptCoffeeChatRequest(request.idx ?? 0);
            },
            onTimeChange: () {},
          ),
        ),
      ],
    );
  }

  /// **📌 진행중인 커피챗 목록**
  Widget _buildOngoingChats(List<CoffeeChatDetail> ongoingChats) {
    if (ongoingChats.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        const Text(
          "진행 중 커피챗",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...ongoingChats.map(
          (coffeeChat) => MentorCoffeeChatTile(
            menteeIdx: coffeeChat.form?.menteeIdx ?? 0,
            duration: "${coffeeChat.form?.duration}분",
            date: coffeeChat.form?.fixSchedule.toIso8601String() ?? '',
            isConfirmed: true,
            onTimeChange: () {},
            onAcceptRequest: () {
              ref
                  .read(coffeeChatControllerProvider.notifier)
                  .acceptCoffeeChatRequest(coffeeChat.idx);
            },
          ),
        ),
      ],
    );
  }

  /// **📌 지난 커피챗 목록**
  Widget _buildPastChats(List<CoffeeChatDetail> pastChats) {
    if (pastChats.isEmpty) return const SizedBox();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: pastChats
          .map(
            (coffeeChat) => MentorCoffeeChatTile(
              menteeIdx: coffeeChat.form?.menteeIdx ?? 0,
              duration: "${coffeeChat.form?.duration}분",
              date: coffeeChat.form?.fixSchedule.toIso8601String() ?? '',
              isConfirmed: true,
              onTimeChange: () {},
              onAcceptRequest: () {
                ref
                    .read(coffeeChatControllerProvider.notifier)
                    .acceptCoffeeChatRequest(coffeeChat.form?.idx ?? 0);
              },
            ),
          )
          .toList(),
    );
  }
}
