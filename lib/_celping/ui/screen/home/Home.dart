import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/banner/banner.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:lms_app/_celping/data/celping/requestForm.dart';
import 'package:lms_app/_celping/data/history/celperLoginHistory.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
// import 'celping_service.dart'; // Import the service class

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // final CelpingService _celpingService = CelpingService();
  final CelperLoginHistoryService _celperLoginHistoryService =
      CelperLoginHistoryService(apiClient: ApiClient());
  final BannerService _bannerService = BannerService(apiClient: ApiClient());
  final RequestFormService _requestFormService = RequestFormService(
    apiClient: ApiClient(),
  );
  final AuthService _authService = AuthService(apiClient: ApiClient());

  List<dynamic> bannerList = [];
  List<dynamic> newCelpingList = [];
  List<dynamic> favoriteList = [];
  List<dynamic> nearByList = [];
  List<dynamic> guideList = [];
  List<dynamic> lifeStoryList = [];

  bool bannerLoading = true;
  bool newCelpingLoading = true;
  bool favoriteLoading = true;
  bool nearByLoading = true;
  bool guideLoading = true;
  bool lifeStoryLoading = false;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await _celperLoginHistoryService.postLoginHistory();
    // _celpingService.postLoginHistory();
    await _fetchBannerList();
    await _fetchNewCelpingList();
    await _fetchFavoriteList();
    await _fetchNearbyList();
    await _fetchGuideList();
    await _fetchLifeStoryList();
  }

  Future<void> _fetchBannerList() async {
    setState(() {
      bannerLoading = true;
    });

    try {
      Response? response = await _bannerService.getBanner('EVENT', 5);
      setState(() {
        bannerList = response?.data['content'];
      });
    } catch (e) {
      print("Error fetching banners: $e");
    } finally {
      setState(() {
        bannerLoading = false;
      });
    }
  }

  Future<void> _fetchNewCelpingList() async {
    setState(() {
      newCelpingLoading = true;
    });

    try {
      Map<String, dynamic> searchData = {
        'searchType': 'ALL',
        'address': null,
        'largeActivityField': null,
        'isComplete': false,
      };

      Response? response = await _requestFormService.getRequestFormCelping(
          size: 10, page: 0, sort: 'registerDate,desc', data: searchData);

      setState(() {
        newCelpingList = response?.data['content'];
      });
    } catch (e) {
      print("Error fetching new Celping requests: $e");
    } finally {
      setState(() {
        newCelpingLoading = false;
      });
    }
  }

  Future<void> _fetchFavoriteList() async {
    setState(() {
      favoriteLoading = true;
    });

    try {
      Map<String, dynamic> searchData = {
        'searchType': 'FAVORITE',
        'address': null,
        'largeActivityField': null,
        'isComplete': null,
      };

      Response? response = await _requestFormService.getRequestFormCelping(
          size: 10, page: 0, sort: 'registerDate,desc', data: searchData);

      List<dynamic> uniqueFavorites = [];
      for (var item in response?.data['content']) {
        if (!uniqueFavorites.any((el) => el['idx'] == item['idx'])) {
          var details =
              await _authService.getCelperByIdx(item['celper']['idx']);
          item['celperLargeActivities'] =
              details?.data['celperLargeActivities'];
          uniqueFavorites.add(item);
        }
      }

      setState(() {
        favoriteList = uniqueFavorites;
      });
    } catch (e) {
      print("Error fetching favorite data: $e");
    } finally {
      setState(() {
        favoriteLoading = false;
      });
    }
  }

  Future<void> _fetchNearbyList() async {
    setState(() {
      nearByLoading = true;
    });

    try {
      Map<String, dynamic> searchData = {
        'searchType': 'NEARBY',
        'address': null,
        'largeActivityField': null,
        'isComplete': false,
      };

      Response? response = await _requestFormService.getRequestFormCelping(
          size: 5, page: 0, sort: 'registerDate,desc', data: searchData);

      setState(() {
        nearByList = response?.data['content'];
      });
    } catch (e) {
      print("Error fetching nearby data: $e");
    } finally {
      setState(() {
        nearByLoading = false;
      });
    }
  }

  Future<void> _fetchGuideList() async {
    setState(() {
      guideLoading = true;
    });

    try {
      Response? response = await _bannerService.getBanner('GUIDE', 5);
      setState(() {
        guideList = response?.data['content'];
      });
    } catch (e) {
      print("Error fetching guide data: $e");
    } finally {
      setState(() {
        guideLoading = false;
      });
    }
  }

  Future<void> _fetchLifeStoryList() async {
    setState(() {
      lifeStoryLoading = true;
    });

    try {
      Response? response = await _bannerService.getBanner('LIFE', 5);
      setState(() {
        lifeStoryList = response?.data['content'];
      });
    } catch (e) {
      print("Error fetching life story data: $e");
    } finally {
      setState(() {
        lifeStoryLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: RefreshIndicator(
        onRefresh: _initializeData,
        child: ListView(
          children: [
            if (bannerLoading)
              CircularProgressIndicator()
            else
              Text("Banners: ${bannerList.length}"),
            if (newCelpingLoading)
              CircularProgressIndicator()
            else
              Text("New Celping: ${newCelpingList.length}"),
            if (favoriteLoading)
              CircularProgressIndicator()
            else
              Text("Favorites: ${favoriteList.length}"),
            if (nearByLoading)
              CircularProgressIndicator()
            else
              Text("Nearby: ${nearByList.length}"),
            if (guideLoading)
              CircularProgressIndicator()
            else
              Text("Guides: ${guideList.length}"),
            if (lifeStoryLoading)
              CircularProgressIndicator()
            else
              Text("Life Stories: ${lifeStoryList.length}"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/CelpingRequestForm'),
        child: Icon(Icons.add),
      ),
    );
  }
}

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   bool isLoading = true;
//   bool refresh = true;

//   List<dynamic> bannerList = [];
//   List<dynamic> newCelpingList = [];
//   List<dynamic> favoriteList = [];
//   List<dynamic> nearByList = [];
//   List<dynamic> guideList = [];
//   List<dynamic> lifeStoryList = [];

//   @override
//   void initState() {
//     super.initState();
//     _initializeHome();
//   }

//   Future<void> _initializeHome() async {
//     await _loadBannerList();
//     await _loadNewCelpingList();
//     await _loadFavoriteList();
//     await _loadNearByList();
//     await _loadGuideList();
//     await _loadLifeStoryList();

//     setState(() {
//       isLoading = false;
//     });
//   }

//   Future<void> _loadBannerList() async {
//     // 서버에서 배너 데이터 로드 (임시 데이터 사용)
//     setState(() {
//       bannerList = List.generate(
//           5,
//           (index) =>
//               {"title": "배너 $index", "image": "assets/sample-banner.png"});
//     });
//   }

//   Future<void> _loadNewCelpingList() async {
//     setState(() {
//       newCelpingList =
//           List.generate(5, (index) => {"title": "새로운 셀핑 요청 $index"});
//     });
//   }

//   Future<void> _loadFavoriteList() async {
//     setState(() {
//       favoriteList = List.generate(3, (index) => {"name": "즐겨찾는 셀퍼 $index"});
//     });
//   }

//   Future<void> _loadNearByList() async {
//     setState(() {
//       nearByList = List.generate(3, (index) => {"title": "근처 셀핑 요청 $index"});
//     });
//   }

//   Future<void> _loadGuideList() async {
//     setState(() {
//       guideList = List.generate(3, (index) => {"title": "셀핑 가이드 $index"});
//     });
//   }

//   Future<void> _loadLifeStoryList() async {
//     setState(() {
//       lifeStoryList =
//           List.generate(3, (index) => {"title": "셀핑 라이프 스토리 $index"});
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: isLoading
//             ? Center(child: CircularProgressIndicator())
//             : RefreshIndicator(
//                 onRefresh: _initializeHome,
//                 child: SingleChildScrollView(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // 헤더
//                       _buildHeader(),

//                       // 배너
//                       _buildBannerSection(),

//                       // 새로운 셀핑 요청
//                       _buildSectionTitle("새로운 셀핑 요청"),
//                       _buildNewCelpingSection(),

//                       // 즐겨찾는 셀퍼
//                       _buildSectionTitle("즐겨찾는 셀퍼"),
//                       _buildFavoriteSection(),

//                       // 근처 셀핑 요청
//                       _buildSectionTitle("근처 셀핑 요청"),
//                       _buildNearBySection(),

//                       // 셀핑 가이드
//                       _buildSectionTitle("셀핑 가이드"),
//                       _buildGuideSection(),

//                       // 셀핑 라이프 스토리
//                       _buildSectionTitle("셀핑 라이프 스토리"),
//                       _buildLifeStorySection(),
//                     ],
//                   ),
//                 ),
//               ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => Navigator.pushNamed(context, '/CelpingRequestForm'),
//         child: Icon(Icons.add),
//         backgroundColor: Colors.blueAccent,
//       ),
//     );
//   }

//   // 헤더 구성
//   Widget _buildHeader() {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text("홈",
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: _initializeHome,
//           ),
//         ],
//       ),
//     );
//   }

//   // 섹션 타이틀
//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//       child: Text(
//         title,
//         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//       ),
//     );
//   }

//   // 배너 섹션
//   Widget _buildBannerSection() {
//     return Container(
//       height: 200,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: bannerList.length,
//         itemBuilder: (context, index) {
//           final banner = bannerList[index];
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             child: Image.asset(banner["image"], fit: BoxFit.cover),
//           );
//         },
//       ),
//     );
//   }

//   // 새로운 셀핑 요청
//   Widget _buildNewCelpingSection() {
//     return Column(
//       children: newCelpingList
//           .map((item) => ListTile(
//                 title: Text(item["title"]),
//                 leading: Icon(Icons.new_releases),
//               ))
//           .toList(),
//     );
//   }

//   // 즐겨찾는 셀퍼 섹션
//   Widget _buildFavoriteSection() {
//     return Column(
//       children: favoriteList
//           .map((item) => ListTile(
//                 title: Text(item["name"]),
//                 leading: Icon(Icons.favorite),
//               ))
//           .toList(),
//     );
//   }

//   // 근처 셀핑 요청 섹션
//   Widget _buildNearBySection() {
//     return Column(
//       children: nearByList
//           .map((item) => ListTile(
//                 title: Text(item["title"]),
//                 leading: Icon(Icons.location_on),
//               ))
//           .toList(),
//     );
//   }

//   // 셀핑 가이드 섹션
//   Widget _buildGuideSection() {
//     return Column(
//       children: guideList
//           .map((item) => ListTile(
//                 title: Text(item["title"]),
//                 leading: Icon(Icons.info),
//               ))
//           .toList(),
//     );
//   }

//   // 셀핑 라이프 스토리 섹션
//   Widget _buildLifeStorySection() {
//     return Column(
//       children: lifeStoryList
//           .map((item) => ListTile(
//                 title: Text(item["title"]),
//                 leading: Icon(Icons.book),
//               ))
//           .toList(),
//     );
//   }
// }
