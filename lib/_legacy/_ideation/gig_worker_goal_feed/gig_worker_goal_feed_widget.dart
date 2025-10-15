// import '/flutter_flow/flutter_flow_theme.dart';
// import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_legacy/_ideation/goal_tracker_board/goal_tracker_board_widget.dart';
import 'package:lms_app/_legacy/_ideation/skill_connect_community_hub/skill_connect_community_hub_widget.dart';
import 'package:lms_app/constants/app_constants.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:provider/provider.dart';
import 'gig_worker_goal_feed_model.dart';
import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';

export 'gig_worker_goal_feed_model.dart';

class GigWorkerGoalFeedWidget extends StatefulWidget {
  const GigWorkerGoalFeedWidget({Key? key}) : super(key: key);

  @override
  _GigWorkerGoalFeedWidgetState createState() =>
      _GigWorkerGoalFeedWidgetState();
}

class _GigWorkerGoalFeedWidgetState extends State<GigWorkerGoalFeedWidget> {
  late GigWorkerGoalFeedModel _model;

  final List<Map<String, dynamic>> goals = [
    {
      'title': '21번째 생일',
      'imageUrl':
          'https://plus.unsplash.com/premium_photo-1677221924410-0d27f4940396?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8JUVDJTgzJTlEJUVDJTlEJUJDfGVufDB8fDB8fHww',
      // 'https://images.unsplash.com/photo-1575132246077-e597d2f15549?w=800&h=800',
      'description': '가족과 친구들과 함께하는 완벽한 21번째 생일 파티를 계획 중입니다.',
      'daysLeft': 125,
      'category': '개인',
      'participants': ['사라', '마이크']
    },
    {
      'title': '휴가 계획',
      'imageUrl':
          'https://plus.unsplash.com/premium_photo-1661964304872-7b715cf38cd1?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8JUVEJTlDJUI0JUVBJUIwJTgwfGVufDB8fDB8fHww',
      // 'https://images.unsplash.com/photo-1483683804023-6ccdb62f86ef?w=800&h=800',
      'description': '가족과 함께 몰디브로 떠나는 편안한 휴가를 계획 중입니다.',
      'daysLeft': 60,
      'category': '여행',
      'participants': ['안나', '크리스']
    },
    {
      'title': '웹사이트 리디자인',
      'imageUrl':
          'https://plus.unsplash.com/premium_photo-1676998930828-cabd06cb61c5?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8JUVDJTlCJUI5JUVDJTgyJUFDJUVDJTlEJUI0JUVEJThBJUI4fGVufDB8fDB8fHww',
      // 'https://images.unsplash.com/photo-1581093588401-8f24898b9193?w=800&h=800',
      'description': '사용자 경험과 참여를 개선하기 위한 웹사이트 리디자인 작업을 진행 중입니다.',
      'daysLeft': 30,
      'category': '업무',
      'participants': ['알렉스', '니나']
    },
    {
      'title': '피트니스 도전',
      'imageUrl':
          'https://images.unsplash.com/photo-1662961154170-d2421e29f94b?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8JUVEJTk0JUJDJUVEJThBJUI4JUVCJThCJTg4JUVDJThBJUE0fGVufDB8fDB8fHww',
      // 'https://images.unsplash.com/photo-1518611012118-d5bc0b0e0f7d?w=800&h=800',
      'description': '30일 피트니스 도전에 참여하여 건강 목표를 달성하려고 합니다.',
      'daysLeft': 10,
      'category': '건강',
      'participants': ['마크', '리사']
    },
    {
      'title': '자선 행사',
      'imageUrl':
          'https://plus.unsplash.com/premium_photo-1683140538884-07fb31428ca6?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8JUVBJUI4JUIwJUVCJUI2JTgwfGVufDB8fDB8fHww',
      // 'https://images.unsplash.com/photo-1554475901-4538ddfbccc0?w=800&h=800',
      'description': '지역 교육 지원을 위한 자선 행사를 조직하고 있습니다.',
      'daysLeft': 20,
      'category': '커뮤니티',
      'participants': ['엠마', '존']
    },
  ];

