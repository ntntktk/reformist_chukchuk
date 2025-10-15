import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lms_app/constants/app_constants.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: AziteCommunityPage(),
  ));
}

class AziteCommunityPage extends StatefulWidget {
  const AziteCommunityPage({super.key});

  @override
  _AziteCommunityPageState createState() => _AziteCommunityPageState();
}

class _AziteCommunityPageState extends State<AziteCommunityPage> {
  int selectedIndex = 0;
  bool isDarkMode = false;
  bool showTextMode = false;
  String processingMode = "";

  final List<Map<String, dynamic>> posts = [
    {
      "title": "새로운 Flutter 업데이트!",
      "author": "김개발",
      "subreddit": "flutterdev",
      "votes": 152,
      "comments": 45,
      "time": DateTime.now().subtract(Duration(hours: 2)),
      "isPremium": false,
      "videoUrl": "https://www.w3schools.com/html/mov_bbb.mp4",
      "avatar":
          "https://image.lexica.art/full_webp/43ad97f9-7e72-4859-9ba0-06da2b7bf2e4"
    },
    {
      "title": "AI가 개발자를 대체할 수 있을까?",
      "author": "AI연구소",
      "subreddit": "technology",
      "votes": 300,
      "comments": 120,
      "time": DateTime.now().subtract(Duration(days: 1)),
      "isPremium": true,
      "videoUrl": null,
      "avatar":
          "https://image.lexica.art/full_webp/01e5442b-99b4-4dc6-8094-3d5bfdea324e"
      // "https://image.lexica.art/full_webp/43ad97f9-7e72-4859-9ba0-06da2b7bf2e4"
    },
    {
      "title": "운동 루틴 추천받아요",
      "author": "운동신",
      "subreddit": "fitness",
      "votes": 90,
      "comments": 20,
      "time": DateTime.now().subtract(Duration(days: 3)),
      "isPremium": false,
      "videoUrl": null,
      "avatar":
          "https://image.lexica.art/full_webp/0398022b-c6b7-4562-8fa7-65507da58694"
      // "https://image.lexica.art/full_webp/43ad97f9-7e72-4859-9ba0-06da2b7bf2e4"
    },
  ];

  List<Map<String, dynamic>> comments = [
    {
      'user': '홍길동',
      'comment': '좋은 정보 감사합니다!',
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
      'comment': '유익한 글이네요!',
      'timeAgo': '1일 전',
      'replies': [],
      'isAI': false,
      'showReplies': false,
    },
  ];

  late OpenAI openAI;

  List<String> favoriteUsers = [];
  String? selectedUser;

  String aiProcessedContent = "";

