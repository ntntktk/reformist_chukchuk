// import '/flutter_flow/flutter_flow_theme.dart';
// import '/flutter_flow/flutter_flow_util.dart';
// import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_theme.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_util.dart';
import 'package:lms_app/_flutterflow/flutter_flow/flutter_flow_widgets.dart';
import 'package:provider/provider.dart';
import 'skill_connect_community_hub_model.dart';
export 'skill_connect_community_hub_model.dart';

class SkillConnectCommunityHubWidget extends StatefulWidget {
  const SkillConnectCommunityHubWidget({super.key});

  @override
  State<SkillConnectCommunityHubWidget> createState() =>
      _SkillConnectCommunityHubWidgetState();
}

class _SkillConnectCommunityHubWidgetState
    extends State<SkillConnectCommunityHubWidget> {
  late SkillConnectCommunityHubModel _model;

  final List<Map<String, dynamic>> questions = [
    {
      'author': '김민지',
      'time': '3시간 전',
      'profileImage':
          'https://images.unsplash.com/photo-1529092419721-e78fb7bddfb2?w=500&h=500',
      'questionTitle': '엑셀 피벗테이블 사용법 질문',
      'questionDescription':
          '피벗테이블로 데이터를 분석하려고 하는데 기본적인 사용법을 잘 모르겠어요. 영상을 봐도 이해가 잘 안되네요.',
      'tags': ['#엑셀', '#데이터분석', '#피벗테이블'],
      'comments': [
        {
          'author': '이영희',
          'profileImage':
              'https://images.unsplash.com/photo-1536456364204-85a9b0676106?w=500&h=500',
          'comment': '피벗테이블 기초 강의 링크 공유드립니다. 처음 시작하시는 분들께 도움 될 거예요!',
        },
      ],
    },
    // 다른 4개 항목 추가
    {
      'author': '박철수',
      'time': '5시간 전',
      'profileImage':
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500&h=500',
      'questionTitle': '데이터 정리 방법',
      'questionDescription': '대량 데이터를 효율적으로 정리할 방법을 알고 싶습니다.',
      'tags': ['#데이터관리', '#엑셀'],
      'comments': [
        {
          'author': '최수민',
          'profileImage':
              'https://images.unsplash.com/photo-1607746882042-944635dfe10e?w=500&h=500',
          'comment': 'VLOOKUP 함수 사용을 추천합니다.',
        },
      ],
    },
    {
      'author': '이지원',
      'time': '2시간 전',
      'profileImage':
          'https://images.unsplash.com/photo-1554151228-14d9def656e4?w=500&h=500',
      'questionTitle': 'PPT 디자인 팁',
      'questionDescription': '효율적인 프레젠테이션 디자인 팁이 궁금합니다.',
      'tags': ['#PPT', '#디자인'],
      'comments': [
        {
          'author': '한지우',
          'profileImage':
              'https://images.unsplash.com/photo-1544723795-3fb6469f5b39?w=500&h=500',
          'comment': '슬라이드 간 통일성을 유지하는 것이 중요합니다.',
        },
      ],
    },
    {
      'author': '송유나',
      'time': '1시간 전',
      'profileImage':
          'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d?w=500&h=500',
      'questionTitle': 'Git 기본 사용법',
      'questionDescription': '버전 관리를 위해 Git 사용법을 배우고 싶습니다.',
      'tags': ['#Git', '#버전관리'],
      'comments': [
        {
          'author': '김영준',
          'profileImage':
              'https://images.unsplash.com/photo-1544723795-3fb6469f5b39?w=500&h=500',
          'comment': 'Git 공식 문서를 참고하면 도움이 될 것입니다.',
        },
      ],
    },
    {
      'author': '최유리',
      'time': '6시간 전',
      'profileImage':
          'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d?w=500&h=500',
      'questionTitle': 'Python으로 데이터 분석 시작하기',
      'questionDescription': 'Python으로 데이터를 분석하려고 하는데 어디서 시작해야 할지 모르겠어요.',
      'tags': ['#Python', '#데이터분석', '#초보'],
      'comments': [
        {
          'author': '박지민',
          'profileImage':
              'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&h=500',
          'comment': 'Pandas와 Matplotlib를 먼저 배우는 것이 좋습니다.',
        },
      ],
    },
  ];

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SkillConnectCommunityHubModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('Skill Connect Community Hub'),
      //   actions: [
      //     IconButton(
      //       onPressed: () {},
      //       icon: Icon(Icons.search),
      //       iconSize: 24.0,
      //       color: FlutterFlowTheme.of(context).primaryText,
      //     ),
      //     IconButton(
      //       onPressed: () {},
      //       icon: Icon(Icons.settings),
      //       iconSize: 24.0,
      //       color: FlutterFlowTheme.of(context).primaryText,
      //     ),
      //   ],
      // ),
      body: Column(
        children: [
          ExpansionTile(
              title: Text(
                "${DateFormat().format(DateTime.now())} 다이어리",
                // '어제 했어야 할 일',
              ),
              children: [
                Padding(
                    padding: EdgeInsets.all(16.0),
                    child: buildTaskSections(context)),
              ]),
          Expanded(
              child: ListView.builder(
            padding: EdgeInsets.all(16.0),
            itemCount: questions.length,
            itemBuilder: (context, index) {
              return buildQuestionCard(context, questions[index]);
            },
          ))
        ],
      ),
    );
  }

  Widget buildTaskSections(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildTaskSection(
            context,
            title: "어제 했어야 할 일",
            hashtags: ['#미뤄진작업', '#긴급', '#우선순위'],
          ),
          SizedBox(width: 16.0), // 섹션 간 간격
          buildTaskSection(
            context,
            title: "오늘 해야 할 일",
            hashtags: ['#중요', '#데드라인', '#목표달성'],
          ),
        ],
      ),
    );
  }

  Widget buildTaskSection(
    BuildContext context, {
    required String title,
    required List<String> hashtags,
  }) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x1A000000),
            offset: Offset(0.0, 2.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 제목
          Text(
            title,
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                ),
          ),
          SizedBox(height: 12.0),
          // 해시태그 목록
          Wrap(
            spacing: 8.0, // 태그 간 간격
            runSpacing: 4.0,
            children:
                hashtags.map((tag) => buildHashtagChip(context, tag)).toList(),
          ),
        ],
      ),
    );
  }

  Widget buildHashtagChip(BuildContext context, String hashtag) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).primary,
          width: 1.0,
        ),
      ),
      child: Text(
        hashtag,
        style: FlutterFlowTheme.of(context).bodyMedium.override(
              fontFamily: 'Inter',
              color: FlutterFlowTheme.of(context).primary,
            ),
      ),
    );
  }

  Widget buildQuestionCard(
      BuildContext context, Map<String, dynamic> question) {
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
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildHeaderSection(context, question['author'],
                      question['time'], question['profileImage']),
                  buildQuestionSection(context, question['questionTitle'],
                      question['questionDescription']),
                  buildTagsSection(context, question['tags']),
                  buildDivider(context),
                  buildCommentSection(context, question['comments']),
                ].divide(SizedBox(height: 12.0)),
              ),
            ),
            // 핀잇 아이콘 추가
            Positioned(
              bottom: 8.0,
              // top: 8.0,
              right: 8.0,
              child: IconButton(
                icon: Icon(Icons.push_pin),
                color: Colors.redAccent, // 눈에 띄는 색상
                iconSize: 24.0,
                onPressed: () {
                  _showPinDialog(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPinDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("핀잇"),
          content: Text("이 게시물을 핀잇할까요?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // 다이얼로그 닫기
              },
              child: Text("취소"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // 다이얼로그 닫기
                _pinItem(context);
              },
              child: Text("확인"),
            ),
          ],
        );
      },
    );
  }

  void _pinItem(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("게시물이 핀잇되었습니다."),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // Widget buildQuestionCard(
  //     BuildContext context, Map<String, dynamic> question) {
  //   return Padding(
  //     padding: EdgeInsets.symmetric(vertical: 8.0),
  //     child: Container(
  //       decoration: BoxDecoration(
  //         color: FlutterFlowTheme.of(context).secondaryBackground,
  //         borderRadius: BorderRadius.circular(12.0),
  //         boxShadow: [
  //           BoxShadow(
  //             blurRadius: 4.0,
  //             color: Color(0x1A000000),
  //             offset: Offset(0.0, 2.0),
  //           )
  //         ],
  //       ),
  //       child: Padding(
  //         padding: EdgeInsets.all(16.0),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             buildHeaderSection(context, question['author'], question['time'],
  //                 question['profileImage']),
  //             buildQuestionSection(context, question['questionTitle'],
  //                 question['questionDescription']),
  //             buildTagsSection(context, question['tags']),
  //             buildDivider(context),
  //             buildCommentSection(context, question['comments']),
  //           ].divide(SizedBox(height: 12.0)),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget buildHeaderSection(
      BuildContext context, String author, String time, String profileImage) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20.0,
              backgroundImage: NetworkImage(profileImage),
            ),
            SizedBox(width: 8.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  author,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  time,
                  style: FlutterFlowTheme.of(context).labelSmall.override(
                        fontFamily: 'Inter',
                        color: FlutterFlowTheme.of(context).secondaryText,
                      ),
                ),
              ],
            ),
          ],
        ),
        FFButtonWidget(
          onPressed: () {
            print('도움 요청');
          },
          text: '도움 요청',
          options: FFButtonOptions(
            height: 36.0,
            padding: EdgeInsets.all(8.0),
            color: FlutterFlowTheme.of(context).primary,
            textStyle: FlutterFlowTheme.of(context).labelMedium.override(
                  fontFamily: 'Inter',
                  color: Colors.white,
                ),
            borderRadius: BorderRadius.circular(18.0),
          ),
        ),
      ],
    );
  }

  Widget buildQuestionSection(
      BuildContext context, String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: FlutterFlowTheme.of(context).titleMedium.override(
                fontFamily: 'Inter Tight',
              ),
        ),
        Text(
          description,
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Inter',
                color: FlutterFlowTheme.of(context).secondaryText,
              ),
        ),
      ].divide(SizedBox(height: 8.0)),
    );
  }

  Widget buildTagsSection(BuildContext context, List<String> tags) {
    return Wrap(
      spacing: 8.0,
      children: tags
          .map((tag) => Chip(
                label: Text(
                  tag,
                  style: FlutterFlowTheme.of(context).labelMedium.override(
                        fontFamily: 'Inter',
                        color: FlutterFlowTheme.of(context).primary,
                      ),
                ),
              ))
          .toList(),
    );
  }

  Widget buildDivider(BuildContext context) {
    return Divider(
      thickness: 1.0,
      color: FlutterFlowTheme.of(context).secondaryBackground,
    );
  }

  Widget buildCommentSection(
      BuildContext context, List<Map<String, String>> comments) {
    return Column(
      children: comments
          .map((comment) => Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16.0,
                      backgroundImage:
                          NetworkImage(comment['profileImage'] ?? ''),
                    ),
                    SizedBox(width: 8.0),
                    Expanded(
                      child: Text(
                        comment['comment'] ?? '',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'Inter',
                            ),
                      ),
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

// class SkillConnectCommunityHubWidget extends StatefulWidget {
//   const SkillConnectCommunityHubWidget({super.key});

//   @override
//   State<SkillConnectCommunityHubWidget> createState() =>
//       _SkillConnectCommunityHubWidgetState();
// }

// class _SkillConnectCommunityHubWidgetState
//     extends State<SkillConnectCommunityHubWidget> {
//   late SkillConnectCommunityHubModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => SkillConnectCommunityHubModel());
//   }

//   @override
//   void dispose() {
//     _model.maybeDispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//       child: buildBody(context), // 분리된 buildBody 함수 호출
//     );
//   }

//   /// 전체 바디 구성
//   Widget buildBody(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: FlutterFlowTheme.of(context).secondaryBackground,
//         borderRadius: BorderRadius.circular(12.0),
//         border: Border.all(
//           color: FlutterFlowTheme.of(context).alternate,
//           width: 1.0,
//         ),
//       ),
//       child: Padding(
//         padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             buildHeaderSection(context), // 헤더 섹션
//             buildQuestionSection(context), // 질문 섹션
//             buildTagsSection(context), // 태그 섹션
//             buildDivider(context), // 구분선
//             buildCommentSection(context), // 댓글 섹션
//           ].divide(SizedBox(height: 12.0)),
//         ),
//       ),
//     );
//   }

//   /// 헤더 섹션
//   Widget buildHeaderSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//       child: Row(
//         mainAxisSize: MainAxisSize.max,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             mainAxisSize: MainAxisSize.max,
//             children: [
//               // 프로필 이미지
//               Container(
//                 width: 40.0,
//                 height: 40.0,
//                 decoration: BoxDecoration(
//                   color: FlutterFlowTheme.of(context).accent2,
//                   borderRadius: BorderRadius.circular(20.0),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(20.0),
//                   child: Image.network(
//                     'https://images.unsplash.com/photo-1529092419721-e78fb7bddfb2?w=500&h=500',
//                     width: 40.0,
//                     height: 40.0,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               // 사용자 정보
//               Column(
//                 mainAxisSize: MainAxisSize.max,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     '김민지',
//                     style: FlutterFlowTheme.of(context).bodyMedium.override(
//                           fontFamily: 'Inter',
//                           fontWeight: FontWeight.w600,
//                         ),
//                   ),
//                   Text(
//                     '3시간 전',
//                     style: FlutterFlowTheme.of(context).labelSmall.override(
//                           fontFamily: 'Inter',
//                           color: FlutterFlowTheme.of(context).secondaryText,
//                         ),
//                   ),
//                 ],
//               ),
//             ].divide(SizedBox(width: 8.0)),
//           ),
//           // 도움 요청 버튼
//           FFButtonWidget(
//             onPressed: () {
//               print('Button pressed ...');
//             },
//             text: '도움 요청',
//             options: FFButtonOptions(
//               width: 100.0,
//               height: 36.0,
//               padding: EdgeInsets.all(8.0),
//               color: FlutterFlowTheme.of(context).primary,
//               textStyle: FlutterFlowTheme.of(context).labelMedium.override(
//                     fontFamily: 'Inter',
//                     color: FlutterFlowTheme.of(context).info,
//                   ),
//               borderRadius: BorderRadius.circular(18.0),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// 질문 섹션
//   Widget buildQuestionSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//       child: Column(
//         mainAxisSize: MainAxisSize.max,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             '엑셀 피벗테이블 사용법 질문',
//             style: FlutterFlowTheme.of(context).titleMedium.override(
//                   fontFamily: 'Inter Tight',
//                 ),
//           ),
//           Text(
//             '피벗테이블로 데이터를 분석하려고 하는데 기본적인 사용법을 잘 모르겠어요. 영상을 봐도 이해가 잘 안되네요.',
//             style: FlutterFlowTheme.of(context).bodyMedium.override(
//                   fontFamily: 'Inter',
//                   color: FlutterFlowTheme.of(context).secondaryText,
//                 ),
//           ),
//         ].divide(SizedBox(height: 8.0)),
//       ),
//     );
//   }

//   /// 태그 섹션
//   Widget buildTagsSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//       child: Container(
//         decoration: BoxDecoration(
//           color: FlutterFlowTheme.of(context).primaryBackground,
//           borderRadius: BorderRadius.circular(8.0),
//         ),
//         child: Padding(
//           padding: EdgeInsets.all(12.0),
//           child: Row(
//             mainAxisSize: MainAxisSize.max,
//             children: [
//               Text(
//                 '#엑셀',
//                 style: FlutterFlowTheme.of(context).labelMedium.override(
//                       fontFamily: 'Inter',
//                       color: FlutterFlowTheme.of(context).primary,
//                     ),
//               ),
//               Text(
//                 '#데이터분석',
//                 style: FlutterFlowTheme.of(context).labelMedium.override(
//                       fontFamily: 'Inter',
//                       color: FlutterFlowTheme.of(context).primary,
//                     ),
//               ),
//               Text(
//                 '#피벗테이블',
//                 style: FlutterFlowTheme.of(context).labelMedium.override(
//                       fontFamily: 'Inter',
//                       color: FlutterFlowTheme.of(context).primary,
//                     ),
//               ),
//             ].divide(SizedBox(width: 8.0)),
//           ),
//         ),
//       ),
//     );
//   }

//   /// 구분선
//   Widget buildDivider(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//       child: Divider(
//         thickness: 1.0,
//         color: FlutterFlowTheme.of(context).secondaryBackground,
//       ),
//     );
//   }

//   /// 댓글 섹션
//   Widget buildCommentSection(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//       child: Column(
//         mainAxisSize: MainAxisSize.max,
//         children: [
//           Padding(
//             padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//             child: Row(
//               mainAxisSize: MainAxisSize.max,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   '댓글 5개',
//                   style: FlutterFlowTheme.of(context).labelMedium.override(
//                         fontFamily: 'Inter',
//                       ),
//                 ),
//                 Icon(
//                   Icons.chat_bubble_outline,
//                   color: FlutterFlowTheme.of(context).secondaryText,
//                   size: 20.0,
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: FlutterFlowTheme.of(context).primaryBackground,
//                 borderRadius: BorderRadius.circular(8.0),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(16.0),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.max,
//                   children: [
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Container(
//                           width: 32.0,
//                           height: 32.0,
//                           decoration: BoxDecoration(
//                             color: FlutterFlowTheme.of(context).accent2,
//                             borderRadius: BorderRadius.circular(16.0),
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(16.0),
//                             child: Image.network(
//                               'https://images.unsplash.com/photo-1536456364204-85a9b0676106?w=500&h=500',
//                               width: 32.0,
//                               height: 32.0,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                         Text(
//                           '이영희',
//                           style:
//                               FlutterFlowTheme.of(context).bodyMedium.override(
//                                     fontFamily: 'Inter',
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                         ),
//                       ].divide(SizedBox(width: 8.0)),
//                     ),
//                     Text(
//                       '피벗테이블 기초 강의 링크 공유드립니다. 처음 시작하시는 분들께 도움 될 거예요!',
//                       style: FlutterFlowTheme.of(context).bodyMedium.override(
//                             fontFamily: 'Inter',
//                           ),
//                     ),
//                   ].divide(SizedBox(height: 8.0)),
//                 ),
//               ),
//             ),
//           ),
//         ].divide(SizedBox(height: 12.0)),
//       ),
//     );
//   }
// }

// class SkillConnectCommunityHubWidget extends StatefulWidget {
//   /// 1. **요청 페이지**: 사용자가 문제를 공유하고 댓글을 통해 간단한 해결책을 얻거나, 해결되지 않을 경우 셀핑 요청으로 연결.
//   ///
//   /// 2. **다짐 게시판**: 전날 해결하지 못한 문제와 오늘 해결할 문제를 기록하고, 추천 태그로 관련 도움을 받을 수 있는 공간.
//   ///
//   /// 3. **댓글 기능**: 커뮤니티 내에서 사용자가 서로 팁과 노하우를 공유하며 상호작용.
//   ///
//   /// 4. **핀잇 기능**: 관심 있는 재능을 저장하고, 재능별 메모와 카테고리 관리 가능.
//   ///
//   /// 5. **핀보드 인터페이스**: Pinterest 스타일의 카드형 레이아웃으로 핀잇한 재능들을 한눈에 확인.
//   ///
//   /// 6. **오늘의 추천**: 핀잇 데이터와 커뮤니티 활동을 분석해 개인화된 재능 및 태그를 추천.
//   ///
//   /// 7. **실시간 분석 대시보드**: 커뮤니티 내 활동 데이터를 기반으로 사용자의 관심사와 참여도를 시각적으로 표시.
//   ///
//   /// 8. **셀핑 요청 연결**: 댓글로 해결되지 않는 문제를 전문가에게 바로 연결, 과금 동의 절차 포함.
//   const SkillConnectCommunityHubWidget({super.key});

//   @override
//   State<SkillConnectCommunityHubWidget> createState() =>
//       _SkillConnectCommunityHubWidgetState();
// }

// class _SkillConnectCommunityHubWidgetState
//     extends State<SkillConnectCommunityHubWidget> {
//   late SkillConnectCommunityHubModel _model;

//   @override
//   void setState(VoidCallback callback) {
//     super.setState(callback);
//     _model.onUpdate();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => SkillConnectCommunityHubModel());
//   }

//   @override
//   void dispose() {
//     _model.maybeDispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//       child: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: FlutterFlowTheme.of(context).secondaryBackground,
//           borderRadius: BorderRadius.circular(12.0),
//           border: Border.all(
//             color: FlutterFlowTheme.of(context).alternate,
//             width: 1.0,
//           ),
//         ),
//         child: Padding(
//           padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.max,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Container(
//                           width: 40.0,
//                           height: 40.0,
//                           decoration: BoxDecoration(
//                             color: FlutterFlowTheme.of(context).accent2,
//                             borderRadius: BorderRadius.circular(20.0),
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(20.0),
//                             child: Image.network(
//                               'https://images.unsplash.com/photo-1529092419721-e78fb7bddfb2?w=500&h=500',
//                               width: 40.0,
//                               height: 40.0,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                         Column(
//                           mainAxisSize: MainAxisSize.max,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               '김민지',
//                               style: FlutterFlowTheme.of(context)
//                                   .bodyMedium
//                                   .override(
//                                     fontFamily: 'Inter',
//                                     letterSpacing: 0.0,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                             ),
//                             Text(
//                               '3시간 전',
//                               style: FlutterFlowTheme.of(context)
//                                   .labelSmall
//                                   .override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context)
//                                         .secondaryText,
//                                     letterSpacing: 0.0,
//                                   ),
//                             ),
//                           ],
//                         ),
//                       ].divide(SizedBox(width: 8.0)),
//                     ),
//                     FFButtonWidget(
//                       onPressed: () {
//                         print('Button pressed ...');
//                       },
//                       text: '도움 요청',
//                       options: FFButtonOptions(
//                         width: 100.0,
//                         height: 36.0,
//                         padding: EdgeInsets.all(8.0),
//                         iconPadding:
//                             EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
//                         color: FlutterFlowTheme.of(context).primary,
//                         textStyle:
//                             FlutterFlowTheme.of(context).labelMedium.override(
//                                   fontFamily: 'Inter',
//                                   color: FlutterFlowTheme.of(context).info,
//                                   letterSpacing: 0.0,
//                                 ),
//                         elevation: 0.0,
//                         borderRadius: BorderRadius.circular(18.0),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.max,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       '엑셀 피벗테이블 사용법 질문',
//                       style: FlutterFlowTheme.of(context).titleMedium.override(
//                             fontFamily: 'Inter Tight',
//                             letterSpacing: 0.0,
//                           ),
//                     ),
//                     Text(
//                       '피벗테이블로 데이터를 분석하려고 하는데 기본적인 사용법을 잘 모르겠어요. 영상을 봐도 이해가 잘 안되네요.',
//                       style: FlutterFlowTheme.of(context).bodyMedium.override(
//                             fontFamily: 'Inter',
//                             color: FlutterFlowTheme.of(context).secondaryText,
//                             letterSpacing: 0.0,
//                           ),
//                     ),
//                   ].divide(SizedBox(height: 8.0)),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).primaryBackground,
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(12.0),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         Text(
//                           '#엑셀',
//                           style:
//                               FlutterFlowTheme.of(context).labelMedium.override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).primary,
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                         Text(
//                           '#데이터분석',
//                           style:
//                               FlutterFlowTheme.of(context).labelMedium.override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).primary,
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                         Text(
//                           '#피벗테이블',
//                           style:
//                               FlutterFlowTheme.of(context).labelMedium.override(
//                                     fontFamily: 'Inter',
//                                     color: FlutterFlowTheme.of(context).primary,
//                                     letterSpacing: 0.0,
//                                   ),
//                         ),
//                       ].divide(SizedBox(width: 8.0)),
//                     ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//                 child: Divider(
//                   thickness: 1.0,
//                   color: FlutterFlowTheme.of(context).secondaryBackground,
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.max,
//                   children: [
//                     Padding(
//                       padding:
//                           EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.max,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             '댓글 5개',
//                             style: FlutterFlowTheme.of(context)
//                                 .labelMedium
//                                 .override(
//                                   fontFamily: 'Inter',
//                                   letterSpacing: 0.0,
//                                 ),
//                           ),
//                           Icon(
//                             Icons.chat_bubble_outline,
//                             color: FlutterFlowTheme.of(context).secondaryText,
//                             size: 20.0,
//                           ),
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding:
//                           EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: FlutterFlowTheme.of(context).primaryBackground,
//                           borderRadius: BorderRadius.circular(8.0),
//                         ),
//                         child: Padding(
//                           padding: EdgeInsets.all(16.0),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.max,
//                             children: [
//                               Row(
//                                 mainAxisSize: MainAxisSize.max,
//                                 children: [
//                                   Container(
//                                     width: 32.0,
//                                     height: 32.0,
//                                     decoration: BoxDecoration(
//                                       color:
//                                           FlutterFlowTheme.of(context).accent2,
//                                       borderRadius: BorderRadius.circular(16.0),
//                                     ),
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(16.0),
//                                       child: Image.network(
//                                         'https://images.unsplash.com/photo-1536456364204-85a9b0676106?w=500&h=500',
//                                         width: 32.0,
//                                         height: 32.0,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                   Text(
//                                     '이영희',
//                                     style: FlutterFlowTheme.of(context)
//                                         .bodyMedium
//                                         .override(
//                                           fontFamily: 'Inter',
//                                           letterSpacing: 0.0,
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                   ),
//                                 ].divide(SizedBox(width: 8.0)),
//                               ),
//                               Text(
//                                 '피벗테이블 기초 강의 링크 공유드립니다. 처음 시작하시는 분들께 도움 될 거예요!',
//                                 style: FlutterFlowTheme.of(context)
//                                     .bodyMedium
//                                     .override(
//                                       fontFamily: 'Inter',
//                                       letterSpacing: 0.0,
//                                     ),
//                               ),
//                             ].divide(SizedBox(height: 8.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ].divide(SizedBox(height: 12.0)),
//                 ),
//               ),
//             ].divide(SizedBox(height: 12.0)),
//           ),
//         ),
//       ),
//     );
//   }
// }
