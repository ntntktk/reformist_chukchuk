import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/KeywordCategoryTabs.dart';
import 'package:lms_app/_chukchuk/widget/mentor/registration/KeywordTagSection.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:flutter/material.dart';

class MentorKeywordStep extends StatefulWidget {
  final VoidCallback onNext;
  final Function(List<String>) onChanged;

  const MentorKeywordStep({
    super.key,
    required this.onNext,
    required this.onChanged,
  });

  @override
  State<MentorKeywordStep> createState() => _MentorKeywordStepState();
}

class _MentorKeywordStepState extends State<MentorKeywordStep> {
  final int minKeywordCount = 3;
  final List<String> selectedKeywords = [];
  String selectedCategory = '취업';

  final Map<String, Map<String, List<String>>> categorySectionsMap = {
    '취업': {
      '취업 전략': ['지원서 작성', '면접 준비', '기업문화', '직무분석'],
      '직무 정보': ['직무별 요구사항', '직무 성장 가능성', '직무 장단점'],
    },
    '이직': {
      '이직 준비': ['이직 타이밍', '커리어 리프레시', '포트폴리오 점검']
    },
    '면접': {
      '면접 팁': ['면접 유형별 준비', '자주 묻는 질문', '면접 시 복장']
    },
    '회사생활': {
      '조직문화': ['사내 커뮤니케이션', '성과 관리', '워라밸']
    },
    '커리어패스': {
      '장기 계획': ['커리어 목표', '직무 전환', '경력 개발']
    },
  };

  void toggleKeyword(String keyword) {
    setState(() {
      if (selectedKeywords.contains(keyword)) {
        selectedKeywords.remove(keyword);
      } else {
        selectedKeywords.add(keyword);
      }
      widget.onChanged(selectedKeywords);
    });
  }

  void _onConfirm() {
    if (selectedKeywords.length < minKeywordCount) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('최소 3개의 키워드를 선택해야해요'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.black87,
        ),
      );
      return;
    }
    widget.onNext();
  }

  @override
  Widget build(BuildContext context) {
    final selectedSections = categorySectionsMap[selectedCategory] ?? {};

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '커피챗 키워드를 선택해주세요',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            '키워드는 커피챗 소개와,\n적합한 멘티 매칭을 위해서 사용돼요',
            style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
          ),
          const SizedBox(height: 20),

          // 카테고리 선택 칩
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: categorySectionsMap.keys.map((category) {
                final isSelected = selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: Colors.black,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                    backgroundColor: const Color(0xFFF1F3F5),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 24),
          Expanded(
            child: ListView(
              children: selectedSections.entries.map((entry) {
                final section = entry.key;
                final keywords = entry.value;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        section,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 15),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: keywords.map((keyword) {
                          final isSelected = selectedKeywords.contains(keyword);
                          return FilterChip(
                            label: Text(keyword),
                            selected: isSelected,
                            onSelected: (_) => toggleKeyword(keyword),
                            selectedColor: Colors.black87,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                            backgroundColor: const Color(0xFFF1F3F5),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: selectedKeywords.length >= minKeywordCount
                  ? _onConfirm
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedKeywords.length >= minKeywordCount
                    ? const Color(0xFF3E68FF)
                    : Colors.grey.shade300,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('확인'),
            ),
          ),
        ],
      ),
    );
  }
}

// class MentorKeywordStep extends StatefulWidget {
//   final VoidCallback onNext;
//   final Function(List<String>) onChanged;

//   const MentorKeywordStep({
//     super.key,
//     required this.onNext,
//     required this.onChanged,
//   });

//   @override
//   State<MentorKeywordStep> createState() => _MentorKeywordStepState();
// }

// class _MentorKeywordStepState extends State<MentorKeywordStep> {
//   final List<String> categories = ['취업', '이직', '면접', '회사생활', '커리어패스'];
//   String selectedCategory = '취업';

//   final Map<String, List<String>> keywordMap = {
//     '취업': ['지원서 작성', '면접 준비', '기업문화', '직무분석'],
//     '이직': ['이직 타이밍', '경력기술서', '연봉 협상'],
//     '면접': ['면접 유형', '질문 대비', '화법 연습'],
//     '회사생활': ['인사평가', '상사 대응법', '팀워크'],
//     '커리어패스': ['장기 플랜', '자격증', '학습 방법'],
//   };

//   List<String> selectedKeywords = [];

//   void toggleKeyword(String keyword) {
//     setState(() {
//       if (selectedKeywords.contains(keyword)) {
//         selectedKeywords.remove(keyword);
//       } else {
//         if (selectedKeywords.length >= 5) {
//           Fluttertoast.showToast(msg: '최대 5개까지 선택 가능합니다.');
//           return;
//         }
//         selectedKeywords.add(keyword);
//       }
//     });
//     widget.onChanged(selectedKeywords);
//   }

