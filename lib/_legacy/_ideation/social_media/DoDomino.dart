import 'package:flutter/material.dart';

import 'dart:math';

import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class DoDominoScreen extends StatefulWidget {
  const DoDominoScreen({super.key});

  @override
  _DoDominoScreenState createState() => _DoDominoScreenState();
}

class _DoDominoScreenState extends State<DoDominoScreen> {
  final List<Map<String, dynamic>> tasks = [
    {
      "image":
          "https://images.unsplash.com/photo-1736297150541-89378f055b96?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyfHx8ZW58MHx8fHx8",
      "creator": true,
      "title": "매일 30분 운동하기",
      "deadline": "2025-01-30",
      "deposit": "₩10,000",
      "status": "진행 중",
      "followers": [
        {
          "name": "유저1",
          "avatar": "https://randomuser.me/api/portraits/men/1.jpg",
          "challenge": "하루 2L 물 마시기",
          "deadline": "2025-02-01",
          "status": "진행 중"
        },
        {
          "name": "유저2",
          "avatar": "https://randomuser.me/api/portraits/women/2.jpg",
          "challenge": "아침 6시에 일어나기",
          "deadline": "2025-02-05",
          "status": "완료"
        },
        {
          "name": "유저3",
          "avatar": "https://randomuser.me/api/portraits/men/3.jpg",
          "challenge": "하루 5페이지 독서하기",
          "deadline": "2025-02-10",
          "status": "대기 중"
        },
      ],
    },
    {
      "image":
          "https://images.unsplash.com/photo-1737071371043-761e02b1ef95?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwzfHx8ZW58MHx8fHx8",
      "creator": true,
      "title": "하루 10페이지 독서하기",
      "deadline": "2025-02-15",
      "deposit": "₩5,000",
      "status": "진행 중",
      "followers": [
        {
          "name": "유저3",
          "avatar": "https://randomuser.me/api/portraits/men/3.jpg",
          "challenge": "하루 5페이지 요약하기",
          "deadline": "2025-02-18",
          "status": "진행 중"
        },
        {
          "name": "유저4",
          "avatar": "https://randomuser.me/api/portraits/women/3.jpg",
          "challenge": "하루 10페이지 독서하기",
          "deadline": "2025-02-20",
          "status": "대기 중"
        }
      ],
    },
    {
      "image":
          "https://images.unsplash.com/photo-1737320372090-c61d2cb88ab3?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw4fHx8ZW58MHx8fHx8",
      "creator": true,
      "title": "일주일에 3번 요가하기",
      "deadline": "2025-03-01",
      "deposit": "₩15,000",
      "status": "진행 중",
      "followers": [
        {
          "name": "유저5",
          "avatar": "https://randomuser.me/api/portraits/women/4.jpg",
          "challenge": "요가 후 스트레칭 10분",
          "deadline": "2025-03-03",
          "status": "진행 중"
        },
      ],
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Do! Domino"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: tasks.length,
        itemBuilder: (context, index) => _buildCreatorCard(tasks[index]),
      ),
      bottomNavigationBar: Container(
        height: kBottomNavigationBarHeight,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () => _showAddChallengeDialog(context),
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }

  // 챌린지 생성자의 카드
  Widget _buildCreatorCard(Map<String, dynamic> task) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Column(
        children: [
          Card(
            elevation:
                // 0,
                5,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16)),
                  child: Image.network(task["image"], fit: BoxFit.cover),
                ),
                ExpansionTile(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "챌린지 시작!",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple),
                      ),
                      const SizedBox(height: 8),
                      Text(task['title'],
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text("마감일: ${task['deadline']}"),
                      Text("보증금: ${task['deposit']}"),
                    ],
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        '챌린지 순서 보기',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple),
                      ),
                    ),
                    _buildDominoParticipants(task['followers']),
                    _buildAddChallengeButton(),
                  ],
                )
              ],
            ),
          ),
          // SizedBox(
          //   height: 10,
          // )
        ],
      ),
    );
  }

  // 도미노 블록 애니메이션
  Widget _buildDominoParticipants(List followers) {
    return AnimationLimiter(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(followers.length, (index) {
          final follower = followers[index];
          return GestureDetector(
            onTap: () => _showChallengeDetails(context, follower),
            child: AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 500),
              child: SlideAnimation(
                horizontalOffset: 50.0,
                child: FadeInAnimation(
                  child: Transform.rotate(
                    angle: pi / 12 * index, // 도미노 효과
                    child: Container(
                      width: 80, // 세로로 긴 막대 형태
                      height: 200,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade50,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.deepPurple.withOpacity(0.3),
                              blurRadius: 10,
                              offset: Offset(3, 6)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(follower['avatar']),
                          ),
                          const SizedBox(height: 16),
                          RotatedBox(
                            quarterTurns: 1, // 텍스트 가로 회전
                            child: Text(
                              follower['name'],
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple),
                            ),
                          ),
                          const Spacer(),
                          Icon(Icons.check_circle,
                              color: Colors.deepPurple, size: 28),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // 챌린지 추가 버튼
  Widget _buildAddChallengeButton() {
    return GestureDetector(
      onTap: () => _showAddChallengeDialog(context),
      child: Container(
        width: 80,
        height: 200,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.deepPurple.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.deepPurple, width: 2),
        ),
        child: Center(
          child: Icon(Icons.add, color: Colors.deepPurple, size: 50),
        ),
      ),
    );
  }

  // 챌린지 상세 정보 다이얼로그
  void _showChallengeDetails(
      BuildContext context, Map<String, dynamic> follower) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("${follower['name']}의 챌린지"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("챌린지: ${follower['challenge']}"),
              Text("마감일: ${follower['deadline']}"),
              Text("상태: ${follower['status']}"),
            ],
          ),
          actions: [
            TextButton(
              child: Text("닫기"),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  // 새로운 챌린지 추가 다이얼로그
  void _showAddChallengeDialog(BuildContext context) {
    TextEditingController challengeController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("새로운 챌린지 추가"),
          content: TextField(
            controller: challengeController,
            decoration: const InputDecoration(labelText: "챌린지 내용"),
          ),
          actions: [
            TextButton(
              child: const Text("추가"),
              onPressed: () {
                setState(() {
                  tasks.add({
                    "creator": true,
                    "title": challengeController.text,
                    "deadline": "미정",
                    "deposit": "₩0",
                    "status": "대기 중",
                    "followers": [],
                  });
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen> {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "creator": true,
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         {
//           "name": "유저1",
//           "avatar": "https://randomuser.me/api/portraits/men/1.jpg",
//           "challenge": "하루 2L 물 마시기",
//           "deadline": "2025-02-01",
//           "status": "진행 중"
//         },
//         {
//           "name": "유저2",
//           "avatar": "https://randomuser.me/api/portraits/women/2.jpg",
//           "challenge": "아침 6시에 일어나기",
//           "deadline": "2025-02-05",
//           "status": "완료"
//         },
//       ],
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             _buildCreatorCard(tasks[0]),
//           ],
//         ),
//       ),
//     );
//   }

//   // 챌린지 생성자의 카드
//   Widget _buildCreatorCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: ExpansionTile(
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "챌린지 시작!",
//               style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//             const SizedBox(height: 8),
//             Text(task['title'],
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             Text("마감일: ${task['deadline']}"),
//             Text("보증금: ${task['deposit']}"),
//           ],
//         ),
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Text(
//               '챌린지 순서 보기',
//               style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//           ),
//           _buildDominoParticipants(task['followers']),
//           _buildAddChallengeButton(),
//         ],
//       ),
//     );
//   }

//   // 도미노 블록 애니메이션
//   Widget _buildDominoParticipants(List followers) {
//     return AnimationLimiter(
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: List.generate(followers.length, (index) {
//           final follower = followers[index];
//           return GestureDetector(
//             onTap: () => _showChallengeDetails(context, follower),
//             child: AnimationConfiguration.staggeredList(
//               position: index,
//               duration: const Duration(milliseconds: 500),
//               child: SlideAnimation(
//                 horizontalOffset: 50.0,
//                 child: FadeInAnimation(
//                   child: Transform.rotate(
//                     angle: pi / 12 * index, // 도미노 효과
//                     child: Container(
//                       width: 80, // 세로로 긴 막대 형태
//                       height: 200,
//                       margin: const EdgeInsets.symmetric(horizontal: 8),
//                       decoration: BoxDecoration(
//                         color: Colors.deepPurple.shade50,
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                               color: Colors.deepPurple.withOpacity(0.3),
//                               blurRadius: 10,
//                               offset: Offset(3, 6)),
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           CircleAvatar(
//                             radius: 30,
//                             backgroundImage: NetworkImage(follower['avatar']),
//                           ),
//                           const SizedBox(height: 16),
//                           RotatedBox(
//                             quarterTurns: 1, // 텍스트 가로 회전
//                             child: Text(
//                               follower['name'],
//                               style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.deepPurple),
//                             ),
//                           ),
//                           const Spacer(),
//                           Icon(Icons.check_circle,
//                               color: Colors.deepPurple, size: 28),
//                           const SizedBox(height: 12),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }),
//       ),
//     );
//   }

//   // 챌린지 추가 버튼
//   Widget _buildAddChallengeButton() {
//     return GestureDetector(
//       onTap: () => _showAddChallengeDialog(context),
//       child: Container(
//         width: 80,
//         height: 200,
//         margin: const EdgeInsets.symmetric(horizontal: 8),
//         decoration: BoxDecoration(
//           color: Colors.deepPurple.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.deepPurple, width: 2),
//         ),
//         child: Center(
//           child: Icon(Icons.add, color: Colors.deepPurple, size: 50),
//         ),
//       ),
//     );
//   }

//   // 챌린지 상세 정보 다이얼로그
//   void _showChallengeDetails(
//       BuildContext context, Map<String, dynamic> follower) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text("${follower['name']}의 챌린지"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("챌린지: ${follower['challenge']}"),
//               Text("마감일: ${follower['deadline']}"),
//               Text("상태: ${follower['status']}"),
//             ],
//           ),
//           actions: [
//             TextButton(
//               child: Text("닫기"),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // 새로운 챌린지 추가 다이얼로그
//   void _showAddChallengeDialog(BuildContext context) {
//     TextEditingController challengeController = TextEditingController();
//     TextEditingController deadlineController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text("새로운 챌린지 추가"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                 controller: challengeController,
//                 decoration: const InputDecoration(labelText: "챌린지 내용"),
//               ),
//               TextField(
//                 controller: deadlineController,
//                 decoration: const InputDecoration(labelText: "마감일"),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               child: const Text("취소"),
//               onPressed: () => Navigator.of(context).pop(),
//             ),
//             TextButton(
//               child: const Text("추가"),
//               onPressed: () {
//                 setState(() {
//                   tasks[0]['followers'].add({
//                     "name": "새로운 유저",
//                     "avatar": "https://randomuser.me/api/portraits/men/5.jpg",
//                     "challenge": challengeController.text,
//                     "deadline": deadlineController.text,
//                     "status": "진행 중"
//                   });
//                 });
//                 Navigator.of(context).pop();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen> {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "creator": true,
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         {
//           "name": "유저1",
//           "avatar": "https://randomuser.me/api/portraits/men/1.jpg"
//         },
//         {
//           "name": "유저2",
//           "avatar": "https://randomuser.me/api/portraits/women/2.jpg"
//         },
//         {
//           "name": "유저3",
//           "avatar": "https://randomuser.me/api/portraits/men/3.jpg"
//         },
//       ],
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             _buildCreatorCard(tasks[0]),
//           ],
//         ),
//       ),
//     );
//   }

//   // 챌린지 생성자의 카드
//   Widget _buildCreatorCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: ExpansionTile(
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "챌린지 시작!",
//               style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//             const SizedBox(height: 8),
//             Text(task['title'],
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             Text("마감일: ${task['deadline']}"),
//             Text("보증금: ${task['deposit']}"),
//           ],
//         ),
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Text(
//               '챌린지 순서 볼래요',
//               style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//           ),
//           _buildDominoParticipants(task['followers']),
//         ],
//       ),
//     );
//   }

//   // 도미노 블록 애니메이션
//   Widget _buildDominoParticipants(List followers) {
//     return AnimationLimiter(
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: List.generate(followers.length, (index) {
//           final follower = followers[index];
//           return AnimationConfiguration.staggeredList(
//             position: index,
//             duration: const Duration(milliseconds: 500),
//             child: SlideAnimation(
//               horizontalOffset: 50.0,
//               child: FadeInAnimation(
//                 child: Transform.rotate(
//                   angle: pi / 12 * index, // 오른쪽으로 쓰러지는 도미노 효과
//                   child: Container(
//                     width: 80, // 세로로 긴 막대 형태
//                     height: 200,
//                     margin: const EdgeInsets.symmetric(horizontal: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.deepPurple.shade50,
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         BoxShadow(
//                             color: Colors.deepPurple.withOpacity(0.3),
//                             blurRadius: 10,
//                             offset: Offset(3, 6)),
//                       ],
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         CircleAvatar(
//                           radius: 30,
//                           backgroundImage: NetworkImage(follower['avatar']),
//                         ),
//                         const SizedBox(height: 16),
//                         RotatedBox(
//                           quarterTurns: 1, // 텍스트 가로 회전
//                           child: Text(
//                             follower['name'],
//                             style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.deepPurple),
//                           ),
//                         ),
//                         const Spacer(),
//                         Icon(Icons.check_circle,
//                             color: Colors.deepPurple, size: 28),
//                         const SizedBox(height: 12),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen> {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "creator": true,
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         {
//           "name": "유저1",
//           "avatar": "https://randomuser.me/api/portraits/men/1.jpg"
//         },
//         {
//           "name": "유저2",
//           "avatar": "https://randomuser.me/api/portraits/women/2.jpg"
//         },
//         {
//           "name": "유저3",
//           "avatar": "https://randomuser.me/api/portraits/men/3.jpg"
//         },
//       ],
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             _buildCreatorCard(tasks[0]),
//           ],
//         ),
//       ),
//     );
//   }

//   // 챌린지 생성자의 카드
//   Widget _buildCreatorCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: ExpansionTile(
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "챌린지 시작!",
//               style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//             const SizedBox(height: 8),
//             Text(task['title'],
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             Text("마감일: ${task['deadline']}"),
//             Text("보증금: ${task['deposit']}"),
//           ],
//         ),
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Text(
//               '챌린지 순서 볼래요',
//               style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//           ),
//           _buildDominoParticipants(task['followers']),
//         ],
//       ),
//     );
//   }

//   // 참여자 도미노 카드 애니메이션
//   Widget _buildDominoParticipants(List followers) {
//     return AnimationLimiter(
//       child: Column(
//         children: List.generate(followers.length, (index) {
//           final follower = followers[index];
//           return AnimationConfiguration.staggeredList(
//             position: index,
//             duration: const Duration(milliseconds: 500),
//             child: SlideAnimation(
//               horizontalOffset: 50.0,
//               child: FadeInAnimation(
//                 child: Transform.rotate(
//                   angle: -pi / 12 * index, // 도미노 쓰러짐 각도 조정
//                   child: Padding(
//                     padding: const EdgeInsets.only(bottom: 12),
//                     child: Container(
//                       width: double.infinity,
//                       height: 100,
//                       decoration: BoxDecoration(
//                         color: Colors.deepPurple.shade50,
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                               color: Colors.deepPurple.withOpacity(0.2),
//                               blurRadius: 6,
//                               offset: Offset(0, 3)),
//                         ],
//                       ),
//                       child: Row(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.all(12.0),
//                             child: CircleAvatar(
//                               radius: 35,
//                               backgroundImage: NetworkImage(follower['avatar']),
//                             ),
//                           ),
//                           Expanded(
//                             child: Text(
//                               follower['name'],
//                               style: TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.deepPurple),
//                             ),
//                           ),
//                           const Padding(
//                             padding: EdgeInsets.only(right: 12),
//                             child: Icon(Icons.check_circle,
//                                 color: Colors.deepPurple, size: 30),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen> {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "creator": true,
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         {
//           "name": "유저1",
//           "avatar": "https://randomuser.me/api/portraits/men/1.jpg"
//         },
//         {
//           "name": "유저2",
//           "avatar": "https://randomuser.me/api/portraits/women/2.jpg"
//         },
//         {
//           "name": "유저3",
//           "avatar": "https://randomuser.me/api/portraits/men/3.jpg"
//         },
//       ],
//     },
//     {
//       "creator": false,
//       "title": "매일 10페이지 책 읽기",
//       "deadline": "2025-02-15",
//       "deposit": "₩5,000",
//       "status": "완료",
//       "followers": [
//         {
//           "name": "유저A",
//           "avatar": "https://randomuser.me/api/portraits/women/4.jpg"
//         },
//         {
//           "name": "유저B",
//           "avatar": "https://randomuser.me/api/portraits/men/5.jpg"
//         },
//       ],
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: AnimationLimiter(
//         child: ListView.builder(
//           padding: const EdgeInsets.all(16),
//           itemCount: tasks.length,
//           itemBuilder: (context, index) {
//             final task = tasks[index];
//             return AnimationConfiguration.staggeredList(
//               position: index,
//               duration: const Duration(milliseconds: 500),
//               child: SlideAnimation(
//                 verticalOffset: 50.0,
//                 child: FadeInAnimation(
//                   child: Padding(
//                     padding: EdgeInsets.only(bottom: 20, left: index * 10.0),
//                     child: task['creator']
//                         ? _buildCreatorCard(task)
//                         : _buildDominoCard(task),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   // 최초 도미노 생성 유저의 챌린지 카드 (ExpansionTile 추가)
//   Widget _buildCreatorCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: ExpansionTile(
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "챌린지 시작!",
//               style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               task['title'],
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text("마감일: ${task['deadline']}"),
//             Text("보증금: ${task['deposit']}"),
//           ],
//         ),
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Text(
//               '챌린지 순서 볼래요',
//               style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//           ),
//           _buildDominoParticipants(task['followers']),
//         ],
//       ),
//     );
//   }

//   // 후속 도미노 카드 UI
//   Widget _buildDominoCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: Colors.deepPurple.shade100,
//           child: Icon(Icons.check, color: Colors.deepPurple),
//         ),
//         title: Text(task['title'],
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         subtitle: Text("마감일: ${task['deadline']}  | 보증금: ${task['deposit']}"),
//         trailing: Icon(
//             task['status'] == "완료" ? Icons.check_circle : Icons.access_time,
//             color: task['status'] == "완료" ? Colors.green : Colors.orange),
//       ),
//     );
//   }

//   // 챌린지 참여자들 도미노 애니메이션
//   Widget _buildDominoParticipants(List followers) {
//     return AnimationLimiter(
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: List.generate(followers.length, (index) {
//           final follower = followers[index];
//           return AnimationConfiguration.staggeredList(
//             position: index,
//             duration: const Duration(milliseconds: 400),
//             child: SlideAnimation(
//               horizontalOffset: 50.0,
//               child: FadeInAnimation(
//                 child: Transform.rotate(
//                   angle: index * 0.15, // 기울기 효과 적용 (도미노 쓰러짐 효과)
//                   child: Padding(
//                     padding: EdgeInsets.only(right: 10.0),
//                     child: Column(
//                       children: [
//                         CircleAvatar(
//                           radius: 32,
//                           backgroundImage: NetworkImage(follower['avatar']),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           follower['name'],
//                           style: const TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen> {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "creator": true,
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         {
//           "name": "유저1",
//           "avatar": "https://randomuser.me/api/portraits/men/1.jpg"
//         },
//         {
//           "name": "유저2",
//           "avatar": "https://randomuser.me/api/portraits/women/2.jpg"
//         },
//         {
//           "name": "유저3",
//           "avatar": "https://randomuser.me/api/portraits/men/3.jpg"
//         },
//       ],
//     },
//     {
//       "creator": false,
//       "title": "매일 10페이지 책 읽기",
//       "deadline": "2025-02-15",
//       "deposit": "₩5,000",
//       "status": "완료",
//       "followers": [
//         {
//           "name": "유저A",
//           "avatar": "https://randomuser.me/api/portraits/women/4.jpg"
//         },
//         {
//           "name": "유저B",
//           "avatar": "https://randomuser.me/api/portraits/men/5.jpg"
//         },
//       ],
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: AnimationLimiter(
//         child: ListView.builder(
//           padding: const EdgeInsets.all(16),
//           itemCount: tasks.length,
//           itemBuilder: (context, index) {
//             final task = tasks[index];
//             return AnimationConfiguration.staggeredList(
//               position: index,
//               duration: const Duration(milliseconds: 500),
//               child: SlideAnimation(
//                 verticalOffset: 50.0,
//                 child: FadeInAnimation(
//                   child: Padding(
//                     padding: EdgeInsets.only(bottom: 20, left: index * 10.0),
//                     child: task['creator']
//                         ? _buildCreatorCard(task)
//                         : _buildDominoCard(task),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   // 최초 도미노 생성 유저의 챌린지 카드 (ExpansionTile 추가)
//   Widget _buildCreatorCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: ExpansionTile(
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "챌린지 시작!",
//               style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               task['title'],
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text("마감일: ${task['deadline']}"),
//             Text("보증금: ${task['deposit']}"),
//           ],
//         ),
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Text(
//               '챌린지 순서 볼래요',
//               style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//           ),
//           _buildDominoParticipants(task['followers']),
//         ],
//       ),
//     );
//   }

//   // 후속 도미노 카드 UI
//   Widget _buildDominoCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: Colors.deepPurple.shade100,
//           child: Icon(Icons.check, color: Colors.deepPurple),
//         ),
//         title: Text(task['title'],
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         subtitle: Text("마감일: ${task['deadline']}  | 보증금: ${task['deposit']}"),
//         trailing: Icon(
//             task['status'] == "완료" ? Icons.check_circle : Icons.access_time,
//             color: task['status'] == "완료" ? Colors.green : Colors.orange),
//       ),
//     );
//   }

//   // 챌린지 참여자들 도미노 애니메이션
//   Widget _buildDominoParticipants(List followers) {
//     return AnimationLimiter(
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: List.generate(followers.length, (index) {
//           final follower = followers[index];
//           return AnimationConfiguration.staggeredList(
//             position: index,
//             duration: const Duration(milliseconds: 400),
//             child: SlideAnimation(
//               horizontalOffset: 50.0,
//               child: FadeInAnimation(
//                 child: Transform.rotate(
//                   angle: index * 0.15, // 기울기 효과 적용 (도미노 쓰러짐 효과)
//                   child: Padding(
//                     padding: EdgeInsets.only(right: 10.0),
//                     child: Column(
//                       children: [
//                         CircleAvatar(
//                           radius: 32,
//                           backgroundImage: NetworkImage(follower['avatar']),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           follower['name'],
//                           style: const TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen> {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "creator": true,
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         {
//           "name": "유저1",
//           "avatar": "https://randomuser.me/api/portraits/men/1.jpg"
//         },
//         {
//           "name": "유저2",
//           "avatar": "https://randomuser.me/api/portraits/women/2.jpg"
//         },
//         {
//           "name": "유저3",
//           "avatar": "https://randomuser.me/api/portraits/men/3.jpg"
//         },
//       ],
//     },
//     {
//       "creator": false,
//       "title": "매일 10페이지 책 읽기",
//       "deadline": "2025-02-15",
//       "deposit": "₩5,000",
//       "status": "완료",
//       "followers": [
//         {
//           "name": "유저A",
//           "avatar": "https://randomuser.me/api/portraits/women/4.jpg"
//         },
//         {
//           "name": "유저B",
//           "avatar": "https://randomuser.me/api/portraits/men/5.jpg"
//         },
//       ],
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: AnimationLimiter(
//         child: ListView.builder(
//           padding: const EdgeInsets.all(16),
//           itemCount: tasks.length,
//           itemBuilder: (context, index) {
//             final task = tasks[index];
//             return AnimationConfiguration.staggeredList(
//               position: index,
//               duration: const Duration(milliseconds: 500),
//               child: SlideAnimation(
//                 verticalOffset: 50.0,
//                 child: FadeInAnimation(
//                   child: Transform.rotate(
//                     angle: index * 0.1, // 기울기 적용
//                     child: Padding(
//                       padding: EdgeInsets.only(bottom: 20, left: index * 10.0),
//                       child: task['creator']
//                           ? _buildCreatorCard(task)
//                           : _buildDominoCard(task),
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   // 최초 도미노 생성 유저의 챌린지 카드
//   Widget _buildCreatorCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "챌린지 시작!",
//               style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               task['title'],
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text("마감일: ${task['deadline']}"),
//             Text("보증금: ${task['deposit']}"),
//             const SizedBox(height: 12),
//             _buildParticipants(task['followers']),
//           ],
//         ),
//       ),
//     );
//   }

//   // 후속 도미노 카드 UI
//   Widget _buildDominoCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: Colors.deepPurple.shade100,
//           child: Icon(Icons.check, color: Colors.deepPurple),
//         ),
//         title: Text(task['title'],
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         subtitle: Text("마감일: ${task['deadline']}  | 보증금: ${task['deposit']}"),
//         trailing: Icon(
//             task['status'] == "완료" ? Icons.check_circle : Icons.access_time,
//             color: task['status'] == "완료" ? Colors.green : Colors.orange),
//       ),
//     );
//   }

//   // 참여 유저 표시
//   Widget _buildParticipants(List followers) {
//     return Wrap(
//       spacing: 8.0,
//       children: followers.map<Widget>((follower) {
//         return Column(
//           children: [
//             CircleAvatar(
//               radius: 24,
//               backgroundImage: NetworkImage(follower['avatar']),
//             ),
//             const SizedBox(height: 4),
//             Text(follower['name'], style: const TextStyle(fontSize: 12)),
//           ],
//         );
//       }).toList(),
//     );
//   }
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen>
//     with SingleTickerProviderStateMixin {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "creator": true,
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         {
//           "name": "유저1",
//           "avatar": "https://randomuser.me/api/portraits/men/1.jpg"
//         },
//         {
//           "name": "유저2",
//           "avatar": "https://randomuser.me/api/portraits/women/2.jpg"
//         },
//         {
//           "name": "유저3",
//           "avatar": "https://randomuser.me/api/portraits/men/3.jpg"
//         },
//       ],
//     },
//     {
//       "creator": false,
//       "title": "매일 10페이지 책 읽기",
//       "deadline": "2025-02-15",
//       "deposit": "₩5,000",
//       "status": "완료",
//       "followers": [
//         {
//           "name": "유저A",
//           "avatar": "https://randomuser.me/api/portraits/women/4.jpg"
//         },
//         {
//           "name": "유저B",
//           "avatar": "https://randomuser.me/api/portraits/men/5.jpg"
//         },
//       ],
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: AnimationLimiter(
//         child: ListView.builder(
//           padding: const EdgeInsets.all(16),
//           itemCount: tasks.length,
//           itemBuilder: (context, index) {
//             final task = tasks[index];
//             return AnimationConfiguration.staggeredList(
//               position: index,
//               duration: const Duration(milliseconds: 500),
//               child: SlideAnimation(
//                 verticalOffset: 50.0,
//                 child: FlipAnimation(
//                   //  SlideAnimation(
//                   // RotationAnimation(
//                   // turns: index % 2 == 0 ? 0.1 : -0.1,  // 도미노 기울기 효과
//                   child: Padding(
//                     padding: EdgeInsets.only(bottom: 20, left: index * 10.0),
//                     child: task['creator']
//                         ? _buildCreatorCard(task)
//                         : _buildDominoCard(task, index),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   // 최초 도미노 생성 유저의 챌린지 카드
//   Widget _buildCreatorCard(Map<String, dynamic> task) {
//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "챌린지 시작!",
//               style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               task['title'],
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text("마감일: ${task['deadline']}"),
//             Text("보증금: ${task['deposit']}"),
//             const SizedBox(height: 12),
//             _buildParticipants(task['followers']),
//           ],
//         ),
//       ),
//     );
//   }

//   // 후속 도미노 카드 UI
//   Widget _buildDominoCard(Map<String, dynamic> task, int index) {
//     return Transform(
//       transform: Matrix4.rotationZ(index * 0.05), // 점진적 기울기 추가
//       alignment: Alignment.centerLeft,
//       child: Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         child: ListTile(
//           leading: CircleAvatar(
//             backgroundColor: Colors.deepPurple.shade100,
//             child: Icon(Icons.check, color: Colors.deepPurple),
//           ),
//           title: Text(task['title'],
//               style:
//                   const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           subtitle: Text("마감일: ${task['deadline']}  | 보증금: ${task['deposit']}"),
//           trailing: Icon(
//               task['status'] == "완료" ? Icons.check_circle : Icons.access_time,
//               color: task['status'] == "완료" ? Colors.green : Colors.orange),
//         ),
//       ),
//     );
//   }

//   // 참여 유저 표시
//   Widget _buildParticipants(List followers) {
//     return Wrap(
//       spacing: 8.0,
//       children: followers.map<Widget>((follower) {
//         return Column(
//           children: [
//             CircleAvatar(
//               radius: 24,
//               backgroundImage: NetworkImage(follower['avatar']),
//             ),
//             const SizedBox(height: 4),
//             Text(follower['name'], style: const TextStyle(fontSize: 12)),
//           ],
//         );
//       }).toList(),
//     );
//   }
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen> {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         {
//           "name": "유저1",
//           "time": "2025-01-21 10:00 AM",
//           "avatar": "https://randomuser.me/api/portraits/men/1.jpg"
//         },
//         {
//           "name": "유저2",
//           "time": "2025-01-22 12:30 PM",
//           "avatar": "https://randomuser.me/api/portraits/women/2.jpg"
//         },
//         {
//           "name": "유저3",
//           "time": "2025-01-23 05:15 PM",
//           "avatar": "https://randomuser.me/api/portraits/men/3.jpg"
//         },
//       ],
//     },
//     {
//       "title": "매일 10페이지 책 읽기",
//       "deadline": "2025-02-15",
//       "deposit": "₩5,000",
//       "status": "완료",
//       "followers": [
//         {
//           "name": "유저A",
//           "time": "2025-01-21 08:30 AM",
//           "avatar": "https://randomuser.me/api/portraits/women/4.jpg"
//         },
//         {
//           "name": "유저B",
//           "time": "2025-01-22 03:00 PM",
//           "avatar": "https://randomuser.me/api/portraits/men/5.jpg"
//         },
//       ],
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: tasks.length,
//         itemBuilder: (context, index) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8),
//             child: _buildTaskCard(tasks[index]),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildTaskCard(Map<String, dynamic> task) {
//     return ExpansionTile(
//       initiallyExpanded: false,
//       leading: Icon(
//         task['status'] == "완료" ? Icons.check_circle : Icons.pending,
//         color: task['status'] == "완료" ? Colors.green : Colors.orange,
//       ),
//       title: Text(
//         task['title'],
//         style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//       ),
//       subtitle: Text("마감일: ${task['deadline']}  보증금: ${task['deposit']}"),
//       children: [
//         _buildParticipantHistory(task['followers']),
//         Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: ElevatedButton(
//             onPressed: () {},
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.deepPurple,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//             ),
//             child: const Text("참여하기", style: TextStyle(color: Colors.white)),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildParticipantHistory(List followers) {
//     return Column(
//       children: [
//         const Padding(
//           padding: EdgeInsets.all(8.0),
//           child: Text(
//             "참여 히스토리",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//         ),
//         Column(
//           children: followers.asMap().entries.map((entry) {
//             int index = entry.key;
//             var follower = entry.value;
//             return Column(
//               children: [
//                 ListTile(
//                   leading: CircleAvatar(
//                     backgroundImage: NetworkImage(follower['avatar']),
//                   ),
//                   title: Text(follower['name']),
//                   subtitle: Text(follower['time']),
//                 ),
//                 if (index < followers.length - 1)
//                   Padding(
//                     padding: const EdgeInsets.only(left: 32.0),
//                     child: Container(
//                       height: 30,
//                       width: 2,
//                       color: Colors.grey.shade400,
//                     ),
//                   ),
//               ],
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }
// }

// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: DoDominoScreen(),
//   ));
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   bool isAnimating = false;

//   final List<Map<String, dynamic>> tasks = [
//     {
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         "https://randomuser.me/api/portraits/men/1.jpg",
//         "https://randomuser.me/api/portraits/women/2.jpg",
//         "https://randomuser.me/api/portraits/men/3.jpg"
//       ],
//     },
//     {
//       "title": "매일 10페이지 책 읽기",
//       "deadline": "2025-02-15",
//       "deposit": "₩5,000",
//       "status": "완료",
//       "followers": [
//         "https://randomuser.me/api/portraits/women/4.jpg",
//         "https://randomuser.me/api/portraits/men/5.jpg",
//       ],
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1200),
//     );
//   }

//   void _startDominoEffect() {
//     if (!isAnimating) {
//       setState(() {
//         isAnimating = true;
//       });
//       _controller.forward(from: 0.0).then((_) {
//         setState(() {
//           isAnimating = false;
//         });
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   Widget buildTaskCard(Map<String, dynamic> task, int index) {
//     return AnimatedBuilder(
//       animation: _controller,
//       builder: (context, child) {
//         double angle = (index * 0.1) * (_controller.value);
//         return Transform(
//           alignment: Alignment.centerLeft,
//           transform: Matrix4.rotationZ(angle * pi / 6),
//           child: child,
//         );
//       },
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//         elevation: 3,
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(task['title'],
//                   style: const TextStyle(
//                       fontSize: 20, fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               Text("마감일: ${task['deadline']}",
//                   style: const TextStyle(color: Colors.grey)),
//               Text("보증금: ${task['deposit']}",
//                   style: const TextStyle(color: Colors.grey)),
//               Text("상태: ${task['status']}",
//                   style: TextStyle(
//                       color: task['status'] == "완료"
//                           ? Colors.green
//                           : Colors.orange)),
//               const SizedBox(height: 12),
//               buildUserList(task['followers']),
//               const SizedBox(height: 12),
//               ElevatedButton(
//                 onPressed: () => _showJoinDialog(task),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.deepPurple,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                 ),
//                 child:
//                     const Text("참여하기", style: TextStyle(color: Colors.white)),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildUserList(List<String> followers) {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: followers.map((avatar) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 6),
//             child: CircleAvatar(
//               radius: 30,
//               backgroundColor: Colors.deepPurple.shade100,
//               child: CircleAvatar(
//                 radius: 28,
//                 backgroundImage: NetworkImage(avatar),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.play_arrow),
//             onPressed: _startDominoEffect,
//           )
//         ],
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: tasks.length,
//         itemBuilder: (context, index) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8),
//             child: buildTaskCard(tasks[index], index),
//           );
//         },
//       ),
//     );
//   }

//   void _showJoinDialog(Map<String, dynamic> task) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("참여하기 - ${task['title']}"),
//           content: const Text("이 목표에 참여하시겠습니까? 보증금이 차감됩니다."),
//           actions: [
//             TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text('취소')),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   task['followers'].add(
//                       "https://randomuser.me/api/portraits/men/${task['followers'].length + 6}.jpg");
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('참여'),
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
//     home: DoDominoScreen(),
//   ));
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen> {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": [
//         "https://randomuser.me/api/portraits/men/1.jpg",
//         "https://randomuser.me/api/portraits/women/2.jpg",
//         "https://randomuser.me/api/portraits/men/3.jpg"
//       ],
//     },
//     {
//       "title": "매일 10페이지 책 읽기",
//       "deadline": "2025-02-15",
//       "deposit": "₩5,000",
//       "status": "완료",
//       "followers": [
//         "https://randomuser.me/api/portraits/women/4.jpg",
//         "https://randomuser.me/api/portraits/men/5.jpg",
//       ],
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.add),
//             onPressed: () => _showAddTaskDialog(),
//           )
//         ],
//       ),
//       body: buildBody(),
//     );
//   }

//   Widget buildBody() {
//     return ListView.builder(
//       padding: const EdgeInsets.all(16),
//       itemCount: tasks.length,
//       itemBuilder: (context, index) {
//         final task = tasks[index];
//         return Card(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//           elevation: 3,
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(task['title'],
//                     style: const TextStyle(
//                         fontSize: 20, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 8),
//                 Text("마감일: ${task['deadline']}",
//                     style: const TextStyle(color: Colors.grey)),
//                 Text("보증금: ${task['deposit']}",
//                     style: const TextStyle(color: Colors.grey)),
//                 Text("상태: ${task['status']}",
//                     style: TextStyle(
//                         color: task['status'] == "완료"
//                             ? Colors.green
//                             : Colors.orange)),
//                 const SizedBox(height: 12),
//                 buildUserList(task['followers']),
//                 const SizedBox(height: 12),
//                 ElevatedButton(
//                   onPressed: () => _showJoinDialog(task),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepPurple,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                   ),
//                   child:
//                       const Text("참여하기", style: TextStyle(color: Colors.white)),
//                 )
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   // 참여 유저 리스트 UI
//   Widget buildUserList(List<String> followers) {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: followers.map((avatar) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 6),
//             child: CircleAvatar(
//               radius: 30,
//               backgroundColor: Colors.deepPurple.shade100,
//               child: CircleAvatar(
//                 radius: 28,
//                 backgroundImage: NetworkImage(avatar),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   void _showAddTaskDialog() {
//     TextEditingController titleController = TextEditingController();
//     TextEditingController depositController = TextEditingController();
//     TextEditingController deadlineController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('새 목표 추가'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                   controller: titleController,
//                   decoration: const InputDecoration(labelText: '할 일')),
//               TextField(
//                   controller: deadlineController,
//                   decoration:
//                       const InputDecoration(labelText: '마감일 (예: 2025-01-30)')),
//               TextField(
//                   controller: depositController,
//                   decoration: const InputDecoration(labelText: '보증금 (₩)')),
//             ],
//           ),
//           actions: [
//             TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text('취소')),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   tasks.add({
//                     "title": titleController.text,
//                     "deadline": deadlineController.text,
//                     "deposit": "₩${depositController.text}",
//                     "status": "진행 중",
//                     "followers": [],
//                   });
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('추가'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _showJoinDialog(Map<String, dynamic> task) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("참여하기 - ${task['title']}"),
//           content: const Text("이 목표에 참여하시겠습니까? 보증금이 차감됩니다."),
//           actions: [
//             TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text('취소')),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   task['followers'].add(
//                       "https://randomuser.me/api/portraits/men/${task['followers'].length + 6}.jpg");
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('참여'),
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
//     home: DoDominoScreen(),
//   ));
// }

// class DoDominoScreen extends StatefulWidget {
//   const DoDominoScreen({super.key});

//   @override
//   _DoDominoScreenState createState() => _DoDominoScreenState();
// }

// class _DoDominoScreenState extends State<DoDominoScreen> {
//   final List<Map<String, dynamic>> tasks = [
//     {
//       "title": "매일 30분 운동하기",
//       "deadline": "2025-01-30",
//       "deposit": "₩10,000",
//       "status": "진행 중",
//       "followers": 3
//     },
//     {
//       "title": "매일 10페이지 책 읽기",
//       "deadline": "2025-02-15",
//       "deposit": "₩5,000",
//       "status": "완료",
//       "followers": 5
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Do! Domino"),
//         backgroundColor: Colors.deepPurple,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.add),
//             onPressed: () => _showAddTaskDialog(),
//           )
//         ],
//       ),
//       body: buildBody(),
//     );
//   }

//   // 메인 리스트 화면 구성
//   Widget buildBody() {
//     return ListView.builder(
//       padding: const EdgeInsets.all(16),
//       itemCount: tasks.length,
//       itemBuilder: (context, index) {
//         final task = tasks[index];
//         return Card(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//           elevation: 3,
//           child: ListTile(
//             title: Text(task['title'],
//                 style:
//                     const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("마감일: ${task['deadline']}"),
//                 Text("보증금: ${task['deposit']}"),
//                 Text("상태: ${task['status']}",
//                     style: TextStyle(
//                         color: task['status'] == "완료"
//                             ? Colors.green
//                             : Colors.orange)),
//               ],
//             ),
//             trailing: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Icon(Icons.group, color: Colors.deepPurple),
//                 Text("${task['followers']} 참여"),
//               ],
//             ),
//             onTap: () => _showJoinDialog(task),
//           ),
//         );
//       },
//     );
//   }

//   // 목표 생성 다이얼로그
//   void _showAddTaskDialog() {
//     TextEditingController titleController = TextEditingController();
//     TextEditingController depositController = TextEditingController();
//     TextEditingController deadlineController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('새 목표 추가'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                 controller: titleController,
//                 decoration: const InputDecoration(labelText: '할 일'),
//               ),
//               TextField(
//                 controller: deadlineController,
//                 decoration:
//                     const InputDecoration(labelText: '마감일 (예: 2025-01-30)'),
//               ),
//               TextField(
//                 controller: depositController,
//                 decoration: const InputDecoration(labelText: '보증금 (₩)'),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('취소'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   tasks.add({
//                     "title": titleController.text,
//                     "deadline": deadlineController.text,
//                     "deposit": "₩${depositController.text}",
//                     "status": "진행 중",
//                     "followers": 0
//                   });
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('추가'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // 참여 다이얼로그
//   void _showJoinDialog(Map<String, dynamic> task) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("참여하기 - ${task['title']}"),
//           content: const Text("이 목표에 참여하시겠습니까? 보증금이 차감됩니다."),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('취소'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   task['followers'] += 1;
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('참여'),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