  List<Map<String, dynamic>> comments = [
    {
      'user': '홍길동',
      'comment': '좋은 글 감사합니다!',
      'timeAgo': '2시간 전',
      'replies': [
        {
          'user': '김영희',
          'comment': '저도 동의해요!',
          'timeAgo': '1시간 전',
        }
      ],
      'isAI': false,
      'showReplies': false,
    },
    {
      'user': '이철수',
      'comment': '이 내용 정말 유익하네요!',
      'timeAgo': '1일 전',
      'replies': [],
      'isAI': false,
      'showReplies': false,
    },
  ];

  late OpenAI openAI;

  // OpenAI 초기화
  void _initializeOpenAI() {
    openAI = OpenAI.instance.build(
      token: kToken,
      // "your-api-key", // 여기에 OpenAI API 키를 입력하세요
      baseOption: HttpSetup(receiveTimeout: const Duration(seconds: 15)),
      enableLog: true,
    );
  }

  void showCommentsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(builder: (context, setState) {
          return Container(
            height: MediaQuery.of(context).size.height * 0.7,
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '댓글',
                  style: FlutterFlowTheme.of(context).headlineSmall.override(
                        fontFamily: 'Inter Tight',
                        fontWeight: FontWeight.bold,
                      ),
                ),
                SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: comments.length,
                    itemBuilder: (context, index) {
                      final comment = comments[index];
                      return _buildCommentItem(
                          context, comment, index, setState);
                    },
                  ),
                ),
                _buildAICommentButton(context, setState),
                _buildCommentInputField(context, setState),
              ],
            ),
          );
        });
      },
    );
  }

// AI 댓글 버튼 추가
  Widget _buildAICommentButton(BuildContext context, Function setState) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: ElevatedButton.icon(
        onPressed: () => _generateAIComment(setState),
        icon: Icon(FontAwesomeIcons.robot, color: Colors.white),
        label: Text("AI로 댓글 만들기"),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 20.0),
        ),
      ),
    );
  }

// AI 댓글 생성 함수
  void _generateAIComment(Function setState) async {
    final aiPrompt = "이 게시물에 대해 동기부여할 수 있는 긍정적인 댓글을 작성해 주세요.";
    final request = ChatCompleteText(
      messages: [
        {"role": "system", "content": aiPrompt}
      ],
      maxToken: 200,
      model: Gpt4oMiniChatModel(),
    );

    try {
      final response = await openAI.onChatCompletion(request: request);
      final aiComment =
          response?.choices.first.message?.content ?? "응원합니다! 계속 노력하세요!";
      setState(() {
        comments.insert(0, {
          'user': 'AI 도우미 🤖',
          'comment': aiComment,
          'timeAgo': '방금 전',
          'isAI': true,
        });
      });
    } catch (error) {
      setState(() {
        comments.insert(0, {
          'user': 'AI 도우미 🤖',
          'comment': 'AI 댓글 생성에 실패했습니다. 다시 시도해 주세요.',
          'timeAgo': '방금 전',
          'isAI': true,
        });
      });
    }
  }

// 댓글 및 대댓글 아이템 UI
  Widget _buildCommentItem(BuildContext context, Map<String, dynamic> comment,
      int index, Function setState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            child: Text(comment['user'][0]),
          ),
          title: Row(
            children: [
              Text(comment['user'],
                  style: FlutterFlowTheme.of(context).bodyLarge),
              if (comment['isAI'] == true)
                Padding(
                  padding: const EdgeInsets.only(left: 5.0),
                  child: Icon(FontAwesomeIcons.robot,
                      size: 16, color: Colors.blue),
                ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(comment['comment']),
              Text(
                comment['timeAgo'],
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    comment['showReplies'] = !(comment['showReplies'] ?? false);
                  });
                },
                child: Text(
                  comment['showReplies'] == true ? '대댓글 숨기기' : '대댓글 보기',
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
        if (comment['showReplies'] == true)
          Padding(
            padding: const EdgeInsets.only(left: 50),
            child: Column(
              children: [
                ...?comment['replies']?.map<Widget>((reply) {
                      return ListTile(
                        leading: CircleAvatar(
                          radius: 18,
                          child: Text(reply['user'][0]),
                        ),
                        title: Text(reply['user']),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(reply['comment']),
                            Text(
                              reply['timeAgo'],
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                      );
                    }).toList() ??
                    [],
                _buildReplyInputField(context, index, setState),
              ],
            ),
          ),
      ],
    );
  }