//   void _onConfirm() {
//     if (selectedKeywords.length < 3) {
//       Fluttertoast.showToast(msg: '최소 3개의 키워드를 선택해야해요');
//       return;
//     }
//     widget.onNext();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final keywords = keywordMap[selectedCategory] ?? [];

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text('커피챗 키워드를 선택해주세요',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 8),
//           const Text('키워드는 커피챗 소개와,\n적합한 멘티 매칭을 위해서 사용돼요',
//               style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF))),
//           const SizedBox(height: 20),
//           // 카테고리 가로 리스트
//           SizedBox(
//             height: 40,
//             child: ListView.separated(
//               scrollDirection: Axis.horizontal,
//               itemCount: categories.length,
//               separatorBuilder: (_, __) => const SizedBox(width: 8),
//               itemBuilder: (context, index) {
//                 final category = categories[index];
//                 final isSelected = selectedCategory == category;
//                 return ChoiceChip(
//                   label: Text(category),
//                   selected: isSelected,
//                   onSelected: (_) => setState(() {
//                     selectedCategory = category;
//                   }),
//                   selectedColor: const Color(0xFF3E68FF),
//                   labelStyle: TextStyle(
//                       color: isSelected ? Colors.white : Colors.black87),
//                   backgroundColor: const Color(0xFFF1F3F5),
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 24),
//           // 키워드 리스트
//           Wrap(
//             spacing: 12,
//             runSpacing: 12,
//             children: keywords.map((k) {
//               final isSelected = selectedKeywords.contains(k);
//               return FilterChip(
//                 label: Text(k),
//                 selected: isSelected,
//                 onSelected: (_) => toggleKeyword(k),
//                 selectedColor: Colors.black87,
//                 labelStyle: TextStyle(
//                   color: isSelected ? Colors.white : Colors.black,
//                 ),
//                 backgroundColor: const Color(0xFFF1F3F5),
//                 checkmarkColor: Colors.white,
//                 shape: const StadiumBorder(),
//               );
//             }).toList(),
//           ),
//           const Spacer(),
//           // 확인 버튼
//           SizedBox(
//             width: double.infinity,
//             height: 48,
//             child: ElevatedButton(
//               onPressed: _onConfirm,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: selectedKeywords.length >= 3
//                     ? const Color(0xFF3E68FF)
//                     : const Color(0xFFE5E7EB),
//                 foregroundColor: selectedKeywords.length >= 3
//                     ? Colors.white
//                     : const Color(0xFF9CA3AF),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: const Text("확인"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class MentorKeywordStep extends StatefulWidget {
//   final VoidCallback onConfirm;
//   final Function(List<String>) onChanged;

//   const MentorKeywordStep({
//     super.key,
//     required this.onConfirm,
//     required this.onChanged,
//   });

//   @override
//   State<MentorKeywordStep> createState() => _MentorKeywordStepState();
// }

// class _MentorKeywordStepState extends State<MentorKeywordStep> {
//   final List<String> selected = [];

//   final List<String> categories = ['취업', '이직', '면접', '회사생활', '커리어패스'];

//   final Map<String, List<String>> keywordMap = {
//     '취업 전략': ['지원서 작성', '면접 준비', '기업문화', '직무분석'],
//     '직무 정보': ['직무별 요구사항', '직무 성장 가능성', '직무 장단점'],
//   };

//   void toggleKeyword(String keyword) {
//     setState(() {
//       if (selected.contains(keyword)) {
//         selected.remove(keyword);
//       } else {
//         selected.add(keyword);
//       }
//     });
//     widget.onChanged(selected);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text('커피챗 키워드를 선택해주세요',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 8),
//           const Text(
//             '키워드는 커피챗 소개와,\n적합한 멘티 매칭을 위해서 사용돼요',
//             style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
//           ),
//           const SizedBox(height: 20),
//           KeywordCategoryTabs(categories: categories),
//           const SizedBox(height: 20),
//           Expanded(
//             child: ListView(
//               children: keywordMap.entries.map((entry) {
//                 return KeywordTagSection(
//                   title: entry.key,
//                   tags: entry.value,
//                   selectedTags: selected,
//                   onTap: toggleKeyword,
//                 );
//               }).toList(),
//             ),
//           ),
//           const SizedBox(height: 20),
//           SizedBox(
//             width: double.infinity,
//             height: 48,
//             child: ElevatedButton(
//               onPressed: widget.onConfirm,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF3E68FF),
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: const Text("확인"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
