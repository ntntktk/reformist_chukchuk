import 'package:flutter/material.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/question/question.dart';

class CustomCenter extends StatefulWidget {
  const CustomCenter({super.key});

  @override
  _CustomCenterState createState() => _CustomCenterState();
}

class _CustomCenterState extends State<CustomCenter> {
  String searchData = '';
  bool search = false;
  List<Map<String, String>> questionList = [
    {'key': '자주묻는질문', 'value': 'FREQUENTLY'},
    {'key': '포인트', 'value': 'POINT'},
    {'key': '계정', 'value': 'ACCOUNT'},
    {'key': '회원가입', 'value': 'JOIN'},
    {'key': '결제', 'value': 'PAYMENT'},
    {'key': '기타', 'value': 'ETC'},
  ];
  List<dynamic> questionAnswerList = [];
  bool questionAnswerLast = false;
  int questionAnswerPage = 0;
  bool showAnswer = false;
  Map<String, dynamic>? answer;
  bool scrolled = false;
  Map<String, String> currentTab = {'key': '자주묻는질문', 'value': 'FREQUENTLY'};

  @override
  void initState() {
    super.initState();
    _getQuestionAndAnswer();
  }

  Future<void> _getQuestionAndAnswer() async {
    final res =
        await QuestionService(apiClient: apiClient).getQuestionAndAnswerByType(
            // QuestionService.getQuestionAndAnswerByType(
            0,
            currentTab['value']!);
    setState(() {
      questionAnswerList = res?.data['content'];
      questionAnswerLast = res?.data['last'];
      questionAnswerPage = 1;
    });
  }

  Future<void> _getMoreQuestionAndAnswer() async {
    if (questionAnswerLast) return;

    final res = searchData.isNotEmpty
        ? await QuestionService(apiClient: apiClient)
            .getQuestionAndAnswerBySearchWord(questionAnswerPage, searchData)
        : await QuestionService(apiClient: apiClient)
            .getQuestionAndAnswerByType(
                questionAnswerPage, currentTab['value']!);

    setState(() {
      questionAnswerList.addAll(res?.data['content']);
      questionAnswerLast = res?.data['last'];
      questionAnswerPage++;
    });
  }

  Future<void> _changeQuestion(Map<String, String> item) async {
    setState(() => currentTab = item);
    final res = await QuestionService(apiClient: apiClient)
        .getQuestionAndAnswerByType(0, item['value']!);
    setState(() {
      questionAnswerList = res?.data['content'];
      questionAnswerLast = res?.data['last'];
      questionAnswerPage = 1;
    });
  }

  Future<void> _searchQuestions() async {
    if (searchData.isEmpty) return;
    final res = await QuestionService(apiClient: apiClient)
        .getQuestionAndAnswerBySearchWord(0, searchData);
    setState(() {
      questionAnswerList = res?.data['content'];
      questionAnswerLast = res?.data['last'];
      questionAnswerPage = 1;
    });
  }

  void _scrollEvent(ScrollNotification notification) {
    if (notification.metrics.pixels > 20) {
      setState(() => scrolled = true);
    } else {
      setState(() => scrolled = false);
    }
  }