// 댓글 입력 필드
  Widget _buildCommentInputField(BuildContext context, Function setState) {
    TextEditingController _commentController = TextEditingController();
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _commentController,
              decoration: InputDecoration(
                hintText: "댓글을 입력하세요...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.send, color: Colors.deepPurple),
            onPressed: () {
              if (_commentController.text.isNotEmpty) {
                setState(() {
                  comments.add({
                    'user': '나',
                    'comment': _commentController.text,
                    'timeAgo': '방금 전',
                    'replies': []
                  });
                  _commentController.clear();
                });
              }
            },
          ),
        ],
      ),
    );
  }

// 대댓글 입력 필드
  Widget _buildReplyInputField(
      BuildContext context, int commentIndex, Function setState) {
    TextEditingController _replyController = TextEditingController();
    return Padding(
      padding: const EdgeInsets.only(left: 10, top: 5),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _replyController,
              decoration: InputDecoration(
                hintText: "대댓글을 입력하세요...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.send, color: Colors.deepPurple),
            onPressed: () {
              if (_replyController.text.isNotEmpty) {
                setState(() {
                  comments[commentIndex]['replies']?.add({
                    'user': '나',
                    'comment': _replyController.text,
                    'timeAgo': '방금 전'
                  });
                  _replyController.clear();
                });
              }
            },
          ),
        ],
      ),
    );
  }

  // final List<Map<String, dynamic>> goals = [
  //   {
  //     'title': '21st Birthday',
  //     'imageUrl':
  //         'https://images.unsplash.com/photo-1575132246077-e597d2f15549?w=800&h=800',
  //     'description':
  //         'Planning the perfect celebration for my 21st birthday with friends and family.',
  //     'daysLeft': 125,
  //     'category': 'Personal',
  //     'participants': ['Sarah', 'Mike']
  //   },
  //   {
  //     'title': 'Vacation Planning',
  //     'imageUrl':
  //         'https://images.unsplash.com/photo-1483683804023-6ccdb62f86ef?w=800&h=800',
  //     'description':
  //         'Planning a relaxing vacation to the Maldives with my family.',
  //     'daysLeft': 60,
  //     'category': 'Travel',
  //     'participants': ['Anna', 'Chris']
  //   },
  //   {
  //     'title': 'Website Redesign',
  //     'imageUrl':
  //         'https://images.unsplash.com/photo-1581093588401-8f24898b9193?w=800&h=800',
  //     'description':
  //         'Redesigning the website to improve user experience and engagement.',
  //     'daysLeft': 30,
  //     'category': 'Work',
  //     'participants': ['Alex', 'Nina']
  //   },
  //   {
  //     'title': 'Fitness Challenge',
  //     'imageUrl':
  //         'https://images.unsplash.com/photo-1518611012118-d5bc0b0e0f7d?w=800&h=800',
  //     'description':
  //         'Joining a 30-day fitness challenge to achieve my health goals.',
  //     'daysLeft': 10,
  //     'category': 'Health',
  //     'participants': ['Mark', 'Lisa']
  //   },
  //   {
  //     'title': 'Charity Event',
  //     'imageUrl':
  //         'https://images.unsplash.com/photo-1554475901-4538ddfbccc0?w=800&h=800',
  //     'description':
  //         'Organizing a charity event to support local education initiatives.',
  //     'daysLeft': 20,
  //     'category': 'Community',
  //     'participants': ['Emma', 'John']
  //   },
  // ];

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GigWorkerGoalFeedModel());
    _initializeOpenAI();
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text('TimeStamp'),
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.search),
                iconSize: 24.0,
                color: FlutterFlowTheme.of(context).primaryText,
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.settings),
                iconSize: 24.0,
                color: FlutterFlowTheme.of(context).primaryText,
              ),
            ],
            bottom: TabBar(tabs: [
              Tab(
                  text: 'Goals',
                  icon: Icon(
                    FontAwesomeIcons.tasks,
                    // Icons.task,
                  )),
              Tab(
                  text: 'Community',
                  icon: Icon(
                    FontAwesomeIcons.users,
                    // Icons.shopping_cart,
                  )),
            ]),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              showBarModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return GoalTrackerBoardWidget();
                    // Container(
                    //   color: FlutterFlowTheme.of(context).primaryBackground,
                    //   child: Center(
                    //     child: Text(
                    //       'Add New Goal',
                    //       style: FlutterFlowTheme.of(context).headlineSmall.override(
                    //             fontFamily: 'Inter Tight',
                    //             color: FlutterFlowTheme.of(context).primary,
                    //           ),
                    //     ),
                    //   ),
                    // );
                  });
            },
            child: Icon(Icons.add),
          ),
          body: TabBarView(children: [
            ListView.builder(
              padding: EdgeInsets.all(16.0),
              itemCount: goals.length,
              itemBuilder: (context, index) {
                return buildGoalCard(context, goals[index], index);
              },
            ),
            SkillConnectCommunityHubWidget()
          ]),
        ));
  }

  // 목표 카드 빌드
  Widget buildGoalCard(
      BuildContext context, Map<String, dynamic> goal, int index) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: Color(0x1A000000),
              offset: Offset(0.0, 2.0),
            )
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(
                  context, goal['title'], goal['daysLeft'], goal['category']),
              buildImage(context, goal['imageUrl']),
              buildDescription(context, goal['description']),
              buildParticipants(context, goal['participants']),
              buildProgressBar(context, (index + 1) * 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.comment, color: Colors.deepPurple),
                    onPressed: () => showCommentsBottomSheet(context),
                  ),
                  Text('${comments.length} 개의 댓글',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            ].divide(SizedBox(height: 12.0)),
          ),
        ),
      ),
    );
  }

  // 진행 퍼센트 바 섹션
  Widget buildProgressBar(BuildContext context, int percent) {
    double progress = percent / 100.0;
    // 0.6; // 예시로 60% 진행
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Progress: ${(progress * 100).toInt()}%',
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Inter',
                color: FlutterFlowTheme.of(context).secondaryText,
              ),
        ),
        SizedBox(height: 8.0),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          color: FlutterFlowTheme.of(context).primary,
          minHeight: 8.0,
        ),
      ],
    );
  }

  // 헤더 섹션
  Widget buildHeader(
      BuildContext context, String title, int daysLeft, String category) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: FlutterFlowTheme.of(context).headlineSmall.override(
                fontFamily: 'Inter Tight',
                letterSpacing: 0.0,
              ),
        ),
        Text(
          '$daysLeft days left',
          style: FlutterFlowTheme.of(context).bodySmall.override(
                fontFamily: 'Inter',
                color: FlutterFlowTheme.of(context).secondaryText,
              ),
        ),
      ],
    );
  }

  // 이미지 섹션
  Widget buildImage(BuildContext context, String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.0),
      child: Image.network(
        imageUrl,
        width: double.infinity,
        height: 200.0,
        fit: BoxFit.cover,
      ),
    );
  }

  // 설명 섹션
  Widget buildDescription(BuildContext context, String description) {
    return Text(
      description,
      style: FlutterFlowTheme.of(context).bodyMedium.override(
            fontFamily: 'Inter',
          ),
    );
  }

  // 참여자 섹션
  Widget buildParticipants(BuildContext context, List<String> participants) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: participants
              .map((participant) => Padding(
                    padding: EdgeInsets.only(right: 8.0),
                    child: CircleAvatar(
                      radius: 16.0,
                      child: Text(participant[0]),
                    ),
                  ))
              .toList(),
        ),
        Text(
          '${participants.join(', ')}',
          style: FlutterFlowTheme.of(context).labelMedium.override(
                fontFamily: 'Inter',
                color: FlutterFlowTheme.of(context).secondaryText,
              ),
        ),
      ],
    );
  }
}

