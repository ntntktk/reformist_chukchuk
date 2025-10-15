import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_chukchuk/supabase/api/auth/auth_controller.dart';
import 'package:lms_app/_chukchuk/supabase/api/matching/matching_controller.dart';
import 'package:lms_app/_chukchuk/widget/match/request/CustomDropdown.dart';
import 'package:lms_app/_chukchuk/widget/match/request/CustomMatchButton.dart';
import 'package:lms_app/_chukchuk/widget/match/request/CustomSelectableList.dart';

import 'package:multi_dropdown/multi_dropdown.dart';

/// **멘토 매칭 화면**
class CCMentorMatchingScreen extends ConsumerWidget {
  const CCMentorMatchingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final matchingController = ref.watch(matchingControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("멘토 매칭")),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text("멘토 매칭",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(
                "안녕하세요, ${user?.name}님! 멘토 매칭을 통해\n더 나은 커리어를 만들어보세요.",
              ),
              SizedBox(height: 20),
              CustomMultiDropdown(
                // CustomDropdown(
                label: "직무",
                items: ["BX 디자인", "UX 디자인", "프론트엔드 개발", "백엔드 개발"],
                initialValues: ["BX 디자인"],
                // initialValue: "BX 디자인",
                onChanged: (selected) {
                  print("선택된 직무: $selected");
                },
              ),
              CustomCompanySelection(
                label: "회사 형태",
                items: ["대기업", "스타트업", "공기업", "프리랜서"],
                initialValues: ["대기업"],
                onChanged: (selectedItems) {
                  print("선택된 회사 형태: $selectedItems");
                },
              ),
              // CustomTagSelection(
              //   label: "회사 형태",
              //   tags: ["대기업", "스타트업", "공기업", "프리랜서"],
              //   onChanged: (selectedTags) {
              //     print("선택된 회사 형태: $selectedTags");
              //   },
              // ),
              CustomMentorKeywordsSelection(
                label: "멘토 키워드",
                careerOptions: ["지방대", "전문대", "인서울", "포트폴리오", "낮은학점"],
                keywordOptions: ["지방대", "전문대"],
                initialSelectedKeywords: ["지방대", "인서울"],
                initialSelectedCareers: ["주니어(1-3년차)"],
                onKeywordsChanged: (selectedKeywords) {
                  print("선택된 멘토 키워드: $selectedKeywords");
                },
                onCareersChanged: (selectedDropdown) {
                  print("선택된 멘토 키워드: $selectedDropdown");
                },
              ),

              // CustomMentorKeywordsSelection(
              //   label: "멘토 키워드",
              //   dropdownItems: ["지방대", "전문대", "인서울", "포트폴리오", "낮은학점"],
              //   initialSelectedKeywords: ["지방대", "인서울"],
              //   // initialDropdownValue: "지방대",
              //   keywordOptions: ["지방대", "전문대"],
              //   // keywordChips: ["지방대", "전문대"],
              //   onKeywordChanged: (selectedKeywords) {
              //     print("선택된 멘토 키워드: $selectedKeywords");
              //   },
              //   onDropdownChanged: (selectedDropdown) {
              //     print("선택된 멘토 키워드: $selectedDropdown");
              //   },
              // ),
              // CustomMultiDropdown(
              //   // CustomDropdown(
              //   label: "멘토 커리어 패스",
              //   items: ["주니어(1-3년차)", "미드레벨(4-7년차)", "시니어(8년차 이상)"],
              //   initialValues: ["주니어(1-3년차)"],
              //   // initialValue: "주니어(1-3년차)",
              //   onChanged: (selected) {
              //     print("선택된 커리어 패스: $selected");
              //   },
              // ),
              CustomCoffeeChatSelection(
                label: "커피챗 주제",
                topicOptions: ["구직/이직을 위한 스킬", "취업전략", "커리어 개발", "업계 트렌드"],
                initialSelectedTopics: ["구직/이직을 위한 스킬"],
                maxSelections: 3,
                onTopicChanged: (selectedTopics) {
                  print("선택된 커피챗 주제: $selectedTopics");
                },
              ),
              // CustomTagSelection(
              //   label: "커피챗 주제",
              //   tags: ["구직/이직을 위한 스킬", "취업전략", "커리어 개발", "업계 트렌드"],
              //   onChanged: (selectedTags) {
              //     print("선택된 커피챗 주제: $selectedTags");
              //   },
              // ),
              SizedBox(height: 20),
              CustomSelectableList(
                label: "멘토 스타일",
                options: [
                  "시간 약속을 잘 지키는 멘토가 좋아요.",
                  "내 얘기를 잘 들어주는 멘토가 좋아요.",
                  "경험이 풍부한 멘토가 좋아요.",
                  "도전적인 멘토가 좋아요."
                ],
                onChanged: (selectedOptions) {
                  print("선택된 멘토 스타일: $selectedOptions");
                },
              ),
              SizedBox(height: 20),
              CustomMatchButton(
                onPressed: () async {
                  if (user == null) return;

                  try {
                    // ✅ 멘토 매칭 요청 생성
                    await ref
                        .read(matchingControllerProvider.notifier)
                        .createMatching(
                          // TODO:
                          menteeIdx: user.idx ?? 0,
                          mentorIdx: 1,
                          matchType: 'coffeechat',
                          // requestedTime: DateTime.now().toIso8601String(),
                        );

                    // ✅ 성공 메시지
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("멘토 매칭 요청이 제출되었습니다!")),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("매칭 요청 실패: $e")),
                    );
                  }
                },
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomCompanySelection extends StatefulWidget {
  final String label;
  final List<String> items;
  final List<String> initialValues;
  final ValueChanged<List<String>> onChanged;

  const CustomCompanySelection({
    super.key,
    required this.label,
    required this.items,
    required this.initialValues,
    required this.onChanged,
  });

  @override
  _CustomCompanySelectionState createState() => _CustomCompanySelectionState();
}

