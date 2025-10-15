// import 'package:flutter/material.dart';
// import 'package:lms_app/services/celping_service.dart';

// class ModifyTemplate extends StatefulWidget {
//   final Map<String, dynamic>? template;
//   final String type;

//   ModifyTemplate({this.template, required this.type});

//   @override
//   _ModifyTemplateState createState() => _ModifyTemplateState();
// }

// class _ModifyTemplateState extends State<ModifyTemplate> {
//   final CelpingService celpingService = CelpingService();

//   bool processing = false;

//   // 카테고리 및 지역 관련 상태 변수
//   List<Map<String, String>> categoryList = [];
//   List<Map<String, String>> subCategoryList = [];
//   String category1 = '전체카테고리';
//   String category2 = '전체';

//   String address = '전체';
//   String sido = '전체';
//   List<Map<String, String>> sidoList = [];
//   String gunGu = '';
//   List<Map<String, String>> gunGuList = [];

//   // 요청서 정보
//   String title = '';
//   String content = '';
//   bool video = true;
//   bool voice = true;
//   bool chat = true;
//   String estimatedTime = '3분';
//   int celpy = 5;

//   @override
//   void initState() {
//     super.initState();
//     _initializeData();
//   }

//   Future<void> _initializeData() async {
//     if (widget.template != null) {
//       final template = widget.template!;
//       setState(() {
//         title = template['title'] ?? '';
//         content = template['content'] ?? '';
//         category1 = template['activityField']['content'] ?? '전체카테고리';
//         category2 = template['activityField2']['content'] ?? '전체';
//         sido = template['locationSi'] ?? '전체';
//         gunGu = template['locationDong'] ?? '';
//         celpy = template['celpy'] ?? 5;
//         estimatedTime = template['estimatedTime'] ?? '3분';

//         video = false;
//         voice = false;
//         chat = false;
//         for (var type in template['templateTypes'] ?? []) {
//           switch (type) {
//             case 'VIDEO':
//               video = true;
//               break;
//             case 'VOICE':
//               voice = true;
//               break;
//             case 'CHAT':
//               chat = true;
//               break;
//           }
//         }
//       });
//     }

//     await _initializeCategories();
//     await _initializeRegions();
//   }

//   Future<void> _initializeCategories() async {
//     final res = await celpingService.getLargeActivityFieldAll();
//     final temp = [
//       {'label': '전체카테고리', 'value': '전체카테고리'}
//     ];
//     for (var field in res.data['content']) {
//       if (field['content'] != '봉사지원') {
//         temp.add({'label': field['content'], 'value': field['content']});
//       }
//     }
//     setState(() {
//       categoryList = temp;
//     });
//   }

//   Future<void> _initializeRegions() async {
//     final res = await celpingService.getRegionSido();
//     final temp = [
//       {'label': '전체', 'value': '전체'}
//     ];
//     for (var region in res.data['content']) {
//       temp.add({'label': region['sido'], 'value': region['sido']});
//     }
//     setState(() {
//       sidoList = temp;
//     });
//   }

//   Future<void> _registerTemplate() async {
//     if (category1 == '' || category1 == '전체카테고리') {
//       _showAlert('카테고리를 선택해주세요.');
//       return;
//     }
//     if (title.isEmpty) {
//       _showAlert('제목을 입력해주세요.');
//       return;
//     }
//     if (content.isEmpty) {
//       _showAlert('내용을 입력해주세요.');
//       return;
//     }
//     if (!(video || voice || chat)) {
//       _showAlert('지원 방식을 선택해주세요.');
//       return;
//     }

//     if (processing) return;

//     setState(() {
//       processing = true;
//     });

//     final templateDto = {
//       'activityField': category1,
//       'templateType': _getTemplateTypes(),
//       'title': title,
//       'content': content,
//       'celpy': celpy,
//       if (category2.isNotEmpty && category2 != '전체')
//         'activityField2': category2,
//       if (sido != '전체') 'locationSi': sido,
//       if (gunGu.isNotEmpty) 'locationDong': gunGu,
//       if (estimatedTime.isNotEmpty) 'estimatedTime': estimatedTime,
//     };

//     try {
//       if (widget.type == 'UPDATE') {
//         final res = await celpingService.putTemplate(
//             widget.template!['idx'], templateDto);
//         if (res.statusCode == 200) {
//           Navigator.pop(context, true);
//         }
//       } else {
//         final res = await celpingService.postTemplate(templateDto);
//         if (res.statusCode == 201) {
//           Navigator.pop(context, true);
//         }
//       }
//     } catch (e) {
//       print(e);
//     } finally {
//       setState(() {
//         processing = false;
//       });
//     }
//   }

//   List<String> _getTemplateTypes() {
//     final types = [];
//     if (video) types.add('VIDEO');
//     if (voice) types.add('VOICE');
//     if (chat) types.add('CHAT');
//     return types;
//   }

//   void _showAlert(String message) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         content: Text(message),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(context), child: Text('확인')),
//         ],
//       ),
//     );
//   }

//   Widget buildBody() {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: Column(
//           children: [
//             // 카테고리 선택
//             _buildCategorySelection(),
//             // 지역 선택
//             _buildRegionSelection(),
//             // 요청서 상세 내용
//             _buildRequestDetails(),
//             // 셀핑 금액
//             _buildCelpySettings(),
//             // 예상 셀핑 시간
//             _buildEstimatedTime(),
//             // 셀핑 지원 방식
//             _buildSupportType(),
//             // 저장 버튼
//             _buildSubmitButton(),
//           ],
//         ),
//       ),
//     );
//   }