  bool isStreaming = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _initializeOpenAI();
  }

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
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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

  void _generateAIComment(Function setState) async {
    final aiPrompt = "이 게시물에 대해 긍정적인 댓글을 작성해 주세요.";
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
              Text(comment['user']),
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

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: _buildAppBar(),
        body: _buildBody(),
        bottomNavigationBar: _buildBottomNavBar(),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showCreatePostDialog(),
          backgroundColor: Colors.deepPurple,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  // 찜한 유저 목록 (상단 스토리 스타일)
  Widget _buildFavoriteUsersBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Row(
        children: favoriteUsers.map((user) {
          final userData = posts.firstWhere((p) => p['author'] == user);
          return GestureDetector(
            onTap: () {
              setState(() {
                // if(favoriteUsers.contains(user)) {
                //   favoriteUsers.remove(user);
                // } else {
                //   favoriteUsers.add(user);
                // }
                selectedUser = user;
                showTextMode = false;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(userData["avatar"]),
                  ),
                  const SizedBox(height: 5),
                  Text(user),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
  // Widget _buildFavoriteUsersBar() {
  //   return SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
  //     child: Row(
  //       children: favoriteUsers.map((user) {
  //         final userData = posts.firstWhere((p) => p['author'] == user);
  //         return Padding(
  //           padding: const EdgeInsets.only(right: 16),
  //           child: GestureDetector(
  //             onTap: () {
  //               setState(() {
  //                 selectedUser = user;
  //               });
  //             },
  //             child: Column(
  //               children: [
  //                 CircleAvatar(
  //                   radius: 30,
  //                   backgroundImage: NetworkImage(userData["avatar"]),
  //                 ),
  //                 const SizedBox(height: 5),
  //                 Text(user),
  //               ],
  //             ),
  //           ),
  //         );
  //       }).toList(),
  //     ),
  //   );
  // }

  // 찜한 유저의 게시물만 필터링
  List<Map<String, dynamic>> _filteredPosts() {
    if (selectedUser == null) return posts;
    return posts.where((post) => post['author'] == selectedUser).toList();
  }

  // 앱바 구성
  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('아지트', style: TextStyle(fontWeight: FontWeight.bold)),
      backgroundColor: Colors.deepPurple,
      actions: [
        IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        _buildDarkModeSwitch(),
      ],
    );
  }

  // 다크모드 전환 스위치
  Widget _buildDarkModeSwitch() {
    return Switch(
      value: isDarkMode,
      onChanged: (value) {
        setState(() {
          isDarkMode = value;
        });
      },
    );
  }

  // 본문 구성
  Widget _buildBody() {
    List<Map<String, dynamic>> filteredPosts = selectedUser == null
        ? posts
        : posts.where((post) => post['author'] == selectedUser).toList();

    return Column(
      children: [
        _buildFavoriteUsersBar(),
        const Divider(),
        Expanded(
          child: showTextMode
              ? _buildProcessedTextView()
              // _buildProcessedTextView(filteredPosts)
              : ListView(
                  children: filteredPosts
                      .map((post) => _buildPostCard(post))
                      .toList(),
                ),
        ),
        _buildAiProcessingButton(),
      ],
    );
  }
  // Widget _buildBody() {
  //   return ListView(
  //     children: [
  //       _buildCategoryBar(),
  //       const Divider(),
  //       _buildFavoriteUsersBar(),
  //       _buildTrendingSection(),
  //       ..._filteredPosts().map((post) => _buildPostCard(post)).toList(),

  //       // ...posts.map((post) => _buildPostCard(post)).toList(),
  //     ],
  //   );
  // }

  // AI로 게시물 가공 함수
  void _generateAIProcessedText(Function setState) async {
    setState(() {
      showTextMode = true;
      aiProcessedContent = "";
      isStreaming = true;
    });

    final aiPrompt = "다음 게시물을 ${processingMode} 형식으로 정리해 주세요:\n\n" +
        _filteredPosts().map((post) {
          return "제목: ${post['title']}, 작성자: ${post['author']}, 투표 수: ${post['votes']}, 댓글 수: ${post['comments']}";
        }).join("\n");

    final request = ChatCompleteText(
      messages: [
        {"role": "system", "content": aiPrompt}
      ],
      maxToken: 500,
      model: Gpt4oMiniChatModel(),
    );

    try {
      await for (final response
          in openAI.onChatCompletionSSE(request: request)) {
        final token = response.choices?.first.message?.content ?? "";
        setState(() {
          aiProcessedContent += token;
        });
      }
    } catch (error) {
      setState(() {
        aiProcessedContent = "AI 처리를 실패했습니다. 다시 시도해 주세요.";
      });
    } finally {
      setState(() {
        isStreaming = false;
      });
    }
  }

// 스트리밍 중 로딩 UI 포함
  Widget _buildProcessedTextView() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$processingMode 결과",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    aiProcessedContent,
                    style: TextStyle(fontSize: 16),
                  ),
                  if (isStreaming)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Row(
                        children: [
                          CircularProgressIndicator(strokeWidth: 2),
                          SizedBox(width: 10),
                          Text("생성 중...",
                              style: TextStyle(color: Colors.deepPurple)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // void _generateAIProcessedText(Function setState) async {
  //   final aiPrompt = "다음 게시물을 ${processingMode} 형식으로 정리해 주세요:\n\n" +
  //       _filteredPosts().map((post) {
  //         return "제목: ${post['title']}, 작성자: ${post['author']}, 투표 수: ${post['votes']}, 댓글 수: ${post['comments']}";
  //       }).join("\n");

  //   final request = ChatCompleteText(
  //     messages: [
  //       {"role": "system", "content": aiPrompt}
  //     ],
  //     maxToken: 500,
  //     model: Gpt4oMiniChatModel(),
  //   );

  //   try {
  //     final response = await openAI.onChatCompletion(request: request);
  //     final processedText =
  //         response?.choices.first.message?.content ?? "요약할 내용이 없습니다.";
  //     setState(() {
  //       showTextMode = true;
  //       aiProcessedContent = processedText;
  //     });
  //   } catch (error) {
  //     setState(() {
  //       showTextMode = true;
  //       aiProcessedContent = "AI 처리를 실패했습니다. 다시 시도해 주세요.";
  //     });
  //   }
  // }

// AI 가공 버튼
  Widget _buildAiProcessingButton() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ElevatedButton.icon(
        onPressed: () => _showProcessingOptions(),
        icon: Icon(Icons.auto_fix_high, color: Colors.white),
        label: Text("AI로 가공하기"),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

// Cupertino Action Sheet 표시
  void _showProcessingOptions() {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('게시물 가공 방식 선택'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() {
                processingMode = "보고서 형식";
              });
              Navigator.pop(context);
              _generateAIProcessedText(setState);
            },
            child: Text("보고서 형식으로 정리"),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() {
                processingMode = "다이어리 형식";
              });
              Navigator.pop(context);
              _generateAIProcessedText(setState);
            },
            child: Text("다이어리 형식으로 정리"),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() {
                processingMode = "대화 형식";
              });
              Navigator.pop(context);
              _generateAIProcessedText(setState);
            },
            child: Text("대화 형식으로 정리"),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() {
                processingMode = "뉴스레터 형식";
              });
              Navigator.pop(context);
              _generateAIProcessedText(setState);
            },
            child: Text("뉴스레터 형식으로 정리"),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          child: Text("취소"),
          isDefaultAction: true,
          onPressed: () => Navigator.pop(context),
        ),
      ),
    );
  }

