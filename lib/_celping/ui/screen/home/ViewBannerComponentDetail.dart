import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:lms_app/_celping/data/banner/banner.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:lms_app/_celping/ui/widget/banner/ButtonCTCWidget.dart';
import 'package:lms_app/_celping/ui/widget/banner/ButtonCTWidget.dart';
import 'package:lms_app/_celping/ui/widget/banner/EmptySpaceWidget.dart';
import 'package:lms_app/_celping/ui/widget/banner/ImgWidget.dart';
import 'package:lms_app/_celping/ui/widget/banner/TextLWidget.dart';
import 'package:lms_app/_celping/ui/widget/banner/TextMWidget.dart';
import 'package:lms_app/_celping/ui/widget/banner/TextSWidget.dart';
import 'package:lms_app/_celping/ui/widget/getImageSize.dart';
import 'package:logger/logger.dart';
// import 'package:your_app/services/celping_service.dart';
// import 'package:your_app/components/banner_components.dart';

class ViewBannerComponentDetail extends StatefulWidget {
  final Map<String, dynamic> routeArgs;

  const ViewBannerComponentDetail({Key? key, required this.routeArgs})
      : super(key: key);

  @override
  _ViewBannerComponentDetailState createState() =>
      _ViewBannerComponentDetailState();
}

class _ViewBannerComponentDetailState extends State<ViewBannerComponentDetail> {
  // late final CelpingService celpingService;
  final BannerService _bannerService = BannerService(apiClient: ApiClient());
  late Map<String, dynamic> guide;
  late String from;
  double? guideHeight;
  List<dynamic> bannerComponentList = [];

  @override
  void initState() {
    super.initState();
    // celpingService = CelpingService();
    guide = widget.routeArgs['banner'];
    from = widget.routeArgs['from'];
    _initializeData();
  }

  Future<void> _initializeData() async {
    try {
      final bannerIdx = guide['idx'];
      List<dynamic> tempBannerComponentList = [];

      // 첫 번째 페이지 데이터 로드
      final firstResponse =
          await _bannerService.getBannerComponents(0, bannerIdx);
      if (firstResponse != null && firstResponse.data['content'] != null) {
        tempBannerComponentList.addAll(firstResponse.data['content']);
      }

      // 추가 페이지 데이터 로드
      final totalPages = firstResponse?.data['totalPages'] ?? 1;
      for (int i = 1; i < totalPages; i++) {
        final response = await _bannerService.getBannerComponents(i, bannerIdx);
        if (response != null && response.data['content'] != null) {
          tempBannerComponentList.addAll(response.data['content']);
        }
      }

      // 가이드 배너 이미지 높이 계산
      final guideBannerUrl = guide['bannerUrl'];
      if (guideBannerUrl != null) {
        guideHeight = (await getImageSize(guideBannerUrl))['height'];
        // _bannerService.getImageSize(guideBannerUrl);
      }

      setState(() {
        bannerComponentList = tempBannerComponentList;
      });
    } catch (e) {
      Logger().e("Error initializing data: $e");
    }
  }

  Widget buildBody() {
    return ListView(
      children: [
        // 가이드 이미지
        guide['bannerUrl'] != null
            ? Image.network(
                guide['bannerUrl'],
                height: guideHeight,
                width: double.infinity,
                fit: BoxFit.cover,
              )
            : Image.asset(
                'assets/home/direction.png',
                height: guideHeight,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

        // 배너 구성 요소 렌더링
        ...bannerComponentList.map((component) {
          switch (component['bannerComponentType']) {
            case 'IMG':
              return ImgWidget(bannerComponent: component);
            case 'TEXT_L':
              return TextLWidget(bannerComponent: component);
            case 'TEXT_M':
              return TextMWidget(bannerComponent: component);
            case 'TEXT_S':
              return TextSWidget(bannerComponent: component);
            case 'BUTTONC_TC':
              return ButtonCTCWidget(
                bannerComponent: component,
                onComponentClick: () {
                  Logger().i('Button clicked');
                },
              );
            case 'BUTTONC_T':
              return ButtonCTWidget(
                bannerComponent: component,
                onPracticeCountClick: () {
                  Logger().i('Practice count clicked');
                },
              );
            case 'EMPTY_SPACE':
              return EmptySpaceWidget(bannerComponent: component);
            default:
              return SizedBox.shrink();
          }
        }).toList(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(from == 'GUIDE' ? '셀핑가이드 상세' : '셀핑스토리 상세'),
      ),
      body: SafeArea(
        child: bannerComponentList.isEmpty
            ? Center(child: CircularProgressIndicator())
            : buildBody(),
      ),
    );
  }
}

// class ViewBannerComponentDetail extends StatefulWidget {
//   final Map<String, dynamic> banner;
//   final String from;

//   const ViewBannerComponentDetail(
//       {Key? key, required this.banner, required this.from})
//       : super(key: key);

//   @override
//   _ViewBannerComponentDetailState createState() =>
//       _ViewBannerComponentDetailState();
// }

// class _ViewBannerComponentDetailState extends State<ViewBannerComponentDetail> {
//   List<Map<String, dynamic>> bannerComponentList = [];
//   double guideHeight = 200; // 기본 높이

//   @override
//   void initState() {
//     super.initState();
//     _initializeBannerComponents();
//   }

//   Future<void> _initializeBannerComponents() async {
//     // 데이터 로드 (임시 데이터 사용)
//     final mockData = [
//       {"type": "IMG", "data": "https://via.placeholder.com/300"},
//       {"type": "TEXT_L", "data": "Large Text Example"},
//       {"type": "TEXT_M", "data": "Medium Text Example"},
//       {"type": "TEXT_S", "data": "Small Text Example"},
//       {"type": "BUTTONC_TC", "data": "Button with Text and Color"},
//       {"type": "EMPTY_SPACE", "data": null},
//     ];

//     setState(() {
//       bannerComponentList = mockData;
//       guideHeight = 300; // 임시 높이
//     });
//   }

//   Widget _renderComponent(Map<String, dynamic> component) {
//     switch (component["type"]) {
//       case 'IMG':
//         return Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Image.network(component["data"], fit: BoxFit.cover),
//         );
//       case 'TEXT_L':
//         return Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Text(
//             component["data"],
//             style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//           ),
//         );
//       case 'TEXT_M':
//         return Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Text(
//             component["data"],
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//           ),
//         );
//       case 'TEXT_S':
//         return Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Text(
//             component["data"],
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
//           ),
//         );
//       case 'BUTTONC_TC':
//         return Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: ElevatedButton(
//             onPressed: () {},
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent
//                 // primary: Colors.blueAccent,
//                 ),
//             child: Text(component["data"]),
//           ),
//         );
//       case 'EMPTY_SPACE':
//         return SizedBox(height: 20);
//       default:
//         return Container();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.from == 'GUIDE' ? '셀핑가이드 상세' : '셀핑스토리 상세'),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // 가이드 배너 이미지
//               Image.network(
//                 widget.banner["bannerUrl"] ?? "https://via.placeholder.com/300",
//                 width: double.infinity,
//                 height: guideHeight,
//                 fit: BoxFit.cover,
//               ),

//               // 배너 구성 요소
//               ...bannerComponentList
//                   .map((component) => _renderComponent(component))
//                   .toList(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