//   // 각각의 UI 컴포넌트를 _build... 메소드로 나눌 수 있음

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.type == 'UPDATE' ? '요청서 템플릿 수정' : '요청서 템플릿 등록'),
//       ),
//       body: buildBody(),
//     );
//   }

//   Widget _buildCategorySelection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Text('카테고리 선택',
//                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//             const SizedBox(width: 4),
//             Text('(필수)', style: TextStyle(fontSize: 10, color: Colors.red)),
//           ],
//         ),
//         const SizedBox(height: 8),
//         Row(
//           children: [
//             Expanded(
//               flex: 5,
//               child: DropDownMenu(
//                 placeholder: '카테고리 1',
//                 dataList: categoryList,
//                 value: category1,
//                 setValue: (value) => setState(() => category1 = value),
//               ),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               flex: 5,
//               child: DropDownMenu(
//                 placeholder: '전체',
//                 dataList: subCategoryList,
//                 value: category2,
//                 setValue: (value) => setState(() => category2 = value),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildRegionSelection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('지역 선택',
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 8),
//         Row(
//           children: [
//             Expanded(
//               flex: 5,
//               child: DropDownMenu(
//                 placeholder: '시,도 선택',
//                 dataList: sidoList,
//                 value: sido,
//                 setValue: (value) => setState(() => sido = value),
//               ),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               flex: 5,
//               child: DropDownMenu(
//                 placeholder: '구 선택',
//                 dataList: gunGuList,
//                 value: gunGu,
//                 setValue: (value) => setState(() => gunGu = value),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildRequestDetails() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Text('요청서 상세내용 작성',
//                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//             const SizedBox(width: 4),
//             Text('(필수)', style: TextStyle(fontSize: 10, color: Colors.red)),
//           ],
//         ),
//         const SizedBox(height: 8),
//         InputBox(
//           placeholder: '제목을 입력하세요',
//           value: title,
//           onChange: (value) => setState(() => title = value),
//         ),
//         const SizedBox(height: 8),
//         InputTemplateMultiBox(
//           placeholder: '내용을 500자 이내로 입력해주세요',
//           value: content,
//           onChange: (value) => setState(() => content = value),
//         ),
//       ],
//     );
//   }

//   Widget _buildCelpySettings() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('셀핑 금액',
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 4),
//         Text(
//           '채팅 셀핑: 3CP, 상대방 셀퍼 참여후 1분이후 종료시 과금 \n'
//           '영상, 음성: 요금 선택 5CP 단위 과금, 0CP 선택시 연장 안됨',
//           style: TextStyle(fontSize: 10, color: Colors.grey),
//         ),
//         const SizedBox(height: 16),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text('$celpy CP / 10분',
//                 style: TextStyle(fontSize: 14, color: Colors.black87)),
//             Row(
//               children: [
//                 _buildCelpyButton('+', 5),
//                 const SizedBox(width: 8),
//                 _buildCelpyButton('-', -5),
//               ],
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildCelpyButton(String label, int increment) {
//     return GestureDetector(
//       onTap: () => setState(() {
//         celpy = (celpy + increment).clamp(0, double.infinity).toInt();
//       }),
//       child: Container(
//         width: 34,
//         height: 34,
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           color: Colors.purple,
//           shape: BoxShape.circle,
//         ),
//         child: Text(label,
//             style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//       ),
//     );
//   }

//   Widget _buildEstimatedTime() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('예상 셀핑 시간',
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 16),
//         Wrap(
//           spacing: 16,
//           children: ['3분', '5분', '10분', '30분'].map((time) {
//             return GestureDetector(
//               onTap: () => setState(() => estimatedTime = time),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(
//                     estimatedTime == time
//                         ? Icons.radio_button_checked
//                         : Icons.radio_button_unchecked,
//                     color: estimatedTime == time ? Colors.blue : Colors.grey,
//                   ),
//                   const SizedBox(width: 8),
//                   Text(time, style: TextStyle(fontSize: 14)),
//                 ],
//               ),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildSupportType() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Text('셀핑 지원 방식',
//                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//             const SizedBox(width: 8),
//             Text('추후 변경 가능',
//                 style: TextStyle(fontSize: 10, color: Colors.blue)),
//           ],
//         ),
//         const SizedBox(height: 16),
//         Row(
//           children: [
//             _buildSupportCheckbox(
//                 '비디오', video, (value) => setState(() => video = value)),
//             _buildSupportCheckbox(
//                 '음성', voice, (value) => setState(() => voice = value)),
//             _buildSupportCheckbox(
//                 '채팅', chat, (value) => setState(() => chat = value)),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildSupportCheckbox(
//       String label, bool value, Function(bool) onChanged) {
//     return GestureDetector(
//       onTap: () => onChanged(!value),
//       child: Row(
//         children: [
//           Icon(value ? Icons.check_box : Icons.check_box_outline_blank,
//               color: value ? Colors.blue : Colors.grey),
//           const SizedBox(width: 8),
//           Text(label, style: TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }

//   Widget _buildSubmitButton() {
//     return ElevatedButton(
//       onPressed: () {
//         // Call your registration function
//         _registerTemplate();
//       },
//       child: Text(widget.type == 'UPDATE' ? '수정완료' : '요청서 저장'),
//       style: ElevatedButton.styleFrom(
//         padding: EdgeInsets.symmetric(vertical: 16),
//         textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }
