import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/celper/celper.dart';
import 'package:lms_app/_celping/data/celping/requestForm.dart';
import 'package:lms_app/_celping/ui/widget/quick/QuickCelpingReqContentSheet.dart';
// import 'package:your_project_name/services/celping_service.dart';
// import 'package:your_project_name/widgets/quick_celping_content_sheet.dart';

class ViewHomeQuickCelping extends StatefulWidget {
  final String quickName;

  const ViewHomeQuickCelping({Key? key, required this.quickName})
      : super(key: key);

  @override
  _ViewHomeQuickCelpingState createState() => _ViewHomeQuickCelpingState();
}

class _ViewHomeQuickCelpingState extends State<ViewHomeQuickCelping> {
  final _bottomSheetController = ValueNotifier<bool>(false);
  String? selectedService;
  bool reqPostLoading = false;
  List<String> selectedImages = [];
  String? reqContent;

  @override
  void initState() {
    super.initState();
    _initializeQuickSelection();
  }

  // 초기 퀵셀핑 선택
  void _initializeQuickSelection() {
    switch (widget.quickName) {
      case '길안내':
        selectedService = '길안내';
        break;
      case '키오스크':
        selectedService = '키오스크';
        break;
      case '스마트폰사용안내':
        selectedService = '스마트폰사용안내';
        break;
      case '생활정보':
        selectedService = '생활정보';
        break;
    }
  }

  // 요청 등록
  Future<void> _registerRequestForm() async {
    setState(() {
      reqPostLoading = true;
    });

    final data = {
      'title': selectedService,
      'activityField': '봉사지원',
      'content': reqContent ?? '기본 요청 내용입니다.',
      'type': 'QUICK',
    };

    try {
      final response =
          await RequestFormService(apiClient: apiClient).postRequestForm(data);
      if (response?.statusCode == 201) {
        setState(() {
          reqPostLoading = false;
        });
        Navigator.pushNamed(context, '/CompleteRequestForm',
            arguments: response?.data);
      }
    } catch (e) {
      print("Error: $e");
      setState(() {
        reqPostLoading = false;
      });
    }
  }

  // 주소 가져오기
  Future<Map<String, String>> _getAddress() async {
    try {
      final location =
          await CelperService(apiClient: apiClient).reverseGeo(.0, .0);
      return {
        'locationSi': location?.data['region_1depth_name'] ?? '',
        'locationDong': location?.data['region_2depth_name'] ?? '',
      };
    } catch (e) {
      print("주소 가져오기 에러: $e");
      return {'locationSi': '', 'locationDong': ''};
    }
  }