// class GigWorkerGoalFeedWidget extends StatefulWidget {
//   const GigWorkerGoalFeedWidget({Key? key}) : super(key: key);

//   @override
//   _GigWorkerGoalFeedWidgetState createState() =>
//       _GigWorkerGoalFeedWidgetState();
// }

// class _GigWorkerGoalFeedWidgetState extends State<GigWorkerGoalFeedWidget> {
//   late GigWorkerGoalFeedModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => GigWorkerGoalFeedModel());
//   }

//   @override
//   void dispose() {
//     _model.maybeDispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('TimeStamp'),
//         actions: [
//           IconButton(
//             onPressed: () {},
//             icon: Icon(Icons.search),
//             iconSize: 24.0,
//             color: FlutterFlowTheme.of(context).primaryText,
//           ),
//           IconButton(
//             onPressed: () {},
//             icon: Icon(Icons.settings),
//             iconSize: 24.0,
//             color: FlutterFlowTheme.of(context).primaryText,
//           ),
//         ],
//       ),
//       body: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: FlutterFlowTheme.of(context).secondaryBackground,
//           boxShadow: [
//             BoxShadow(
//               blurRadius: 4.0,
//               color: Color(0x1A000000),
//               offset: Offset(0.0, 2.0),
//             )
//           ],
//           borderRadius: BorderRadius.circular(12.0),
//         ),
//         child: Padding(
//           padding: EdgeInsets.all(16.0),
//           child: buildBody(context), // 분리된 buildBody 함수 호출
//         ),
//       ),
//     );
//   }

