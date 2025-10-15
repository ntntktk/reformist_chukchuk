import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_legacy/_ideation/ui/data/stt/stt_service.dart';
import 'package:lms_app/theme/theme_provider.dart';
import 'package:nb_utils/nb_utils.dart';

class QuestionList extends ConsumerStatefulWidget {
  final SttService sttService;

  const QuestionList({super.key, required this.sttService});

  @override
  ConsumerState<QuestionList> createState() => _QuestionListState();
}

class _QuestionListState extends ConsumerState<QuestionList> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> _questions = [
    "궁금한 점을 구체적으로 작성해주세요. 궁금한 점을 구체적으로 작성해주세요. 이런이런이런 게 궁금하고 자세히 알고 싶어요.",
    "직무에 대한 경험이나 추천하는 커리어 방향이 궁금해요.",
    "회사 내 문화나 성장 기회에 대해 알고 싶어요.",
  ];

  void showPreQuestionListBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 상단 헤더
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '질문 리스트',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  /// 스크롤 가능한 질문 카드들
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: 6, // 원하는 개수
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F8FA),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "궁금한 점을 구체적으로 작성해주세요. 궁금한 점을 구체적으로 작성해주세요. "
                            "이런이런이런 게 궁금하고 자세히 알고 싶어요.",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeRef = ref.watch(themeProvider);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 상단 링크 텍스트
          Align(
            alignment: Alignment.topRight,
            child: Text(
              "사전 질문 전체보기",
              style: TextStyle(
                color: themeRef.primaryColor,
                // Colors.blue[700],
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ).onTap(
              () => showPreQuestionListBottomSheet(context),
            ),
          ),
          const SizedBox(height: 12),

          /// 질문 슬라이더
          SizedBox(
            height: 80,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _questions.length,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                return Text(
                  _questions[index],
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          /// 인디케이터
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _questions.length,
              (index) => _dot(index == _currentPage),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? Colors.grey[600] : Colors.grey[300],
      ),
    );
  }
}

// class QuestionList extends StatelessWidget {
//   final SttService sttService;

//   const QuestionList({super.key, required this.sttService});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<String>(
//       stream: sttService.sttStream,
//       initialData: "궁금한 점을 구체적으로 작성해주세요.",
//       builder: (context, snapshot) {
//         final questionText = snapshot.data ?? "궁금한 점을 구체적으로 작성해주세요.";

//         return Container(
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // 상단 텍스트 버튼
//               Align(
//                 alignment: Alignment.topRight,
//                 child: Text(
//                   "사전 질문 전체보기",
//                   style: TextStyle(
//                     color: Colors.blue[700],
//                     fontSize: 13,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 8),

//               // 본문 텍스트 (스크롤 가능하게 처리해도 됨)
//               Text(
//                 questionText,
//                 style: const TextStyle(fontSize: 14, color: Colors.black87),
//               ),

//               const SizedBox(height: 16),

//               // 페이지 인디케이터
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   _dot(active: true),
//                   const SizedBox(width: 6),
//                   _dot(),
//                   const SizedBox(width: 6),
//                   _dot(),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _dot({bool active = false}) {
//     return Container(
//       width: 6,
//       height: 6,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: active ? Colors.grey[600] : Colors.grey[400],
//       ),
//     );
//   }
// }