  // 메인 UI 구성
  Widget buildBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 35),
          _buildServiceSelection(),
          _buildRequestButton(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  // 서비스 선택 UI
  Widget _buildServiceSelection() {
    final services = [
      '길안내',
      '키오스크',
      '스마트폰사용안내',
      '생활정보',
      '대중교통안내',
      '심리상담',
      '검색지원',
      '기타'
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 5,
        childAspectRatio: 2.5,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        final isSelected = selectedService == service;

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedService = service;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? Colors.red : Colors.transparent,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                service,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: isSelected ? Colors.red : Colors.black,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // 요청 버튼 UI
  Widget _buildRequestButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: ElevatedButton(
        onPressed: () {
          _bottomSheetController.value = true;
        },
        style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: Colors.blue
            // primary: Colors.blue,
            ),
        child: Text(
          '퀵셀핑 요청하기',
          style: TextStyle(fontSize: 18.sp, color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('요청내용 선택'),
      ),
      body: buildBody(context),
      bottomSheet: ValueListenableBuilder<bool>(
        valueListenable: _bottomSheetController,
        builder: (context, isVisible, _) {
          return isVisible
              ? QuickCelpingReqContentSheet(
                  onClose: () => _bottomSheetController.value = false,
                  onSubmit: _registerRequestForm,
                )
              : const SizedBox.shrink();
        },
      ),
    );
  }
}

// class ViewHomeQuickCelping extends StatefulWidget {
//   final String quickName;

//   const ViewHomeQuickCelping({Key? key, required this.quickName})
//       : super(key: key);

//   @override
//   _ViewHomeQuickCelpingState createState() => _ViewHomeQuickCelpingState();
// }

// class _ViewHomeQuickCelpingState extends State<ViewHomeQuickCelping> {
//   int selectedServiceIndex = 0;
//   bool isProcessing = false;
//   bool sheetState = false;
//   String reqContent = '';
//   List<int> selectedImages = [];

//   // 퀵셀핑 서비스 리스트
//   final List<Map<String, String>> services = [
//     {"title": "길안내", "icon": "assets/home/direction.png"},
//     {"title": "키오스크 사용법", "icon": "assets/home/kiosk.png"},
//     {"title": "스마트폰 사용법", "icon": "assets/home/quick-phone.png"},
//     {"title": "생활정보", "icon": "assets/quickCelping/life_info.png"},
//     {"title": "대중교통안내", "icon": "assets/quickCelping/public_transport.png"},
//     {"title": "심리상담", "icon": "assets/quickCelping/mind_counseling.png"},
//     {"title": "검색지원", "icon": "assets/quickCelping/search_help.png"},
//     {"title": "기타", "icon": "assets/quickCelping/quick_etc.png"},
//   ];

//   @override
//   void initState() {
//     super.initState();
//     initializeQuickName();
//   }

//   void initializeQuickName() {
//     // 초기 Quick 서비스 설정
//     switch (widget.quickName) {
//       case '길안내':
//         setSelectedService(0);
//         break;
//       case '키오스크':
//         setSelectedService(1);
//         break;
//       case '스마트폰사용안내':
//         setSelectedService(2);
//         break;
//       case '생활정보':
//         setSelectedService(3);
//         break;
//     }
//   }

//   void setSelectedService(int index) {
//     setState(() {
//       selectedServiceIndex = index;
//     });
//   }

//   void quickReqBtnClick() {
//     if (!isProcessing) {
//       setState(() {
//         sheetState = true;
//       });
//       showModalBottomSheet(
//         context: context,
//         isScrollControlled: true,
//         builder: (context) => buildBottomSheet(),
//       );
//     }
//   }

//   Widget buildBottomSheet() {
//     return Padding(
//       padding:
//           EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//       child: SingleChildScrollView(
//         child: Container(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "퀵셀핑 요청 내용 입력",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 16),
//               TextField(
//                 onChanged: (value) => setState(() => reqContent = value),
//                 maxLines: 3,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(),
//                   labelText: "요청 내용을 입력하세요",
//                 ),
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: registerRequestForm,
//                 child: Text("요청 등록"),
//                 style: ElevatedButton.styleFrom(
//                     minimumSize: Size(double.infinity, 48)),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void registerRequestForm() {
//     if (reqContent.isEmpty) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("요청 내용을 입력해주세요.")));
//       return;
//     }

//     setState(() {
//       isProcessing = true;
//     });

//     // 서버 요청 로직 추가 가능
//     Future.delayed(Duration(seconds: 2), () {
//       setState(() {
//         isProcessing = false;
//         sheetState = false;
//       });
//       Navigator.pop(context); // 모달 닫기
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("퀵셀핑 요청이 등록되었습니다.")));
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("요청내용 선택"),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 16.0),
//                 child: Text(
//                   "퀵셀핑 요청을 선택하세요",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               GridView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 8,
//                   mainAxisSpacing: 8,
//                   childAspectRatio: 1.5,
//                 ),
//                 itemCount: services.length,
//                 itemBuilder: (context, index) {
//                   return GestureDetector(
//                     onTap: () => setSelectedService(index),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(
//                           color: selectedServiceIndex == index
//                               ? Colors.red
//                               : Colors.grey,
//                           width: 2,
//                         ),
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Image.asset(
//                             services[index]['icon']!,
//                             height: 60,
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             services[index]['title']!,
//                             textAlign: TextAlign.center,
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//               const SizedBox(height: 24),
//               ElevatedButton(
//                 onPressed: quickReqBtnClick,
//                 child: Text("퀵셀핑 요청하기"),
//                 style: ElevatedButton.styleFrom(
//                     minimumSize: Size(double.infinity, 48)),
//               ),
//               const SizedBox(height: 100),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