//   // 바디 위젯을 별도 함수로 분리
//   Widget buildBody(BuildContext context) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         buildHeader(context), // 헤더 섹션
//         buildImageSection(context), // 이미지 섹션
//         buildDescriptionSection(context), // 목표 설명 섹션
//         buildParticipantsSection(context), // 참여자 섹션
//       ].divide(SizedBox(height: 12.0)), // 섹션 간 간격
//     );
//   }

//   // 헤더 섹션
//   Widget buildHeader(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             '21st Birthday',
//             style: FlutterFlowTheme.of(context).headlineSmall.override(
//                   fontFamily: 'Inter Tight',
//                   letterSpacing: 0.0,
//                 ),
//           ),
//           Icon(
//             Icons.more_vert,
//             color: FlutterFlowTheme.of(context).primaryText,
//             size: 24.0,
//           ),
//         ].divide(SizedBox(width: 8.0)),
//       ),
//     );
//   }

//   // 이미지 섹션
//   Widget buildImageSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(8.0),
//         child: Image.network(
//           'https://images.unsplash.com/photo-1575132246077-e597d2f15549?w=800&h=800',
//           width: double.infinity,
//           height: 200.0,
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }

//   // 목표 설명 섹션
//   Widget buildDescriptionSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(4.0, 8.0, 4.0, 8.0),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).accent1,
//                     borderRadius: BorderRadius.circular(16.0),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Text(
//                       'Personal',
//                       style: FlutterFlowTheme.of(context).labelSmall.override(
//                             fontFamily: 'Inter',
//                             color: FlutterFlowTheme.of(context).primary,
//                           ),
//                     ),
//                   ),
//                 ),
//               ),
//               Text(
//                 '125 days left',
//                 style: FlutterFlowTheme.of(context).bodySmall.override(
//                       fontFamily: 'Inter',
//                       color: FlutterFlowTheme.of(context).secondaryText,
//                     ),
//               ),
//             ].divide(SizedBox(width: 8.0)),
//           ),
//           Text(
//             'Planning the perfect celebration for my 21st birthday with friends and family',
//             style: FlutterFlowTheme.of(context).bodyMedium.override(
//                   fontFamily: 'Inter',
//                 ),
//           ),
//         ].divide(SizedBox(height: 8.0)),
//       ),
//     );
//   }