// 게시물을 AI 처리된 텍스트로 보여주는 화면
  // Widget _buildProcessedTextView() {
  //   return Padding(
  //       padding: const EdgeInsets.all(16.0),
  //       child: SingleChildScrollView(
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text("$processingMode 결과",
  //                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
  //             const SizedBox(height: 10),
  //             Text(aiProcessedContent, style: TextStyle(fontSize: 16)),
  //           ],
  //         ),
  //       ));
  // }

  // Widget _buildAiProcessingButton() {
  //   return Padding(
  //     padding: const EdgeInsets.all(10.0),
  //     child: ElevatedButton.icon(
  //       onPressed: _showProcessingOptions,
  //       icon: Icon(Icons.auto_fix_high, color: Colors.white),
  //       label: Text("AI로 가공하기"),
  //       style: ElevatedButton.styleFrom(
  //         backgroundColor: Colors.deepPurple,
  //         foregroundColor: Colors.white,
  //         shape:
  //             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  //         padding: EdgeInsets.symmetric(vertical: 15),
  //       ),
  //     ),
  //   );
  // }

  // void _showProcessingOptions() {
  //   showCupertinoModalPopup(
  //     context: context,
  //     builder: (BuildContext context) => CupertinoActionSheet(
  //       title: Text('게시물 가공 방식 선택'),
  //       actions: [
  //         CupertinoActionSheetAction(
  //           onPressed: () => _processPosts("보고서 형식"),
  //           child: Text("보고서 형식으로 정리"),
  //         ),
  //         CupertinoActionSheetAction(
  //           onPressed: () => _processPosts("다이어리 형식"),
  //           child: Text("다이어리 형식으로 정리"),
  //         ),
  //         CupertinoActionSheetAction(
  //           onPressed: () => _processPosts("대화 형식"),
  //           child: Text("대화 형식으로 정리"),
  //         ),
  //       ],
  //       cancelButton: CupertinoActionSheetAction(
  //         child: Text("취소"),
  //         isDefaultAction: true,
  //         onPressed: () => Navigator.pop(context),
  //       ),
  //     ),
  //   );
  // }

  void _processPosts(String mode) {
    setState(() {
      showTextMode = true;
      processingMode = mode;
      Navigator.pop(context);
    });
  }

  // Widget _buildProcessedTextView(List<Map<String, dynamic>> filteredPosts) {
  //   return Padding(
  //     padding: const EdgeInsets.all(16.0),
  //     child: SingleChildScrollView(
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Text("$processingMode 요약",
  //               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
  //           const SizedBox(height: 10),
  //           ...filteredPosts.map((post) {
  //             return Text(
  //               "제목: ${post['title']}\n작성자: ${post['author']}\n투표 수: ${post['votes']}\n댓글 수: ${post['comments']}\n\n",
  //               style: TextStyle(fontSize: 16),
  //             );
  //           }).toList(),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // 카테고리 바 구성
  Widget _buildCategoryBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _categoryItem("🔥 핫", 0),
          _categoryItem("⏳ 최신", 1),
          _categoryItem("⭐ 관심", 2),
          _categoryItem("📚 내 그룹", 3),
        ],
      ),
    );
  }

  Widget _categoryItem(String title, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: selectedIndex == index ? Colors.deepPurple : Colors.grey,
            ),
          ),
          if (selectedIndex == index)
            Container(
              margin: const EdgeInsets.only(top: 5),
              height: 3,
              width: 50,
              color: Colors.deepPurple,
            ),
        ],
      ),
    );
  }

  // 인기 게시물 섹션
  Widget _buildTrendingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('📈 인기 게시물',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ),
        ...posts.where((post) => post['votes'] > 100).map(_buildPostCard),
      ],
    );
  }

  // 게시물 카드 구성
  Widget _buildPostCard(Map<String, dynamic> post) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (post['isPremium'])
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.amber,
              child: const Text('🔒 프리미엄 콘텐츠',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post["title"],
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis, // 시간 경과 시 말줄임
                ),
                const SizedBox(height: 5),
                Text(
                    "r/${post["subreddit"]} • ${_getElapsedTime(post["time"])}",
                    style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 5),
                InkWell(
                  onTap: () {
                    // setState(() {
                    //   favoriteUsers.add(post['author']);
                    // });
                    // Navigator.push(context,
                    //     MaterialPageRoute(builder: (context) => ProfilePage()));
                  },
                  child: Text("by ${post['author']}"),
                ),
                const SizedBox(height: 10),
                Text(_getElapsedTime(post["time"]),
                    style: const TextStyle(color: Colors.grey)),
                if (post["videoUrl"] != null)
                  _buildVideoPreview(post["videoUrl"]),
                _buildCommentSection(post),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 영상 미리보기 위젯
  Widget _buildVideoPreview(String videoUrl) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      height: 180,
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(Icons.play_circle_fill, size: 50, color: Colors.white),
      ),
    );
  }

  // 댓글 섹션 (시간 제한 및 권한 부여)
  Widget _buildCommentSection(Map<String, dynamic> post) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.comment),
          onPressed: () => showCommentsBottomSheet(context),
        ),
        // const Icon(Icons.comment, color: Colors.grey),
        IconButton(
          icon: favoriteUsers.contains(post['author'])
              ? Icon(Icons.favorite, color: Colors.red)
              : Icon(Icons.favorite_border, color: Colors.grey),
          onPressed: () {
            setState(() {
              if (favoriteUsers.contains(post['author'])) {
                favoriteUsers.remove(post['author']);
                if (selectedUser == post['author']) {
                  selectedUser = null;
                }
              } else {
                favoriteUsers.add(post['author']);
              }
            });
          },
        ),
        TextButton(
          onPressed: () {},
          child: const Text("댓글 작성 (24시간 제한)",
              style: TextStyle(color: Colors.blue)),
        ),

        const Icon(Icons.lock, color: Colors.grey), // 댓글 권한 제한 표시
      ],
    );
  }

  // 시간 변환 함수
  String _getElapsedTime(DateTime time) {
    final Duration difference = DateTime.now().difference(time);
    if (difference.inDays > 0) {
      return '${difference.inDays}일 전';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}시간 전';
    } else {
      return '방금 전';
    }
  }

  // 하단 네비게이션 바 구성
  Widget _buildBottomNavBar() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: '홈'),
            BottomNavigationBarItem(
                icon: Icon(Icons.trending_up), label: '트렌딩'),
            BottomNavigationBarItem(icon: Icon(Icons.add), label: '생성'),
          ],
        ),
        SizedBox(
          height: kBottomNavigationBarHeight,
        )
      ],
    );
  }

  void _showCreatePostDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('새 게시물 작성'),
          content:
              const TextField(decoration: InputDecoration(labelText: '게시물 제목')),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('취소')),
            ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('등록')),
          ],
        );
      },
    );
  }
}

// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: AziteCommunityPage(),
//   ));
// }

// class AziteCommunityPage extends StatefulWidget {
//   const AziteCommunityPage({super.key});

//   @override
//   _AziteCommunityPageState createState() => _AziteCommunityPageState();
// }

// class _AziteCommunityPageState extends State<AziteCommunityPage> {
//   int selectedIndex = 0;
//   bool isDarkMode = false;

//   final List<Map<String, dynamic>> posts = [
//     {
//       "title": "새로운 Flutter 업데이트!",
//       "subreddit": "flutterdev",
//       "votes": 152,
//       "comments": 45,
//       "time": "2시간 전",
//       "isPremium": false,
//     },
//     {
//       "title": "AI가 개발자를 대체할 수 있을까?",
//       "subreddit": "technology",
//       "votes": 300,
//       "comments": 120,
//       "time": "5시간 전",
//       "isPremium": true,
//     },
//     {
//       "title": "운동 루틴 추천받아요",
//       "subreddit": "fitness",
//       "votes": 90,
//       "comments": 20,
//       "time": "1일 전",
//       "isPremium": false,
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
//       home: Scaffold(
//         appBar: _buildAppBar(),
//         body: _buildBody(),
//         bottomNavigationBar: _buildBottomNavBar(),
//         floatingActionButton: FloatingActionButton(
//           onPressed: () => _showCreatePostDialog(),
//           backgroundColor: Colors.deepPurple,
//           child: const Icon(Icons.add, color: Colors.white),
//         ),
//       ),
//     );
//   }

