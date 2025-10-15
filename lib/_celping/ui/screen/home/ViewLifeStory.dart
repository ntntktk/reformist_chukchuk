import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/banner/banner.dart';
// import 'package:your_app/services/banner_service.dart';

class ViewLifeStory extends StatefulWidget {
  const ViewLifeStory({Key? key}) : super(key: key);

  @override
  State<ViewLifeStory> createState() => _ViewLifeStoryState();
}

class _ViewLifeStoryState extends State<ViewLifeStory> {
  List<dynamic> lifeStory = [];

  @override
  void initState() {
    super.initState();
    _initLifeStory();
  }

  /// 초기화: BannerService에서 LIFE 스토리 가져오기
  Future<void> _initLifeStory() async {
    try {
      final response =
          await BannerService(apiClient: apiClient).getBanner('LIFE', 100);
      if (response != null && response.data['content'] != null) {
        setState(() {
          lifeStory = response.data['content'];
        });
      }
    } catch (e) {
      print('Error fetching LIFE stories: $e');
    }
  }

  /// Body 위젯 빌드 함수
  Widget buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, left: 16, right: 15),
          child: Text(
            '총 ${lifeStory.length}개의 스토리',
            style: const TextStyle(fontSize: 14, color: Colors.black),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: lifeStory.length,
            itemBuilder: (context, index) {
              final item = lifeStory[index];
              return GestureDetector(
                onTap: () => Navigator.pushNamed(
                  context,
                  '/viewBannerComponentDetail',
                  arguments: {'banner': item, 'from': 'LIFE'},
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(13),
                        child: Image.network(
                          item['bannerUrl'] ??
                              'https://via.placeholder.com/206', // 대체 이미지
                          width: double.infinity,
                          height: 206,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item['title'] ?? '',
                        style:
                            const TextStyle(fontSize: 14, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('셀핑스토리'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: buildBody(),
      ),
    );
  }
}

// class ViewLifeStory extends StatefulWidget {
//   @override
//   _ViewLifeStoryState createState() => _ViewLifeStoryState();
// }

// class _ViewLifeStoryState extends State<ViewLifeStory> {
//   List<Map<String, String>> lifeStories = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchLifeStories();
//   }

//   Future<void> fetchLifeStories() async {
//     // Mock API 호출 대신 실제 API 호출 로직을 구현하세요.
//     await Future.delayed(Duration(seconds: 2));
//     setState(() {
//       lifeStories = [
//         {
//           "title": "퀵셀핑 vs 일반셀핑\n무엇이 다른가요?",
//           "bannerUrl": "https://example.com/image1.png",
//           // null,
//         },
//         {
//           "title": "이용권 셀피는 어떻게 사용되나요?",
//           "bannerUrl": "https://example.com/image2.png",
//         },
//         {
//           "title": "셀핑으로 나만의 지식을 공유하세요!",
//           "bannerUrl": "https://example.com/image3.png",
//         },
//       ];
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('셀핑스토리'),
//         backgroundColor: Colors.blueAccent,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: SafeArea(
//         child: isLoading
//             ? Center(child: CircularProgressIndicator())
//             : Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       '총 ${lifeStories.length}개의 스토리',
//                       style:
//                           TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 16),
//                     Expanded(
//                       child: ListView.builder(
//                         itemCount: lifeStories.length,
//                         itemBuilder: (context, index) {
//                           final story = lifeStories[index];
//                           return GestureDetector(
//                             onTap: () {
//                               // 상세 화면으로 이동
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       ViewBannerComponentDetail(
//                                     banner: story,
//                                   ),
//                                 ),
//                               );
//                             },
//                             child: Card(
//                               elevation: 3,
//                               margin: const EdgeInsets.symmetric(vertical: 8),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(13),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.vertical(
//                                         top: Radius.circular(13)),
//                                     child: Image.network(
//                                       story['bannerUrl'] ??
//                                           'https://via.placeholder.com/350x150.png?text=No+Image',
//                                       height: 206,
//                                       width: double.infinity,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.all(12.0),
//                                     child: Text(
//                                       story['title'] ?? '제목 없음',
//                                       style: TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.w600),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }
// }

// class ViewBannerComponentDetail extends StatelessWidget {
//   final Map<String, String> banner;

//   const ViewBannerComponentDetail({Key? key, required this.banner})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('스토리 상세'),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Image.network(
//               banner['bannerUrl'] ??
//                   'https://via.placeholder.com/350x150.png?text=No+Image',
//               height: 250,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Text(
//                 banner['title'] ?? '제목 없음',
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