//   // 참여자 섹션
//   Widget buildParticipantsSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8.0),
//           border: Border.all(
//             color: FlutterFlowTheme.of(context).alternate,
//             width: 1.0,
//           ),
//         ),
//         child: Padding(
//           padding: EdgeInsets.all(8.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   buildParticipantAvatar(
//                       'https://images.unsplash.com/photo-1724435811349-32d27f4d5806?w=800&h=800'),
//                   buildParticipantAvatar(
//                       'https://images.unsplash.com/photo-1594751624809-43b85b49e82f?w=800&h=800'),
//                 ].divide(SizedBox(width: 8.0)),
//               ),
//               Text(
//                 'Sarah, Mike & 3 others',
//                 style: FlutterFlowTheme.of(context).labelMedium.override(
//                       fontFamily: 'Inter',
//                       color: FlutterFlowTheme.of(context).secondaryText,
//                     ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // 참여자 아바타 빌드
//   Widget buildParticipantAvatar(String imageUrl) {
//     return Container(
//       width: 32.0,
//       height: 32.0,
//       decoration: BoxDecoration(
//         color: FlutterFlowTheme.of(context).accent2,
//         borderRadius: BorderRadius.circular(16.0),
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(16.0),
//         child: Image.network(
//           imageUrl,
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }
// }

// class GigWorkerGoalFeedWidget extends StatefulWidget {
//   /// 1. **헤더**: 화면 상단에는 앱 로고와 "TimeStamp"라는 타이틀이 위치하며, 검색 및 설정 아이콘이 포함되어 있습니다.
//   ///
//   ///
//   /// 2. **중앙 아이콘**: 시계를 형상화한 감각적인 아이콘이 배치되어 화면의 중심을 잡아줍니다.
//   ///
//   /// 3. **목표 카드 레이아웃**: 각 목표(예: "21st Birthday", "Vacation")는 카드 형태로 디자인되어, 제목,
//   /// 카테고리, 설명, 그리고 날짜가 표시됩니다.
//   ///
//   /// 4. **이미지 포함**: 목표와 관련된 사진이 카드 상단에 배치되어 시각적인 정보를 제공합니다.
//   ///
//   /// 5. **세부 설명**: 목표 설명 아래에는 간단한 텍스트로 목표의 내용을 요약하여 보여줍니다.
//   ///
//   /// 6. **참여자 정보**: 카드 하단에는 목표와 관련된 사람들의 정보(예: 가족 구성원 이름)가 아이콘과 함께 표시됩니다.
//   ///
//   /// 7. **추가 버튼**: 화면 우측 하단에 '+' 버튼이 있어 새로운 목표를 쉽게 추가할 수 있습니다.
//   ///
//   /// 8. **전체적인 톤**: 따뜻한 색조의 배경과 직관적인 구성으로 긱워커가 목표를 관리하고 추억을 기록할 수 있도록 돕는 UI입니다.
//   const GigWorkerGoalFeedWidget({super.key});

//   @override
//   State<GigWorkerGoalFeedWidget> createState() =>
//       _GigWorkerGoalFeedWidgetState();
// }

// class _GigWorkerGoalFeedWidgetState extends State<GigWorkerGoalFeedWidget> {
//   late GigWorkerGoalFeedModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => GigWorkerGoalFeedModel());
//   }