//   AppBar _buildAppBar() {
//     return AppBar(
//       title: const Text('아지트', style: TextStyle(fontWeight: FontWeight.bold)),
//       backgroundColor: Colors.deepPurple,
//       actions: [
//         IconButton(icon: const Icon(Icons.search), onPressed: () {}),
//         IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
//         _buildDarkModeSwitch(),
//       ],
//     );
//   }

//   Widget _buildDarkModeSwitch() {
//     return Switch(
//       value: isDarkMode,
//       onChanged: (value) {
//         setState(() {
//           isDarkMode = value;
//         });
//       },
//     );
//   }

//   Widget _buildBody() {
//     return ListView(
//       children: [
//         _buildCategoryBar(),
//         const Divider(),
//         _buildFollowingFeed(),
//         _buildTrendingSection(),
//         ...posts.map((post) => _buildPostCard(post)).toList(),
//       ],
//     );
//   }

//   Widget _buildCategoryBar() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           _categoryItem("🔥 핫", 0),
//           _categoryItem("⏳ 최신", 1),
//           _categoryItem("⭐ 관심", 2),
//           _categoryItem("📚 내 그룹", 3),
//         ],
//       ),
//     );
//   }

//   Widget _categoryItem(String title, int index) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           selectedIndex = index;
//         });
//       },
//       child: Column(
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: selectedIndex == index ? Colors.deepPurple : Colors.grey,
//             ),
//           ),
//           if (selectedIndex == index)
//             Container(
//               margin: const EdgeInsets.only(top: 5),
//               height: 3,
//               width: 50,
//               color: Colors.deepPurple,
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFollowingFeed() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.all(16.0),
//           child: Text('📢 팔로우 피드',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//         ),
//         ...posts
//             .where((post) => post['subreddit'] == 'flutterdev')
//             .map(_buildPostCard),
//       ],
//     );
//   }

//   Widget _buildTrendingSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.all(16.0),
//           child: Text('📈 인기 게시물',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//         ),
//         ...posts.where((post) => post['votes'] > 100).map(_buildPostCard),
//       ],
//     );
//   }

