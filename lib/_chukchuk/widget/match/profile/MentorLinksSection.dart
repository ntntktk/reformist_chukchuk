import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MentorLinksSection extends StatefulWidget {
  final List<Map<String, String>> links; // 🔹 링크 리스트 (아이콘, URL)
  final ValueChanged<List<Map<String, String>>> onLinksUpdated; // ✅ 콜백 함수 추가

  const MentorLinksSection({
    super.key,
    required this.links,
    required this.onLinksUpdated, // ✅ 필수 매개변수로 추가
  });

  @override
  _MentorLinksSectionState createState() => _MentorLinksSectionState();
}

class _MentorLinksSectionState extends State<MentorLinksSection> {
  bool isEditing = false; // 🔹 편집 모드 여부
  late List<TextEditingController> _linkControllers;

  @override
  void initState() {
    super.initState();
    _linkControllers = widget.links
        .map((link) => TextEditingController(text: link["url"]))
        .toList();
  }

  @override
  void dispose() {
    for (var controller in _linkControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  /// **📌 URL 오픈 함수**
  Future<void> _openUrl(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("유효하지 않은 링크입니다.")),
      );
    }
  }

  /// ✅ **링크 업데이트 및 콜백 실행**
  void _updateLinks() {
    final updatedLinks = List.generate(
      _linkControllers.length,
      (index) => {
        "icon": widget.links[index]["icon"]!, // 아이콘 경로 유지
        "url": _linkControllers[index].text.trim(),
      },
    );

    widget.onLinksUpdated(updatedLinks);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 "링크" 타이틀 & 편집 버튼
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "링크",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () {
                  if (isEditing) {
                    _updateLinks(); // ✅ 링크 업데이트 후 콜백 실행
                  }
                  setState(() {
                    isEditing = !isEditing; // 편집 모드 전환
                  });
                },
                child: Text(
                  isEditing ? "저장" : "편집",
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),
            ],
          ),
          const Divider(height: 1, thickness: 1, color: Colors.grey),
          const SizedBox(height: 8),

          /// 🔹 링크 리스트 (편집 모드에 따라 UI 변경)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                widget.links.length,
                (index) => isEditing
                    ? _buildEditableLink(index) // 🔹 편집 모드 (TextField)
                    : _buildStaticLink(
                        widget.links[index]), // 🔹 일반 모드 (아이콘 클릭)
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// **📌 일반 모드: 링크 아이콘 표시**
  Widget _buildStaticLink(Map<String, String> link) {
    return GestureDetector(
      onTap: () => _openUrl(link["url"]!),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          link["icon"]!,
          width: 32,
          height: 32,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  /// **📌 편집 모드: URL 수정 가능**
  Widget _buildEditableLink(int index) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
      width: 150,
      child: TextField(
        controller: _linkControllers[index],
        style: const TextStyle(fontSize: 14),
        decoration: const InputDecoration(
          border: InputBorder.none,
          isDense: true,
        ),
      ),
    );
  }
}

// class MentorLinksSection extends StatefulWidget {
//   final List<Map<String, String>> links; // 🔹 링크 리스트 (아이콘, URL)

//   const MentorLinksSection({super.key, required this.links});

//   @override
//   _MentorLinksSectionState createState() => _MentorLinksSectionState();
// }

// class _MentorLinksSectionState extends State<MentorLinksSection> {
//   bool isEditing = false; // 🔹 편집 모드 여부
//   late List<TextEditingController> _linkControllers;

//   @override
//   void initState() {
//     super.initState();
//     _linkControllers = widget.links
//         .map((link) => TextEditingController(text: link["url"]))
//         .toList();
//   }

//   /// **📌 URL 오픈 함수**
//   Future<void> _openUrl(String url) async {
//     if (await canLaunch(url)) {
//       await launch(url);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("유효하지 않은 링크입니다.")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 "링크" 타이틀 & 편집 버튼
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "링크",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     isEditing = !isEditing; // 편집 모드 전환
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

//           /// 🔹 링크 리스트 (편집 모드에 따라 UI 변경)
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: List.generate(
//                 widget.links.length,
//                 (index) => isEditing
//                     ? _buildEditableLink(index) // 🔹 편집 모드 (TextField)
//                     : _buildStaticLink(
//                         widget.links[index]), // 🔹 일반 모드 (아이콘 클릭)
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// **📌 일반 모드: 링크 아이콘 표시 (이미지 스타일 적용)**
//   Widget _buildStaticLink(Map<String, String> link) {
//     return GestureDetector(
//       onTap: () => _openUrl(link["url"]!),
//       child: Container(
//         margin: const EdgeInsets.only(right: 8),
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.grey[300],
//           shape: BoxShape.circle,
//         ),
//         child: Image.asset(
//           link["icon"]!, // 로컬 아이콘 불러오기
//           width: 32,
//           height: 32,
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }

//   /// **📌 편집 모드: URL 수정 가능 (이미지 스타일 유지)**
//   Widget _buildEditableLink(int index) {
//     return Container(
//       margin: const EdgeInsets.only(right: 8),
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: Colors.grey[300],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       width: 150,
//       child: TextField(
//         controller: _linkControllers[index],
//         style: const TextStyle(fontSize: 14),
//         decoration: const InputDecoration(
//           border: InputBorder.none,
//           isDense: true,
//         ),
//       ),
//     );
//   }
// }
