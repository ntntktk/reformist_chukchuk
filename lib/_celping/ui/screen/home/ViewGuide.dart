import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:lms_app/_celping/data/banner/banner.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'bannerservice.dart';

class ViewGuide extends StatefulWidget {
  final Function navigation;

  const ViewGuide({Key? key, required this.navigation}) : super(key: key);

  @override
  _ViewGuideState createState() => _ViewGuideState();
}

class _ViewGuideState extends State<ViewGuide> {
  List<dynamic> guideList = [];

  @override
  void initState() {
    super.initState();
    fetchGuides();
  }

  // 배너 데이터 가져오기
  Future<void> fetchGuides() async {
    try {
      final response =
          await BannerService(apiClient: ApiClient()).getBanner('GUIDE', 100);
      setState(() {
        guideList = response?.data['content'] ?? [];
      });
    } catch (e) {
      print("배너 데이터를 가져오는 중 오류 발생: $e");
    }
  }

  // 가이드 카드 UI
  Widget buildGuideCard(BuildContext context, Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/ViewBannerComponentDetail',
          arguments: {'banner': item, 'from': 'GUIDE'},
        );
      },
      child: Container(
        margin: const EdgeInsets.only(top: 16, right: 8),
        width: (MediaQuery.of(context).size.width - 40) / 2,
        height: 153.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: Image.network(
                item['bannerUrl'] ?? 'assets/home/direction.png',
                height: 111.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item['title'] ?? '',
              style: TextStyle(fontSize: 14.sp, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }

  // 화면의 주요 UI 구성
  Widget buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '총 ${guideList.length}개의 가이드',
            style: TextStyle(fontSize: 14.sp, color: Colors.black),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 8,
                childAspectRatio: 168 / 153,
              ),
              itemCount: guideList.length,
              itemBuilder: (context, index) {
                return buildGuideCard(context, guideList[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('셀핑가이드'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: buildBody(context),
    );
  }
}

// class ViewGuide extends StatefulWidget {
//   @override
//   _ViewGuideState createState() => _ViewGuideState();
// }

// class _ViewGuideState extends State<ViewGuide> {
//   List<Map<String, dynamic>> guideList = []; // 가이드 데이터 리스트

//   @override
//   void initState() {
//     super.initState();
//     _initializeGuideList();
//   }

//   Future<void> _initializeGuideList() async {
//     // 서버에서 가이드 데이터를 불러오는 함수 (현재는 Mock 데이터 사용)
//     final mockData = [
//       {
//         "idx": 0,
//         "title": "퀵셀핑 vs 일반셀핑\n무엇이 다른가요?",
//         "bannerUrl": null,
//       },
//       {
//         "idx": 1,
//         "title": "이용권 셀피는 어떻게\n사용되나요?",
//         "bannerUrl": null,
//       },
//       {
//         "idx": 2,
//         "title": "셀핑 가이드를\n확인해보세요.",
//         "bannerUrl": "https://via.placeholder.com/150",
//       },
//     ];

//     setState(() {
//       guideList = mockData;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text("셀핑가이드",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 16),
//               Text(
//                 "총 ${guideList.length}개의 가이드",
//                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//               ),
//               SizedBox(height: 16),

//               // 가이드 리스트 그리드뷰
//               Expanded(
//                 child: GridView.builder(
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2, // 열 개수
//                     crossAxisSpacing: 8, // 열 간 간격
//                     mainAxisSpacing: 16, // 행 간 간격
//                     childAspectRatio: (screenWidth / 2) / 153, // 아이템 비율
//                   ),
//                   itemCount: guideList.length,
//                   itemBuilder: (context, index) {
//                     final item = guideList[index];
//                     return GestureDetector(
//                       onTap: () {
//                         Navigator.pushNamed(
//                           context,
//                           '/ViewBannerComponentDetail',
//                           arguments: {"banner": item, "from": "GUIDE"},
//                         );
//                       },
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // 배너 이미지
//                           Container(
//                             width: (screenWidth - 16 * 2 - 8) / 2,
//                             height: 111,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(13),
//                               image: DecorationImage(
//                                 image: item["bannerUrl"] != null
//                                     ? NetworkImage(item["bannerUrl"])
//                                     : AssetImage("assets/home/direction.png")
//                                         as ImageProvider,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: 6),

//                           // 제목 텍스트
//                           Text(
//                             item["title"],
//                             style:
//                                 TextStyle(fontSize: 14, color: Colors.black87),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