//   @override
//   void dispose() {
//     _model.maybeDispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: FlutterFlowTheme.of(context).secondaryBackground,
//         boxShadow: [
//           BoxShadow(
//             blurRadius: 4.0,
//             color: Color(0x1A000000),
//             offset: Offset(
//               0.0,
//               2.0,
//             ),
//             spreadRadius: 0.0,
//           )
//         ],
//         borderRadius: BorderRadius.circular(12.0),
//       ),
//       child: Padding(
//         padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Padding(
//               padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//               child: Row(
//                 mainAxisSize: MainAxisSize.max,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     '21st Birthday',
//                     style: FlutterFlowTheme.of(context).headlineSmall.override(
//                           fontFamily: 'Inter Tight',
//                           letterSpacing: 0.0,
//                         ),
//                   ),
//                   Icon(
//                     Icons.more_vert,
//                     color: FlutterFlowTheme.of(context).primaryText,
//                     size: 24.0,
//                   ),
//                 ].divide(SizedBox(width: 8.0)),
//               ),
//             ),
//             Padding(
//               padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(8.0),
//                 child: Image.network(
//                   'https://images.unsplash.com/photo-1575132246077-e597d2f15549?w=800&h=800',
//                   width: double.infinity,
//                   height: 200.0,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisSize: MainAxisSize.max,
//                     children: [
//                       Padding(
//                         padding:
//                             EdgeInsetsDirectional.fromSTEB(4.0, 8.0, 4.0, 8.0),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: FlutterFlowTheme.of(context).accent1,
//                             borderRadius: BorderRadius.circular(16.0),
//                           ),
//                           child: Padding(
//                             padding: EdgeInsets.all(8.0),
//                             child: Text(
//                               'Personal',
//                               style: FlutterFlowTheme.of(context)
//                                   .labelSmall
//                                   .override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).primary,
//                                     letterSpacing: 0.0,
//                                   ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         '125 days left',
//                         style: FlutterFlowTheme.of(context).bodySmall.override(
//                               fontFamily: 'Inter',
//                               color: FlutterFlowTheme.of(context).secondaryText,
//                               letterSpacing: 0.0,
//                             ),
//                       ),
//                     ].divide(SizedBox(width: 8.0)),
//                   ),
//                   Text(
//                     'Planning the perfect celebration for my 21st birthday with friends and family',
//                     style: FlutterFlowTheme.of(context).bodyMedium.override(
//                           fontFamily: 'Inter',
//                           letterSpacing: 0.0,
//                         ),
//                   ),
//                 ].divide(SizedBox(height: 8.0)),
//               ),
//             ),
//             Padding(
//               padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//               child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8.0),
//                   border: Border.all(
//                     color: FlutterFlowTheme.of(context).alternate,
//                     width: 1.0,
//                   ),
//                 ),
//                 child: Padding(
//                   padding: EdgeInsetsDirectional.fromSTEB(8.0, 8.0, 8.0, 8.0),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.max,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         mainAxisSize: MainAxisSize.max,
//                         children: [
//                           Container(
//                             width: 32.0,
//                             height: 32.0,
//                             decoration: BoxDecoration(
//                               color: FlutterFlowTheme.of(context).accent2,
//                               borderRadius: BorderRadius.circular(16.0),
//                             ),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(16.0),
//                               child: Image.network(
//                                 'https://images.unsplash.com/photo-1724435811349-32d27f4d5806?w=800&h=800',
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                           Container(
//                             width: 32.0,
//                             height: 32.0,
//                             decoration: BoxDecoration(
//                               color: FlutterFlowTheme.of(context).accent2,
//                               borderRadius: BorderRadius.circular(16.0),
//                             ),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(16.0),
//                               child: Image.network(
//                                 'https://images.unsplash.com/photo-1594751624809-43b85b49e82f?w=800&h=800',
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ].divide(SizedBox(width: 8.0)),
//                       ),
//                       Text(
//                         'Sarah, Mike & 3 others',
//                         style: FlutterFlowTheme.of(context)
//                             .labelMedium
//                             .override(
//                               fontFamily: 'Inter',
//                               color: FlutterFlowTheme.of(context).secondaryText,
//                               letterSpacing: 0.0,
//                             ),
//                       ),
//                     ].divide(SizedBox(width: 8.0)),
//                   ),
//                 ),
//               ),
//             ),
//           ].divide(SizedBox(height: 12.0)),
//         ),
//       ),
//     );
//   }
// }
