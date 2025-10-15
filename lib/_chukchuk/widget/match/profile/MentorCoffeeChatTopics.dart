import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/theme/theme_provider.dart';

class MentorCoffeeChatTopics extends ConsumerStatefulWidget {
  final List<String> topics;
  final ValueChanged<List<String>> onTopicsUpdated;

  const MentorCoffeeChatTopics({
    super.key,
    required this.topics,
    required this.onTopicsUpdated,
  });

  @override
  _MentorCoffeeChatTopicsState createState() => _MentorCoffeeChatTopicsState();
}

class _MentorCoffeeChatTopicsState
    extends ConsumerState<MentorCoffeeChatTopics> {
  bool isEditing = false; // 편집 모드 여부
  List<bool> isExpandedList = []; // 아코디언 확장 여부
  late List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = widget.topics
        .map((topic) => TextEditingController(text: topic))
        .toList();
    isExpandedList = List.generate(widget.topics.length, (_) => false);
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  /// **주제 리스트 업데이트 및 콜백 실행**
  void _updateTopics() {
    final updatedTopics =
        _controllers.map((controller) => controller.text.trim()).toList();
    widget.onTopicsUpdated(updatedTopics);
  }

  @override
  Widget build(BuildContext context) {
    final themeRef = ref.watch(themeProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// **"커피챗 주제" 타이틀 & 편집 버튼**
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "커피챗 주제",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () {
                  if (isEditing) _updateTopics(); // ✅ 주제 저장
                  setState(() {
                    isEditing = !isEditing; // 편집 모드 토글
                  });
                },
                child: Text(
                  isEditing ? "저장" : "편집",
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),
            ],
          ),
          // const Divider(height: 1, thickness: 1, color: Colors.grey),
          SizedBox(
            height: 16.h,
            // 8,
          ),

          /// **아코디언 스타일 주제 리스트**
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                _controllers.length,

                (index) => isEditing
                    ? _buildEditableTopic(index) // 🔹 편집 모드
                    : _buildExpandableTopic(
                        index, themeRef), // 🔹 기본 모드 (펼치기/접기)
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// **📌 기본 모드: 아코디언 형태의 커피챗 주제**
  /// **📌 기본 모드: 아코디언 형태의 커피챗 주제**
  Widget _buildExpandableTopic(int index, ThemeProviderState themeRef) {
    return SizedBox(
      width: 220.w, // ✅ 반응형 적용 유지
      child: Card(
        color: Colors.white,
        elevation: 0.5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: Colors.grey[300]!),
        ),
        child: ExpansionTile(
          shape: Border(),
          onExpansionChanged: (expanded) {
            setState(() {
              isExpandedList[index] = expanded;
            });
          },
          title: Row(
            children: [
              const Text("💥", style: TextStyle(fontSize: 14)), // 🔥 강조 아이콘 추가
              const SizedBox(width: 6),
              Expanded(
                child: Text(_controllers[index].text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: pretendardTextTheme.labelLarge
                    // const TextStyle(
                    //     fontSize: 14, fontWeight: FontWeight.bold),
                    ),
              ),
            ],
          ),
          children: [
            const Divider(),

            /// **📌 높이를 제한하여 Overflow 방지**
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                height: 199.h - kToolbarHeight, // ✅ 확장 시 높이 제한 (스크롤 방지)
                child: Text(
                    "○○대기업 인사팀에 한 번에 붙은 취업전략, 기업별 인사팀 역량에 대한 설명에 대한 커피챗을 진행합니다. 70자까지 작성 가능합니다.",
                    style: pretendardTextTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w400, color: themeRef.gray600)
                    //  const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildExpandableTopic(int index) {
  //   return SizedBox(
  //     width: 220.w,
  //     height: 199.h,
  //     child: Card(
  //       color: Colors.white,
  //       elevation: 0.5,
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  //       child: ExpansionTile(
  //         initiallyExpanded: isExpandedList[index],
  //         onExpansionChanged: (expanded) {
  //           setState(() {
  //             isExpandedList[index] = expanded;
  //           });
  //         },
  //         title: Row(
  //           children: [
  //             const Text("💥", style: TextStyle(fontSize: 14)), // 🔥 강조 아이콘 추가
  //             const SizedBox(width: 6),
  //             Expanded(
  //               child: Text(
  //                 _controllers[index].text,
  //                 maxLines: 1,
  //                 overflow: TextOverflow.ellipsis,
  //                 style: const TextStyle(
  //                     fontSize: 14, fontWeight: FontWeight.bold),
  //               ),
  //             ),
  //           ],
  //         ),
  //         children: [
  //           Divider(),
  //           SingleChildScrollView(
  //             child: Column(
  //               children: [
  //                 Padding(
  //                   padding: const EdgeInsets.all(12),
  //                   child: Text(
  //                     "○○대기업 인사팀에 한 번에 붙은 취업전략, 기업별 인사팀 역량에 대한 설명에 대한 커피챗을 진행합니다. 70자까지 작성 가능합니다.",
  //                     style: const TextStyle(fontSize: 14, color: Colors.grey),
  //                   ),
  //                 )
  //               ],
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  /// **📌 편집 모드: TextField로 주제 수정 가능**
  Widget _buildEditableTopic(int index) {
    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: TextField(
          controller: _controllers[index],
          maxLength: 70, // 70자 제한 적용
          style: const TextStyle(fontSize: 14),
          decoration: const InputDecoration(
            border: InputBorder.none,
            isDense: true,
            counterText: "", // 글자 수 카운터 제거
          ),
        ),
      ),
    );
  }
}

// class MentorCoffeeChatTopics extends StatefulWidget {
//   final List<String> topics;
//   final ValueChanged<List<String>> onTopicsUpdated; // ✅ 콜백 함수 추가

//   const MentorCoffeeChatTopics({
//     super.key,
//     required this.topics,
//     required this.onTopicsUpdated, // ✅ 필수 매개변수로 추가
//   });

//   @override
//   _MentorCoffeeChatTopicsState createState() => _MentorCoffeeChatTopicsState();
// }

// class _MentorCoffeeChatTopicsState extends State<MentorCoffeeChatTopics> {
//   bool isEditing = false; // 편집 모드 여부
//   late List<TextEditingController> _controllers;

//   @override
//   void initState() {
//     super.initState();
//     _controllers = widget.topics
//         .map((topic) => TextEditingController(text: topic))
//         .toList();
//   }

//   @override
//   void dispose() {
//     for (var controller in _controllers) {
//       controller.dispose();
//     }
//     super.dispose();
//   }

//   /// ✅ **주제 리스트 업데이트 및 콜백 실행**
//   void _updateTopics() {
//     final updatedTopics =
//         _controllers.map((controller) => controller.text.trim()).toList();
//     widget.onTopicsUpdated(updatedTopics);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "추천 커피챗 주제" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "추천 커피챗 주제",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   if (isEditing) {
//                     _updateTopics(); // ✅ 콜백 실행 (주제 저장)
//                   }
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 토글
//                   });
//                 },
//                 child: Text(
//                   isEditing ? "저장" : "편집",
//                   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1, color: Colors.grey),
//           const SizedBox(height: 8),

//           /// 🔹 커피챗 주제 리스트 (편집 모드에 따라 UI 변경)
//           Column(
//             children: List.generate(
//               _controllers.length,
//               (index) => isEditing
//                   ? _buildEditableTopic(index) // 🔹 편집 모드 (TextField)
//                   : _buildStaticTopic(
//                       _controllers[index].text), // 🔹 일반 모드 (텍스트)
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 커피챗 주제 표시 (이미지에 맞춘 디자인)**
//   Widget _buildStaticTopic(String topic) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(
//         topic,
//         style: const TextStyle(fontSize: 14),
//       ),
//     );
//   }

//   /// **📌 편집 모드: TextField로 주제 수정 가능 (이미지 스타일 유지)**
//   Widget _buildEditableTopic(int index) {
//     return Container(
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: TextField(
//         controller: _controllers[index],
//         style: const TextStyle(fontSize: 14),
//         decoration: const InputDecoration(
//           border: InputBorder.none,
//           isDense: true,
//         ),
//       ),
//     );
//   }
// }

// class MentorCoffeeChatTopics extends StatefulWidget {
//   final List<String> topics;

//   const MentorCoffeeChatTopics({super.key, required this.topics});

//   @override
//   _MentorCoffeeChatTopicsState createState() => _MentorCoffeeChatTopicsState();
// }

// class _MentorCoffeeChatTopicsState extends State<MentorCoffeeChatTopics> {
//   bool isEditing = false; // 편집 모드 여부
//   late List<TextEditingController> _controllers;

//   @override
//   void initState() {
//     super.initState();
//     _controllers = widget.topics
//         .map((topic) => TextEditingController(text: topic))
//         .toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "추천 커피챗 주제" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "추천 커피챗 주제",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 변경
//                   });
//                 },
//                 child: Text(
//                   isEditing ? "저장" : "편집",
//                   style: const TextStyle(fontSize: 14, color: Colors.grey),
//                 ),
//               ),
//             ],
//           ),
//           const Divider(height: 1, thickness: 1, color: Colors.grey),
//           const SizedBox(height: 8),

//           /// 🔹 커피챗 주제 리스트 (편집 모드에 따라 UI 변경)
//           Column(
//             children: List.generate(
//               _controllers.length,
//               (index) => isEditing
//                   ? _buildEditableTopic(index) // 🔹 편집 모드 (TextField)
//                   : _buildStaticTopic(
//                       _controllers[index].text), // 🔹 일반 모드 (텍스트)
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 커피챗 주제 표시 (이미지에 맞춘 디자인)**
//   Widget _buildStaticTopic(String topic) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(
//         topic,
//         style: const TextStyle(fontSize: 14),
//       ),
//     );
//   }

//   /// **📌 편집 모드: TextField로 주제 수정 가능 (이미지 스타일 유지)**
//   Widget _buildEditableTopic(int index) {
//     return Container(
//       margin: const EdgeInsets.only(top: 6),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: TextField(
//         controller: _controllers[index],
//         style: const TextStyle(fontSize: 14),
//         decoration: const InputDecoration(
//           border: InputBorder.none,
//           isDense: true,
//         ),
//       ),
//     );
//   }
// }
