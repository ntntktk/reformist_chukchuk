import 'package:flutter/material.dart';

import 'package:lms_app/_legacy/_ideation/ui/model/InterestModel.dart';
import 'package:lms_app/_legacy/_ideation/ui/service/interest.dart';
// import 'firebase_service.dart';
// import 'interest_model.dart';

class InterestSelectionScreen extends StatefulWidget {
  const InterestSelectionScreen({super.key});

  @override
  _InterestSelectionScreenState createState() =>
      _InterestSelectionScreenState();
}

class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
  final InterestFirebaseService _firebaseService = InterestFirebaseService();
  List<InterestModel> interests = [];
  Set<String> selectedInterests = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInterests();
  }

  /// 관심사 불러오기
  void _loadInterests() async {
    List<InterestModel> fetchedInterests =
        await _firebaseService.getInterests();
    setState(() {
      interests = fetchedInterests;
      isLoading = false;
    });
  }

  /// 관심사 저장하기
  void _saveInterests() {
    String userId = "testUser123"; // 실제 유저 ID 사용해야 함
    _firebaseService.saveUserInterests(userId, selectedInterests.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
      ),
      body: buildBody(),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: _saveInterests,
          child: Text(
            "다음",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            minimumSize: Size(double.infinity, 50),
          ),
        ),
      ),
    );
  }

  Widget buildBody() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text(
            "어떤 주제에\n관심 있으신가요?",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          isLoading
              ? Center(child: CircularProgressIndicator())
              : Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: interests.map((interest) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (selectedInterests.contains(interest.name)) {
                            selectedInterests.remove(interest.name);
                          } else {
                            selectedInterests.add(interest.name);
                          }
                        });
                      },
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: selectedInterests.contains(interest.name)
                              ? Colors.black
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          interest.name,
                          style: TextStyle(
                            color: selectedInterests.contains(interest.name)
                                ? Colors.white
                                : Colors.black,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {},
            child: Text("+ 주제 제한하기"),
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
              textStyle: TextStyle(fontSize: 16),
            ),
          )
        ],
      ),
    );
  }
}

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: InterestSelectionScreen(),
//     );
//   }
// }

// class InterestSelectionScreen extends StatefulWidget {
//   const InterestSelectionScreen({super.key});

//   @override
//   _InterestSelectionScreenState createState() =>
//       _InterestSelectionScreenState();
// }

// class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
//   List<String> interests = [
//     "국내 여행",
//     "해외 여행",
//     "문화생활",
//     "커피",
//     "미식",
//     "건축",
//     "아웃도어",
//     "워크스페이스",
//     "술",
//     "반려",
//     "차"
//   ];

//   Set<String> selectedInterests = {};

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {},
//         ),
//         backgroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: buildBody(),
//       bottomNavigationBar: Padding(
//         padding: EdgeInsets.all(16),
//         child: ElevatedButton(
//           onPressed: () {},
//           child: Text(
//             "다음",
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.black,
//             foregroundColor: Colors.white,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//             minimumSize: Size(double.infinity, 50),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildBody() {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(height: 10),
//           Text(
//             "어떤 주제에\n관심 있으신가요?",
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 20),
//           Wrap(
//             spacing: 10,
//             runSpacing: 10,
//             children: interests.map((interest) {
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     if (selectedInterests.contains(interest)) {
//                       selectedInterests.remove(interest);
//                     } else {
//                       selectedInterests.add(interest);
//                     }
//                   });
//                 },
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                   decoration: BoxDecoration(
//                     color: selectedInterests.contains(interest)
//                         ? Colors.black
//                         : Colors.grey[200],
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     interest,
//                     style: TextStyle(
//                       color: selectedInterests.contains(interest)
//                           ? Colors.white
//                           : Colors.black,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//           SizedBox(height: 20),
//           TextButton(
//             onPressed: () {},
//             child: Text("+ 주제 제한하기"),
//             style: TextButton.styleFrom(
//               foregroundColor: Colors.black,
//               textStyle: TextStyle(fontSize: 16),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
