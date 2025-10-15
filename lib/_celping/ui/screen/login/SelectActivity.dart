import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:lms_app/_celping/ui/widget/SelectFavorite.dart';
// import 'select_favorite.dart';
// import 'auth_service.dart'; // AuthService import

class SelectActivity extends StatefulWidget {
  // final AuthService authService;

  const SelectActivity({
    Key? key,
    // required this.authService,
  }) : super(key: key);

  @override
  _SelectActivityState createState() => _SelectActivityState();
}

class _SelectActivityState extends State<SelectActivity> {
  bool processing = false;
  bool btnAble = false;
  List<Map<String, dynamic>> selectedFavorites = [];
  late AuthService _authService;

  @override
  void initState() {
    super.initState();
    _authService = AuthService(apiClient: ApiClient());
    // widget.authService;
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final response =
          await _authService.getCelperByIdx(1); // Replace with actual user ID
      if (response != null && response.statusCode == 200) {
        final data = response.data['celperLargeActivities'] ?? [];
        _initializeSelectedFavorites(data);
      } else {
        _showAlert("Error", "Failed to load user data.");
      }
    } catch (e) {
      _showAlert("Error", "An error occurred while fetching user data.");
    }
  }

  void _initializeSelectedFavorites(List<dynamic> data) {
    setState(() {
      for (var activity in data) {
        selectedFavorites.add({
          "name": activity['content'],
          "selected": true,
        });
      }
    });
  }

  void checkClickList(List<Map<String, dynamic>> list) {
    final selectedList = list.where((item) => item["selected"]).toList();
    setState(() {
      btnAble = selectedList.length == 5;
    });
  }

  void onSelectedFavoriteChange(List<Map<String, dynamic>> list) {
    setState(() {
      selectedFavorites = list;
    });
  }

  Future<void> onClickNextButton() async {
    if (processing) return;

    setState(() {
      processing = true;
    });

    if (selectedFavorites.where((item) => item["selected"]).length != 5) {
      _showAlert("Error", "Please select exactly 5 activities.");
      setState(() {
        processing = false;
      });
      return;
    }

    await Future.delayed(const Duration(seconds: 2));
    Navigator.of(context).pushReplacementNamed('/CelpingIntro');
  }

  void _showAlert(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Select Activities"),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => context.pop(),
            // Navigator.of(context).pop(),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Expanded(
                child: SelectFavorite(
                  selectedFavorites: selectedFavorites,
                  onSelectedFavoriteChange: onSelectedFavoriteChange,
                  checkClickList: checkClickList,
                ),
              ),
              ElevatedButton(
                onPressed: btnAble ? onClickNextButton : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: btnAble ? Colors.blueAccent : Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Next",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class SelectActivity extends StatefulWidget {
//   @override
//   _SelectActivityState createState() => _SelectActivityState();
// }

// class _SelectActivityState extends State<SelectActivity> {
//   bool processing = false; // 로딩 상태
//   bool btnAble = false; // 버튼 활성화 여부
//   bool firstStart = true; // 초기 상태 확인
//   List<Map<String, dynamic>> selectedFavorites = []; // 선택된 관심 분야 리스트
//   List<Map<String, dynamic>> favoriteList = [
//     {"name": "교육/강의", "selected": false},
//     {"name": "번역/통역", "selected": false},
//     {"name": "디자인/개발", "selected": false},
//     {"name": "상담/코칭", "selected": false},
//     {"name": "이벤트/행사", "selected": false},
//     {"name": "기타", "selected": false},
//   ]; // 관심 분야 리스트

//   // 완료 버튼 클릭 시 동작
//   Future<void> onClickNextButton() async {
//     if (processing) return;

//     setState(() {
//       processing = true;
//     });

//     final selectedList =
//         favoriteList.where((item) => item["selected"]).toList();

//     if (selectedList.length != 5) {
//       _showAlert("오류", "5개를 선택해주세요.");
//       setState(() {
//         processing = false;
//       });
//       return;
//     }

//     // 서버에 선택된 관심 분야 전달 (시뮬레이션)
//     await Future.delayed(Duration(seconds: 2));

//     // 다음 화면으로 이동
//     Navigator.of(context).pushReplacementNamed('/CelpingIntro');
//   }

//   // 선택된 리스트 확인
//   void checkClickList() {
//     final selectedList =
//         favoriteList.where((item) => item["selected"]).toList();

//     setState(() {
//       btnAble = selectedList.length == 5;
//     });
//   }

//   // 알림창 표시
//   void _showAlert(String title, String message) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(title),
//         content: Text(message),
//         actions: [
//           TextButton(
//             child: Text("확인"),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: firstStart ? Color(0xFF736BAF) : Colors.white,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // 닫기 버튼
//             Positioned(
//               top: 50,
//               right: 16,
//               child: IconButton(
//                 icon: Icon(Icons.close, color: Colors.white),
//                 onPressed: () {
//                   _showAlert("홈으로 이동", "추가 정보를 등록하시면 CELPY를 받을 수 있습니다.");
//                 },
//               ),
//             ),

//             // 메인 콘텐츠
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 32.0),
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: 40),
//                     Text(
//                       "관심 있는 활동을 선택해주세요.",
//                       style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white),
//                     ),
//                     SizedBox(height: 20),

//                     // 관심 분야 선택
//                     Wrap(
//                       spacing: 10,
//                       runSpacing: 10,
//                       children: List.generate(favoriteList.length, (index) {
//                         final item = favoriteList[index];
//                         return ChoiceChip(
//                           label: Text(item["name"]),
//                           selected: item["selected"],
//                           onSelected: (selected) {
//                             setState(() {
//                               favoriteList[index]["selected"] = selected;
//                             });
//                             checkClickList();
//                           },
//                           selectedColor: Colors.blueAccent,
//                           labelStyle: TextStyle(
//                             color:
//                                 item["selected"] ? Colors.white : Colors.black,
//                           ),
//                           backgroundColor: Colors.grey[200],
//                         );
//                       }),
//                     ),

//                     SizedBox(height: 100),

//                     // 완료 버튼
//                     ElevatedButton(
//                       onPressed: btnAble ? onClickNextButton : null,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor:
//                             btnAble ? Colors.blueAccent : Colors.grey,
//                         // primary: btnAble ? Colors.blueAccent : Colors.grey,
//                         padding: EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "5 CELPY 받고 다음단계로 이동",
//                           style: TextStyle(fontSize: 14, color: Colors.white),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // 첫 화면 안내 메시지
//             if (firstStart)
//               GestureDetector(
//                 onTap: () => setState(() => firstStart = false),
//                 child: Container(
//                   color: Colors.black.withOpacity(0.7),
//                   child: Center(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(
//                           "셀핑회원이 되신 것을 축하합니다!",
//                           style: TextStyle(fontSize: 16, color: Colors.white),
//                           textAlign: TextAlign.center,
//                         ),
//                         SizedBox(height: 16),
//                         ElevatedButton(
//                           onPressed: () => setState(() => firstStart = false),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.white,
//                             // primary: Colors.white,
//                             padding: EdgeInsets.symmetric(
//                                 vertical: 16, horizontal: 32),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                           child: Text(
//                             "시작하기",
//                             style: TextStyle(
//                                 fontSize: 14, color: Colors.blueAccent),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