class _CustomCompanySelectionState extends State<CustomCompanySelection> {
  late MultiSelectController<String> _controller;
  late List<DropdownItem<String>> dropdownItems;

  @override
  void initState() {
    super.initState();
    _controller = MultiSelectController<String>();

    dropdownItems = widget.items.map((item) {
      return DropdownItem<String>(label: item, value: item);
    }).toList();

    // 초기 선택값 설정
    _controller.setItems(dropdownItems);
    _controller
        .selectWhere((item) => widget.initialValues.contains(item.value));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[300], // UI 스타일 적용
            borderRadius: BorderRadius.circular(6),
          ),
          child: MultiDropdown<String>(
            controller: _controller,
            items: dropdownItems,
            onSelectionChange: (selectedItems) {
              widget.onChanged(selectedItems.map((item) => item).toList());
            },
            maxSelections: widget.items.length, // 모든 항목 선택 가능
            chipDecoration: ChipDecoration(
              backgroundColor: Colors.white,
              labelStyle: const TextStyle(color: Colors.black),
              borderRadius: BorderRadius.circular(4),
              deleteIcon: const Icon(Icons.close, size: 14),
            ),
            fieldDecoration: FieldDecoration(
              borderRadius: 8.0,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            ),
            dropdownDecoration: DropdownDecoration(
              borderRadius: BorderRadius.circular(8),
              elevation: 1.0,
              backgroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class CustomMentorKeywordsSelection extends StatefulWidget {
  final String label;
  final List<String> careerOptions;
  final List<String> keywordOptions;
  final List<String> initialSelectedCareers;
  final List<String> initialSelectedKeywords;
  final ValueChanged<List<String>> onCareersChanged;
  final ValueChanged<List<String>> onKeywordsChanged;

  const CustomMentorKeywordsSelection({
    super.key,
    required this.label,
    required this.careerOptions,
    required this.keywordOptions,
    required this.initialSelectedCareers,
    required this.initialSelectedKeywords,
    required this.onCareersChanged,
    required this.onKeywordsChanged,
  });

  @override
  _CustomMentorKeywordsSelectionState createState() =>
      _CustomMentorKeywordsSelectionState();
}

class _CustomMentorKeywordsSelectionState
    extends State<CustomMentorKeywordsSelection> {
  late List<String> selectedCareers;
  late List<String> selectedKeywords;

  final MultiSelectController<String> _careerSelectController =
      MultiSelectController<String>();
  final MultiSelectController<String> _keywordSelectController =
      MultiSelectController<String>();

  @override
  void initState() {
    super.initState();
    selectedCareers = List.from(widget.initialSelectedCareers);
    selectedKeywords = List.from(widget.initialSelectedKeywords);

    // 다중 선택 드롭다운 초기화
    _careerSelectController.setItems(
      widget.careerOptions
          .map((career) => DropdownItem<String>(label: career, value: career))
          .toList(),
    );

    _keywordSelectController.setItems(
      widget.keywordOptions
          .map(
              (keyword) => DropdownItem<String>(label: keyword, value: keyword))
          .toList(),
    );
  }

  /// ✅ 경력 선택 (다중 선택 드롭다운)
  void _onCareersSelected(List<String> selectedItems) {
    setState(() {
      selectedCareers = selectedItems;
    });
    widget.onCareersChanged(selectedCareers);
  }

  /// ✅ 키워드 선택 (칩 형태)
  void _onKeywordsSelected(List<String> selectedItems) {
    setState(() {
      selectedKeywords = selectedItems;
    });
    widget.onKeywordsChanged(selectedKeywords);
  }

  /// ✅ 키워드 제거
  void _removeKeyword(String keyword) {
    setState(() {
      selectedKeywords.remove(keyword);
    });
    widget.onKeywordsChanged(selectedKeywords);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 라벨
        Text(widget.label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),

        // 다중 선택 드롭다운 (경력 선택)
        MultiDropdown<String>(
          controller: _careerSelectController,
          onSelectionChange: _onCareersSelected,
          chipDecoration: const ChipDecoration(
            labelStyle: TextStyle(fontSize: 14),
            backgroundColor: Colors.grey,
          ),
          fieldDecoration: const FieldDecoration(
            border: InputBorder.none,
            labelText: "관심 멘토 경력 선택",
          ),
          dropdownDecoration: const DropdownDecoration(
            backgroundColor: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(6)),
          ),
          items: widget.careerOptions
              .map((career) =>
                  DropdownItem<String>(label: career, value: career))
              .toList(),
        ),
        const SizedBox(height: 12),

        // 다중 선택 키워드 (칩 UI)
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.keywordOptions.map((keyword) {
            final isSelected = selectedKeywords.contains(keyword);
            return GestureDetector(
              onTap: () {
                if (isSelected) {
                  _removeKeyword(keyword);
                } else {
                  _onKeywordsSelected([...selectedKeywords, keyword]);
                }
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.grey[800] : Colors.grey[300],
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  keyword,
                  style: TextStyle(
                    fontSize: 14,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 12),

        // 선택된 키워드 리스트 (삭제 가능)
        Column(
          children: selectedKeywords.map((keyword) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(keyword, style: const TextStyle(fontSize: 14)),
                  GestureDetector(
                    onTap: () => _removeKeyword(keyword),
                    child: const Icon(Icons.close, size: 18),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// class CustomMentorKeywordsSelection extends StatefulWidget {
//   final String label;
//   final List<String> dropdownItems;
//   final List<String> keywordOptions;
//   final List<String> initialSelectedKeywords;
//   final ValueChanged<List<String>> onKeywordChanged;
//   final ValueChanged<String> onDropdownChanged;

//   const CustomMentorKeywordsSelection({
//     super.key,
//     required this.label,
//     required this.dropdownItems,
//     required this.keywordOptions,
//     required this.initialSelectedKeywords,
//     required this.onKeywordChanged,
//     required this.onDropdownChanged,
//   });

//   @override
//   _CustomMentorKeywordsSelectionState createState() =>
//       _CustomMentorKeywordsSelectionState();
// }

// class _CustomMentorKeywordsSelectionState
//     extends State<CustomMentorKeywordsSelection> {
//   late String selectedDropdownValue;
//   late List<String> selectedKeywords;
//   final MultiSelectController<String> _multiSelectController =
//       MultiSelectController<String>();

//   @override
//   void initState() {
//     super.initState();
//     selectedDropdownValue = widget.dropdownItems.first;
//     selectedKeywords = List.from(widget.initialSelectedKeywords);
//     _multiSelectController.setItems(
//       widget.keywordOptions
//           .map(
//               (keyword) => DropdownItem<String>(label: keyword, value: keyword))
//           .toList(),
//     );
//   }

//   void _onKeywordsSelected(List<String> selectedItems) {
//     setState(() {
//       selectedKeywords = selectedItems; // ✅ 이미 String 리스트이므로 변환 불필요
//     });

//     widget.onKeywordChanged(selectedKeywords);
//   }

//   // void _onKeywordsSelected(List<DropdownItem<String>> selectedItems) {
//   //   setState(() {
//   //     selectedKeywords = selectedItems.map((item) => item.value).toList();
//   //   });
//   //   widget.onKeywordChanged(selectedKeywords);
//   // }

//   void _onDropdownChanged(String? newValue) {
//     if (newValue != null) {
//       setState(() {
//         selectedDropdownValue = newValue;
//       });
//       widget.onDropdownChanged(newValue);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(widget.label,
//             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 8),
//         // 상단 드롭다운 (경력 선택)
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//           decoration: BoxDecoration(
//             color: Colors.grey[300], // UI 스타일 적용
//             borderRadius: BorderRadius.circular(6),
//           ),
//           child: DropdownButtonHideUnderline(
//             child: DropdownButton<String>(
//               value: selectedDropdownValue,
//               isExpanded: true,
//               items: widget.dropdownItems.map((String item) {
//                 return DropdownMenuItem<String>(
//                   value: item,
//                   child: Text(item, style: const TextStyle(fontSize: 14)),
//                 );
//               }).toList(),
//               onChanged: _onDropdownChanged,
//             ),
//           ),
//         ),
//         const SizedBox(height: 8),
//         // 다중 선택 드롭다운
//         MultiDropdown<String>(
//           controller: _multiSelectController,
//           onSelectionChange: (selectedItems) {
//             _onKeywordsSelected(selectedItems); // ✅ String 리스트를 받는 함수 호출
//           },
//           chipDecoration: const ChipDecoration(
//             labelStyle: TextStyle(fontSize: 14),
//             backgroundColor: Colors.grey,
//           ),
//           fieldDecoration: const FieldDecoration(
//             border: InputBorder.none,
//             labelText: "관심 멘토 키워드 선택",
//           ),
//           dropdownDecoration: const DropdownDecoration(
//             backgroundColor: Colors.white,
//             borderRadius: BorderRadius.all(Radius.circular(6)),
//           ),
//           items: widget.keywordOptions
//               .map((keyword) =>
//                   DropdownItem<String>(label: keyword, value: keyword))
//               .toList(),
//         ),

//         // MultiDropdown<String>(
//         //   controller: _multiSelectController,
//         //   onSelectionChange: _onKeywordsSelected,
//         //   chipDecoration: const ChipDecoration(
//         //     labelStyle: TextStyle(fontSize: 14),
//         //     backgroundColor: Colors.grey,
//         //   ),
//         //   fieldDecoration: const FieldDecoration(
//         //     border: InputBorder.none,
//         //     labelText: "관심 멘토 키워드 선택",
//         //   ),
//         //   dropdownDecoration: const DropdownDecoration(
//         //     backgroundColor: Colors.white,
//         //     borderRadius: BorderRadius.all(Radius.circular(6)),
//         //   ),
//         //   items: widget.keywordOptions
//         //       .map((keyword) => DropdownItem<String>(label: keyword, value: keyword))
//         //       .toList(),
//         // ),
//         const SizedBox(height: 12),
//         // 선택된 키워드 리스트 (삭제 가능)
//         Column(
//           children: selectedKeywords.map((keyword) {
//             return Container(
//               margin: const EdgeInsets.symmetric(vertical: 4),
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(6),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(keyword, style: const TextStyle(fontSize: 14)),
//                   GestureDetector(
//                     onTap: () {
//                       _multiSelectController
//                           .disableWhere((item) => item.value == keyword);
//                       _onKeywordsSelected(_multiSelectController.selectedItems
//                           .map(
//                             (item) => item.value,
//                           )
//                           .toList());
//                     },
//                     child: const Icon(Icons.close, size: 18),
//                   ),
//                 ],
//               ),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }
// }

// class CustomMentorKeywordsSelection extends StatefulWidget {
//   final String label;
//   final List<String> dropdownItems;
//   final String initialDropdownValue;
//   final List<String> keywordChips;
//   final ValueChanged<List<String>> onKeywordChanged;
//   final ValueChanged<String> onDropdownChanged;

//   const CustomMentorKeywordsSelection({
//     super.key,
//     required this.label,
//     required this.dropdownItems,
//     required this.initialDropdownValue,
//     required this.keywordChips,
//     required this.onKeywordChanged,
//     required this.onDropdownChanged,
//   });

//   @override
//   _CustomMentorKeywordsSelectionState createState() =>
//       _CustomMentorKeywordsSelectionState();
// }

// class _CustomMentorKeywordsSelectionState
//     extends State<CustomMentorKeywordsSelection> {
//   late String selectedDropdownValue;
//   late List<String> selectedKeywords;

//   @override
//   void initState() {
//     super.initState();
//     selectedDropdownValue = widget.initialDropdownValue;
//     selectedKeywords = List.from(widget.keywordChips);
//   }

//   void _removeKeyword(String keyword) {
//     setState(() {
//       selectedKeywords.remove(keyword);
//     });
//     widget.onKeywordChanged(selectedKeywords);
//   }

//   void _addKeyword(String keyword) {
//     if (!selectedKeywords.contains(keyword)) {
//       setState(() {
//         selectedKeywords.add(keyword);
//       });
//       widget.onKeywordChanged(selectedKeywords);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(widget.label,
//             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 8),
//         // 상단 드롭다운 (경력 선택)
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//           decoration: BoxDecoration(
//             color: Colors.grey[300], // UI 스타일 적용
//             borderRadius: BorderRadius.circular(6),
//           ),
//           child: DropdownButtonHideUnderline(
//             child: DropdownButton<String>(
//               value: selectedDropdownValue,
//               isExpanded: true,
//               items: widget.dropdownItems.map((String item) {
//                 return DropdownMenuItem<String>(
//                   value: item,
//                   child: Text(item, style: const TextStyle(fontSize: 14)),
//                 );
//               }).toList(),
//               onChanged: (newValue) {
//                 if (newValue != null) {
//                   setState(() {
//                     selectedDropdownValue = newValue;
//                   });
//                   widget.onDropdownChanged(newValue);
//                 }
//               },
//             ),
//           ),
//         ),
//         const SizedBox(height: 8),
//         // 키워드 선택 리스트
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: [
//             for (var keyword in ["지방대", "전문대", "인서울", "포트폴리오", "낮은학점"])
//               GestureDetector(
//                 onTap: () => _addKeyword(keyword),
//                 child: Container(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[300],
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   child: Text(keyword, style: const TextStyle(fontSize: 14)),
//                 ),
//               ),
//           ],
//         ),
//         const SizedBox(height: 12),
//         // 선택된 키워드 리스트 (삭제 가능)
//         Column(
//           children: selectedKeywords.map((keyword) {
//             return Container(
//               margin: const EdgeInsets.symmetric(vertical: 4),
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(6),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(keyword, style: const TextStyle(fontSize: 14)),
//                   GestureDetector(
//                     onTap: () => _removeKeyword(keyword),
//                     child: const Icon(Icons.close, size: 18),
//                   ),
//                 ],
//               ),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }
// }

class CustomCoffeeChatSelection extends StatefulWidget {
  final String label;
  final List<String> topicOptions;
  final List<String> initialSelectedTopics;
  final int maxSelections;
  final ValueChanged<List<String>> onTopicChanged;

  const CustomCoffeeChatSelection({
    super.key,
    required this.label,
    required this.topicOptions,
    required this.initialSelectedTopics,
    this.maxSelections = 3,
    required this.onTopicChanged,
  });

  @override
  _CustomCoffeeChatSelectionState createState() =>
      _CustomCoffeeChatSelectionState();
}

class _CustomCoffeeChatSelectionState extends State<CustomCoffeeChatSelection> {
  late List<String> selectedTopics;

  @override
  void initState() {
    super.initState();
    selectedTopics = List.from(widget.initialSelectedTopics);
  }

  void _toggleTopic(String topic) {
    setState(() {
      if (selectedTopics.contains(topic)) {
        selectedTopics.remove(topic);
      } else {
        if (selectedTopics.length < widget.maxSelections) {
          selectedTopics.add(topic);
        }
      }
    });
    widget.onTopicChanged(selectedTopics);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(
          "커피챗에서 얻고 싶은 정보 최대 ${widget.maxSelections}가지를 선택해주세요.",
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.topicOptions.map((topic) {
            bool isSelected = selectedTopics.contains(topic);
            return GestureDetector(
              onTap: () => _toggleTopic(topic),
              child: Container(
                width: 100, // 이미지 UI 크기 조정
                height: 80,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.grey[400] : Colors.grey[300],
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.black),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      topic,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 14),
                    ),
                    if (isSelected)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: GestureDetector(
                          onTap: () => _toggleTopic(topic),
                          child: const Icon(Icons.close, size: 16),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }).toList()
            ..add(
              GestureDetector(
                onTap: () {
                  // 추가 버튼 로직 (예: 사용자 입력을 받을 수 있음)
                },
                child: Container(
                  width: 100,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.black),
                  ),
                  child: const Icon(Icons.add, size: 24),
                ),
              ),
            ),
        ),
      ],
    );
  }
}

/// **멘토 매칭 화면**
// class CCMentorMatchingScreen extends ConsumerWidget {
//   const CCMentorMatchingScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final user = ref.watch(currentUserProvider);
//     // final requestController = ref.watch(requestsControllerProvider);
//     final matchingController = ref.watch(matchingControllerProvider);

//     return Scaffold(
//       appBar: AppBar(title: const Text("멘토 매칭")),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 20),
//               Text("멘토 매칭",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               Text(
//                 "안녕하세요, ${user?.fullName}님! 멘토 매칭을 통해\n더 나은 커리어를 만들어보세요.",
//               ),
//               SizedBox(height: 20),
//               CustomDropdown(
//                 label: "직무",
//                 items: ["BX 디자인", "UX 디자인", "프론트엔드 개발", "백엔드 개발"],
//                 initialValue: "BX 디자인",
//                 onChanged: (selected) {
//                   print("선택된 직무: $selected");
//                 },
//               ),
//               // CustomDropdown(label: "직무", value: "BX 디자인"),
//               CustomTagSelection(
//                 label: "회사 형태",
//                 tags: ["대기업", "스타트업", "공기업", "프리랜서"],
//                 onChanged: (selectedTags) {
//                   print("선택된 회사 형태: $selectedTags");
//                 },
//               ),
//               // CustomTagSelection(label: "회사 형태", tags: ["대기업", "스타트업"]),
//               CustomDropdown(
//                 label: "멘토 커리어 패스",
//                 items: ["주니어(1-3년차)", "미드레벨(4-7년차)", "시니어(8년차 이상)"],
//                 initialValue: "주니어(1-3년차)",
//                 onChanged: (selected) {
//                   print("선택된 커리어 패스: $selected");
//                 },
//               ),

//               // CustomDropdown(label: "멘토 커리어 패스", value: "주니어(1-3년차)"),
//               CustomTagSelection(
//                 label: "커피챗 주제",
//                 tags: ["구직/이직을 위한 스킬", "취업전략", "커리어 개발", "업계 트렌드"],
//                 onChanged: (selectedTags) {
//                   print("선택된 커피챗 주제: $selectedTags");
//                 },
//               ),
//               // CustomTagSelection(
//               //     label: "커피챗 주제", tags: ["구직/이직을 위한 스킬", "취업전략"]),
//               SizedBox(height: 20),
//               // Text("멘토 스타일",
//               //     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               CustomSelectableList(
//                 label: "멘토 스타일",
//                 options: [
//                   "시간 약속을 잘 지키는 멘토가 좋아요.",
//                   "내 얘기를 잘 들어주는 멘토가 좋아요.",
//                   "경험이 풍부한 멘토가 좋아요.",
//                   "도전적인 멘토가 좋아요."
//                 ],
//                 onChanged: (selectedOptions) {
//                   print("선택된 멘토 스타일: $selectedOptions");
//                 },
//               ),

//               // CustomSelectableList(
//               //   options: [
//               //     "시간 약속을 잘 지키는 멘토가 좋아요.",
//               //     "내 얘기를 잘 들어주는 멘토가 좋아요.",
//               //     "실무 경험이 많은 멘토를 원해요.",
//               //     "긍정적인 에너지를 가진 멘토를 원해요."
//               //   ],
//               // ),
//               SizedBox(height: 20),
//               CustomMatchButton(
//                 onPressed: () async {
//                   if (user == null) return;

//                   await ref
//                       .read(requestsControllerProvider.notifier)
//                       .createRequest(
//                         mentorId: '',
//                         userId: user.id,
//                         category: "멘토 매칭",
//                         details: "BX 디자인 멘토 요청",
//                       );

//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text("멘토 매칭 요청이 제출되었습니다!")),
//                   );
//                 },
//               ),
//               SizedBox(height: 40),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class CCMentorMatchingScreen extends ConsumerWidget {
//   const CCMentorMatchingScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final user = ref.watch(currentUserProvider);
//     return Scaffold(
//       appBar: AppBar(title: const Text("멘토 매칭")),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 20),
//               Text("멘토매칭",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               Text(
//                 "안녕하세요, ${user?.fullName}님! 멘토매칭을 통해\n더 나은 커리어를 만들어보세요.",
//                 // "○○○님께 가장 잘 어울리는 멘토를 매칭해드려요",
//               ),
//               SizedBox(height: 20),
//               CustomDropdown(label: "직무", value: "BX 디자인"),
//               CustomTagSelection(label: "회사 형태", tags: ["대기업", "스타트업"]),
//               CustomDropdown(label: "멘토 커리어 패스", value: "주니어(1-3년차)"),
//               CustomTagSelection(
//                   label: "커피챗 주제", tags: ["구직/이직을 위한 스킬", "취업전략"]),
//               SizedBox(height: 20),
//               Text("멘토 스타일",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               CustomSelectableList(
//                 options: [
//                   "시간 약속을 잘 지키는 멘토가 좋아요.",
//                   "내 얘기를 잘 들어주는 멘토가 좋아요.",
//                   "내 얘기를 잘 들어주는 멘토가 좋아요.",
//                   "내 얘기를 잘 들어주는 멘토가 좋아요."
//                 ],
//               ),
//               SizedBox(height: 20),
//               CustomMatchButton(),
//               SizedBox(height: 40),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