  Widget buildBody() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          child: Column(
            children: [
              Text('셀핑 FAQ',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('아래에서 셀핑의 궁금증을 해결해보세요~!',
                  style: TextStyle(fontSize: 14, color: Colors.black54)),
              SizedBox(height: 16),
              TextField(
                onChanged: (value) => setState(() => searchData = value),
                onSubmitted: (_) => _searchQuestions(),
                decoration: InputDecoration(
                  hintText: '검색어를 입력하세요.',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0)),
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: questionList
                .map((item) => GestureDetector(
                      onTap: () => _changeQuestion(item),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8.0),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                        decoration: BoxDecoration(
                          color: currentTab['key'] == item['key']
                              ? Colors.blue
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: Text(
                          item['key']!,
                          style: TextStyle(
                            color: currentTab['key'] == item['key']
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
        Divider(),
        Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (scrollInfo) {
              _scrollEvent(scrollInfo);
              return true;
            },
            child: ListView.builder(
              itemCount: questionAnswerList.length,
              itemBuilder: (context, index) {
                final item = questionAnswerList[index];
                return Column(
                  children: [
                    ListTile(
                      onTap: () {
                        setState(() {
                          answer = item;
                          showAnswer = answer == item ? !showAnswer : true;
                        });
                      },
                      title: Text(item['question']),
                      trailing: Icon(
                        showAnswer && answer == item
                            ? Icons.expand_less
                            : Icons.expand_more,
                      ),
                    ),
                    if (showAnswer && answer == item)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(item['answer']),
                      ),
                    Divider(),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('고객지원센터'),
        backgroundColor: Colors.blue,
      ),
      body: buildBody(),
    );
  }
}

// class CustomCenter extends StatefulWidget {
//   @override
//   _CustomCenterState createState() => _CustomCenterState();
// }

// class _CustomCenterState extends State<CustomCenter> {
//   String searchData = '';
//   bool search = false;
//   bool showAnswer = false;
//   Map<String, dynamic> answer = {};
//   int questionAnswerPage = 0;
//   bool questionAnswerLast = false;
//   List<Map<String, dynamic>> questionAnswerList = [];
//   List<Map<String, dynamic>> questionList = [
//     {'key': '자주묻는질문', 'value': 'FREQUENTLY'},
//     {'key': '포인트', 'value': 'POINT'},
//     {'key': '계정', 'value': 'ACCOUNT'},
//     {'key': '회원가입', 'value': 'JOIN'},
//     {'key': '결제', 'value': 'PAYMENT'},
//     {'key': '기타', 'value': 'ETC'}
//   ];
//   Map<String, dynamic> currentTab = {'key': '자주묻는질문', 'value': 'FREQUENTLY'};

//   @override
//   void initState() {
//     super.initState();
//     fetchQuestionAndAnswers();
//   }

//   Future<void> fetchQuestionAndAnswers() async {
//     final res = await getQuestionAndAnswerByType(0, currentTab['value']);
//     setState(() {
//       questionAnswerList = res['content'];
//       questionAnswerLast = res['last'];
//       questionAnswerPage = 1;
//     });
//   }

//   Future<void> fetchMoreQuestions() async {
//     if (questionAnswerLast) return;

//     final res = await getQuestionAndAnswerByType(
//         questionAnswerPage, currentTab['value']);
//     setState(() {
//       questionAnswerList.addAll(res['content']);
//       questionAnswerLast = res['last'];
//       questionAnswerPage++;
//     });
//   }

//   Future<void> fetchQuestionsBySearch() async {
//     if (searchData.isEmpty) return;

//     final res = await getQuestionAndAnswerBySearchWord(0, searchData);
//     setState(() {
//       questionAnswerList = res['content'];
//       questionAnswerLast = res['last'];
//       questionAnswerPage = 1;
//     });
//   }

//   void changeTab(Map<String, dynamic> item) async {
//     setState(() {
//       currentTab = item;
//     });
//     await fetchQuestionAndAnswers();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('고객지원센터'),
//           backgroundColor: Colors.white,
//           elevation: 0,
//           leading: IconButton(
//             icon: Icon(Icons.arrow_back, color: Colors.black),
//             onPressed: () {
//               Navigator.pop(context);
//             },
//           ),
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               buildHeader(),
//               buildSearchBar(),
//               buildTabs(),
//               buildQuestionsList(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildHeader() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         SizedBox(height: 34),
//         Text('셀핑 FAQ',
//             style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black)),
//         SizedBox(height: 6),
//         Text('아래에서 셀핑의 궁금증을 해결해보세요~!',
//             style: TextStyle(fontSize: 14, color: Colors.grey)),
//       ],
//     );
//   }

//   Widget buildSearchBar() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 16),
//       child: TextField(
//         onChanged: (value) {
//           setState(() {
//             searchData = value;
//           });
//         },
//         onSubmitted: (value) async {
//           await fetchQuestionsBySearch();
//         },
//         decoration: InputDecoration(
//           hintText: "검색어를 입력하세요.",
//           prefixIcon: Icon(Icons.search),
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//           filled: true,
//           fillColor: Colors.grey[200],
//         ),
//       ),
//     );
//   }

//   Widget buildTabs() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Wrap(
//         spacing: 8,
//         runSpacing: 8,
//         children: questionList.map((item) {
//           final isSelected = currentTab['key'] == item['key'];
//           return GestureDetector(
//             onTap: () => changeTab(item),
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 16, vertical: 11),
//               decoration: BoxDecoration(
//                 color: isSelected ? Colors.blue : Colors.grey[200],
//                 border:
//                     Border.all(color: isSelected ? Colors.blue : Colors.grey),
//                 borderRadius: BorderRadius.circular(32),
//               ),
//               child: Text(
//                 item['key'],
//                 style:
//                     TextStyle(color: isSelected ? Colors.white : Colors.black),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   Widget buildQuestionsList() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: ListView.builder(
//         shrinkWrap: true,
//         physics: NeverScrollableScrollPhysics(),
//         itemCount: questionAnswerList.length,
//         itemBuilder: (context, index) {
//           final item = questionAnswerList[index];
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     answer = item;
//                     showAnswer =
//                         answer['idx'] == item['idx'] ? !showAnswer : true;
//                   });
//                 },
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         Icon(Icons.question_mark, size: 24),
//                         SizedBox(width: 12),
//                         Text(item['question'],
//                             style: TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.bold)),
//                       ],
//                     ),
//                     Icon(
//                       showAnswer && answer['idx'] == item['idx']
//                           ? Icons.expand_less
//                           : Icons.expand_more,
//                     ),
//                   ],
//                 ),
//               ),
//               if (showAnswer && answer['idx'] == item['idx'])
//                 Container(
//                   color: Colors.grey[200],
//                   padding: const EdgeInsets.all(12),
//                   child: Text(item['answer'], style: TextStyle(fontSize: 16)),
//                 ),
//               Divider(),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
