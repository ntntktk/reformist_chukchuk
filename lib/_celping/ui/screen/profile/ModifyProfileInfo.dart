// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:lms_app/_data/_review/activity-field/sub.dart';
// import 'package:lms_app/_data/_review/celper/celper.dart';
// import 'package:lms_app/_data/_review/celping/celping.dart';
// import 'package:lms_app/_data/_review/quickCelping/quickCelping.dart';
// // import 'package:your_app/services/celping_service.dart';
// // import 'package:your_app/widgets/input_box.dart';
// // import 'package:your_app/widgets/input_locale.dart';
// // import 'package:your_app/widgets/input_nickname.dart';
// // import 'package:your_app/widgets/input_activity_time.dart';
// // import 'package:your_app/widgets/view_activity.dart';
// // import 'package:your_app/widgets/input_content.dart';
// // import 'package:your_app/widgets/input_account.dart';
// import 'package:url_launcher/url_launcher.dart';

// class ModifyProfileInfo extends StatefulWidget {
//   @override
//   _ModifyProfileInfoState createState() => _ModifyProfileInfoState();
// }

// class _ModifyProfileInfoState extends State<ModifyProfileInfo> {
//   final TextEditingController _contentController = TextEditingController();
//   final TextEditingController _volunteerIdController = TextEditingController();
//   String startHour = '';
//   String endHour = '';
//   bool quickCelpingFlag = false;
//   bool quickCelpingCheckbox = false;
//   String? address1;
//   String? address2;
//   String? address3;

//   @override
//   void initState() {
//     super.initState();
//     _initializeData();
//   }

//   Future<void> _initializeData() async {
//     // 초기 데이터 로드
//     var response = await AuthService(apiClient: apiClient).getCelperByIdx(0);
//     // var celper = await AuthService(apiClient: apiClient).getCelperByIdx(0);
//     var celper = response?.data;
//     setState(() {
//       _contentController.text = celper.profileDetail;
//       startHour = celper.activityTime?.startHour ?? '';
//       endHour = celper.activityTime?.endHour ?? '';
//       address1 = celper.address[0]?.address;
//       address2 = celper.address[1]?.address;
//       address3 = celper.address[2]?.address;
//       quickCelpingFlag = celper.quickCelpingFlag;
//       quickCelpingCheckbox = quickCelpingFlag;
//       _volunteerIdController.text = celper.volunteerId;
//     });
//   }

//   Future<void> _updateProfile() async {
//     if (_contentController.text.isNotEmpty) {
//       await AuthService(apiClient: apiClient).putCelperInfoByIdx(
//           // await CelpingService.putCelperInfoByIdx(
//           0,
//           {'profileDetail': _contentController.text});
//     }

//     if (address1 != null)
//       await CelperService(apiClient: apiClient).putAddressByCelperIdx(
//         0,
//         {'address': address1!},
//         // address1!,
//       );
//     // await CelpingService.putAddressByCelperIdx(0, address1!);
//     if (address2 != null)
//       await CelperService(apiClient: apiClient).putAddressByCelperIdx(0, {
//         'address': address2!,
//       });
//     if (address3 != null)
//       await CelperService(apiClient: apiClient).putAddressByCelperIdx(
//         0,
//         {'address': address3!},
//         // address3!,
//       );

//     if (_volunteerIdController.text.isNotEmpty) {
//       await AuthService(apiClient: apiClient)
//           .putCelperInfoByIdx(0, {'volunteerId': _volunteerIdController.text});
//     }

//     if (startHour.isNotEmpty && endHour.isNotEmpty) {
//       await AuthService(apiClient: apiClient).putCelperActivityTimeByIdx(
//           0, {'startHour': '$startHour:00', 'endHour': '$endHour:00'});
//     }

//     await _handleQuickCelping();
//     await _initializeData();
//   }

//   Future<void> _handleQuickCelping() async {
//     if (quickCelpingCheckbox == quickCelpingFlag) return;
//     if (quickCelpingCheckbox) {
//       await QuickCelpingService(apiClient: apiClient)
//           .postQuickCelpingCelper({'celperIdx': 0});
//       // await CelpingService.postQuickCelpingCelper({'celperIdx': 0});
//     } else {
//       var res = await QuickCelpingService(apiClient: apiClient)
//           .getQuickCelpingCelper(0, {'celperIdx': 0});
//       // var res = await CelpingService.getQuickCelpingCelper(0);
//       await QuickCelpingService(apiClient: apiClient).deleteQuickCelpingCelper(
//         res?.data.idx,
//       );
//       // await CelpingService.deleteQuickCelpingCelper(res.first.idx);
//     }
//   }

//   Widget buildBody() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         children: [
//           InputNickname(),
//           const SizedBox(height: 12),
//           ViewActivity(
//             onSelected: (activities) {},
//           ),
//           InputLocale(title: '주요활동지역1', onChanged: (value) => address1 = value),
//           InputLocale(title: '주요활동지역2', onChanged: (value) => address2 = value),
//           InputLocale(title: '주요활동지역3', onChanged: (value) => address3 = value),
//           InputContent(controller: _contentController),
//           InputActivityTime(
//             startHour: startHour,
//             endHour: endHour,
//             onStartHourChanged: (value) => setState(() => startHour = value),
//             onEndHourChanged: (value) => setState(() => endHour = value),
//           ),
//           InputAccount(),
//           Row(
//             children: [
//               Checkbox(
//                 value: quickCelpingCheckbox,
//                 onChanged: (value) =>
//                     setState(() => quickCelpingCheckbox = value!),
//               ),
//               const Text('퀵셀핑 사용 대상자 인증 요청'),
//             ],
//           ),
//           Row(
//             children: [
//               Checkbox(
//                 value: _volunteerIdController.text.isNotEmpty,
//                 onChanged: (value) {},
//               ),
//               const Text('1365 자원봉사포털 가입여부'),
//             ],
//           ),
//           TextField(
//             controller: _volunteerIdController,
//             decoration: const InputDecoration(
//               hintText: '1365 자원봉사포털 ID 입력',
//             ),
//           ),
//           TextButton(
//             onPressed: () =>
//                 launchUrl(Uri.parse('https://www.1365.go.kr/vols/main.do')),
//             child: const Text('1365 자원봉사포털 바로가기'),
//           ),
//           ElevatedButton(
//             onPressed: _updateProfile,
//             child: const Text('수정완료'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('프로필 정보수정')),
//       body: buildBody(),
//     );
//   }
// }