//   Widget _buildPostCard(Map<String, dynamic> post) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (post['isPremium'])
//             Container(
//               padding: const EdgeInsets.all(8),
//               color: Colors.amber,
//               child: const Text('🔒 프리미엄 콘텐츠',
//                   style: TextStyle(
//                       color: Colors.white, fontWeight: FontWeight.bold)),
//             ),
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(post["title"],
//                     style: const TextStyle(
//                         fontSize: 18, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 5),
//                 Text("r/${post["subreddit"]} • ${post["time"]}",
//                     style: const TextStyle(color: Colors.grey)),
//                 const SizedBox(height: 10),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         IconButton(
//                             icon: const Icon(Icons.arrow_upward),
//                             onPressed: () => _votePost(post, true)),
//                         Text("${post["votes"]}"),
//                         IconButton(
//                             icon: const Icon(Icons.arrow_downward),
//                             onPressed: () => _votePost(post, false)),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         const Icon(Icons.comment, color: Colors.grey),
//                         Text(" ${post["comments"]} 댓글",
//                             style: TextStyle(color: Colors.grey)),
//                       ],
//                     )
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _votePost(Map<String, dynamic> post, bool upvote) {
//     setState(() {
//       post["votes"] += upvote ? 1 : -1;
//     });
//   }

//   Widget _buildBottomNavBar() {
//     return BottomNavigationBar(
//       currentIndex: selectedIndex,
//       onTap: (index) {
//         setState(() {
//           selectedIndex = index;
//         });
//       },
//       selectedItemColor: Colors.deepPurple,
//       unselectedItemColor: Colors.grey,
//       items: const [
//         BottomNavigationBarItem(icon: Icon(Icons.home), label: '홈'),
//         BottomNavigationBarItem(icon: Icon(Icons.trending_up), label: '트렌딩'),
//         BottomNavigationBarItem(icon: Icon(Icons.add), label: '생성'),
//         BottomNavigationBarItem(icon: Icon(Icons.person), label: '내 정보'),
//       ],
//     );
//   }

//   void _showCreatePostDialog() {
//     TextEditingController titleController = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('새 게시물 작성'),
//           content: TextField(
//             controller: titleController,
//             decoration: const InputDecoration(
//                 labelText: '게시물 제목', border: OutlineInputBorder()),
//           ),
//           actions: [
//             TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text('취소')),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   posts.insert(0, {
//                     "title": titleController.text,
//                     "subreddit": "new",
//                     "votes": 0,
//                     "comments": 0,
//                     "time": "방금 전",
//                     "isPremium": false,
//                   });
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('등록'),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: AziteRedditStyleCommunityPage(),
//   ));
// }

// class AziteRedditStyleCommunityPage extends StatefulWidget {
//   const AziteRedditStyleCommunityPage({super.key});

//   @override
//   _AziteRedditStylePageState createState() => _AziteRedditStylePageState();
// }

// class _AziteRedditStylePageState extends State<AziteRedditStyleCommunityPage> {
//   int selectedIndex = 0;

//   final List<Map<String, dynamic>> posts = [
//     {
//       "title": "새로운 Flutter 업데이트!",
//       "subreddit": "flutterdev",
//       "votes": 152,
//       "comments": 45,
//       "time": "2시간 전",
//       "image":
//           "https://images.unsplash.com/photo-1736297150541-89378f055b96?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyfHx8ZW58MHx8fHx8"
//       // "https://via.placeholder.com/400x200",
//     },
//     {
//       "title": "AI가 개발자를 대체할 수 있을까?",
//       "subreddit": "technology",
//       "votes": 300,
//       "comments": 120,
//       "time": "5시간 전",
//       "image":
//           "https://images.unsplash.com/photo-1737071371043-761e02b1ef95?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwzfHx8ZW58MHx8fHx8"
//       // "https://via.placeholder.com/400x200",
//     },
//     {
//       "title": "운동 루틴 추천받아요",
//       "subreddit": "fitness",
//       "votes": 90,
//       "comments": 20,
//       "time": "1일 전",
//       "image":
//           "https://images.unsplash.com/photo-1737320372090-c61d2cb88ab3?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw4fHx8ZW58MHx8fHx8"
//       // "https://via.placeholder.com/400x200",
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: _buildAppBar(),
//       body: _buildBody(),
//       bottomNavigationBar: _buildBottomNavBar(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showCreatePostDialog(),
//         backgroundColor: Colors.deepPurple,
//         child: const Icon(Icons.add, color: Colors.white),
//       ),
//     );
//   }

//   // 앱바
//   AppBar _buildAppBar() {
//     return AppBar(
//       title: const Text('아지트', style: TextStyle(fontWeight: FontWeight.bold)),
//       backgroundColor: Colors.deepPurple,
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.search),
//           onPressed: () {},
//         ),
//         IconButton(
//           icon: const Icon(Icons.notifications),
//           onPressed: () {},
//         ),
//       ],
//     );
//   }

//   // 본문 구성
//   Widget _buildBody() {
//     return ListView(
//       children: [
//         _buildCategoryBar(),
//         const Divider(),
//         ...posts.map((post) => _buildPostCard(post)).toList(),
//       ],
//     );
//   }

//   // 카테고리 바
//   Widget _buildCategoryBar() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           _categoryItem("🔥 핫", 0),
//           _categoryItem("⏳ 최신", 1),
//           _categoryItem("⭐ 관심", 2),
//           _categoryItem("📚 내 그룹", 3),
//         ],
//       ),
//     );
//   }

//   Widget _categoryItem(String title, int index) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           selectedIndex = index;
//         });
//       },
//       child: Column(
//         children: [
//           Text(title,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: selectedIndex == index ? Colors.deepPurple : Colors.grey,
//               )),
//           if (selectedIndex == index)
//             Container(
//               margin: const EdgeInsets.only(top: 5),
//               height: 3,
//               width: 50,
//               color: Colors.deepPurple,
//             ),
//         ],
//       ),
//     );
//   }

//   // 게시물 카드
//   Widget _buildPostCard(Map<String, dynamic> post) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Image.network(post["image"], fit: BoxFit.cover),
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(post["title"],
//                     style: const TextStyle(
//                         fontSize: 18, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 5),
//                 Text("r/${post["subreddit"]} • ${post["time"]}",
//                     style: const TextStyle(color: Colors.grey)),
//                 const SizedBox(height: 10),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         IconButton(
//                           icon: const Icon(Icons.arrow_upward),
//                           onPressed: () {
//                             setState(() {
//                               post["votes"] += 1;
//                             });
//                           },
//                         ),
//                         Text("${post["votes"]}"),
//                         IconButton(
//                           icon: const Icon(Icons.arrow_downward),
//                           onPressed: () {
//                             setState(() {
//                               post["votes"] -= 1;
//                             });
//                           },
//                         ),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         const Icon(Icons.comment, color: Colors.grey),
//                         Text(" ${post["comments"]} 댓글",
//                             style: const TextStyle(color: Colors.grey)),
//                       ],
//                     )
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // 하단 네비게이션 바
//   Widget _buildBottomNavBar() {
//     return BottomNavigationBar(
//       currentIndex: selectedIndex,
//       onTap: (index) {
//         setState(() {
//           selectedIndex = index;
//         });
//       },
//       selectedItemColor: Colors.deepPurple,
//       unselectedItemColor: Colors.grey,
//       items: const [
//         BottomNavigationBarItem(icon: Icon(Icons.home), label: '홈'),
//         BottomNavigationBarItem(icon: Icon(Icons.trending_up), label: '트렌딩'),
//         BottomNavigationBarItem(icon: Icon(Icons.add), label: '생성'),
//         BottomNavigationBarItem(icon: Icon(Icons.person), label: '내 정보'),
//       ],
//     );
//   }

//   // 게시물 생성 다이얼로그
//   void _showCreatePostDialog() {
//     TextEditingController titleController = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('새 게시물 작성'),
//           content: TextField(
//             controller: titleController,
//             decoration: const InputDecoration(
//               labelText: '게시물 제목',
//               border: OutlineInputBorder(),
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('취소'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   posts.insert(0, {
//                     "title": titleController.text,
//                     "subreddit": "new",
//                     "votes": 0,
//                     "comments": 0,
//                     "time": "방금 전",
//                     "image": "https://via.placeholder.com/400x200",
//                   });
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('등록'),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// class CommunityPage extends StatefulWidget {
//   const CommunityPage({super.key});

//   @override
//   _CommunityPageState createState() => _CommunityPageState();
// }

// class _CommunityPageState extends State<CommunityPage> {
//   int _selectedTabIndex = 0;

//   final List<String> _tabs = ['추천', '핫', '최신', '내 방', '관심 인물'];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("커뮤니티"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: buildBody(),
//     );
//   }

//   // 빌드 바디 함수로 분리
//   Widget buildBody() {
//     return Column(
//       children: [
//         _buildTabBar(),
//         Expanded(
//           child: _buildTabContent(_selectedTabIndex),
//         ),
//       ],
//     );
//   }

//   // 상단 탭 바 UI
//   Widget _buildTabBar() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: _tabs.asMap().entries.map((entry) {
//           int index = entry.key;
//           String title = entry.value;
//           return GestureDetector(
//             onTap: () {
//               setState(() {
//                 _selectedTabIndex = index;
//               });
//             },
//             child: Column(
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: _selectedTabIndex == index
//                         ? FontWeight.bold
//                         : FontWeight.normal,
//                     color: _selectedTabIndex == index
//                         ? Colors.deepPurple
//                         : Colors.black,
//                   ),
//                 ),
//                 if (_selectedTabIndex == index)
//                   Container(
//                     margin: EdgeInsets.only(top: 5),
//                     height: 3,
//                     width: 30,
//                     color: Colors.deepPurple,
//                   ),
//               ],
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   // 탭 별 컨텐츠 빌드
//   Widget _buildTabContent(int index) {
//     switch (index) {
//       case 0:
//         return _buildRecommendedRooms();
//       case 1:
//         return _buildHotRooms();
//       case 2:
//         return _buildNewRooms();
//       case 3:
//         return _buildMyRooms();
//       case 4:
//         return _buildFavoritePeople();
//       default:
//         return Container();
//     }
//   }

//   // 추천 방 목록
//   Widget _buildRecommendedRooms() {
//     return ListView(
//       children: [
//         _buildRoomCard("IT 커리어 개발", "AI 추천", 320),
//         _buildRoomCard("프리랜서 디자인", "핫한 방", 150),
//       ],
//     );
//   }

//   // 핫한 방 목록
//   Widget _buildHotRooms() {
//     return ListView(
//       children: [
//         _buildRoomCard("스타트업 네트워크", "오늘 인기", 500),
//         _buildRoomCard("헬스 & 피트니스", "급상승", 400),
//       ],
//     );
//   }

//   // 최신 방 목록
//   Widget _buildNewRooms() {
//     return ListView(
//       children: [
//         _buildRoomCard("NFT 아트 갤러리", "신규 개설", 120),
//         _buildRoomCard("여행 & 라이프", "신규 방", 200),
//       ],
//     );
//   }

//   // 내가 생성한 방 및 소속된 방 목록
//   Widget _buildMyRooms() {
//     return ListView(
//       children: [
//         _buildRoomCard("내 프로젝트 공유", "비공개", 50, showOptions: true),
//         _buildRoomCard("개인 블로그", "공개", 80, showOptions: true),
//       ],
//     );
//   }

//   // 관심 인물 모아보기
//   Widget _buildFavoritePeople() {
//     return ListView(
//       children: [
//         _buildPersonCard("김철수", "개발자"),
//         _buildPersonCard("이영희", "마케팅 전문가"),
//       ],
//     );
//   }

//   // 방 카드 UI
//   Widget _buildRoomCard(String title, String tag, int members,
//       {bool showOptions = false}) {
//     return Card(
//       margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: ListTile(
//         title: Text(title),
//         subtitle: Text(tag),
//         trailing: showOptions
//             ? PopupMenuButton<String>(
//                 onSelected: (value) {
//                   print("선택된 옵션: $value");
//                 },
//                 itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
//                   const PopupMenuItem<String>(
//                     value: 'edit',
//                     child: Text('수정'),
//                   ),
//                   const PopupMenuItem<String>(
//                     value: 'delete',
//                     child: Text('삭제'),
//                   ),
//                 ],
//               )
//             : Text("$members명 참여"),
//         leading: Icon(Icons.group, color: Colors.deepPurple),
//       ),
//     );
//   }

//   // 관심 인물 카드 UI
//   Widget _buildPersonCard(String name, String role) {
//     return Card(
//       margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       child: ListTile(
//         title: Text(name),
//         subtitle: Text(role),
//         leading: CircleAvatar(
//           backgroundColor: Colors.deepPurple,
//           child: Icon(Icons.person, color: Colors.white),
//         ),
//       ),
//     );
//   }
// }
