import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/model/mentor_model.dart';
import 'package:lms_app/_chukchuk/widget/finder/MentorCard.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// 📌 멘토 검색 결과 리스트 위젯
class MentorSearchResultList extends StatefulWidget {
  final List<Mentor> filteredMentors;
  final VoidCallback onResetFilters;

  const MentorSearchResultList({
    super.key,
    required this.filteredMentors,
    required this.onResetFilters,
  });

  @override
  State<MentorSearchResultList> createState() => _MentorSearchResultListState();
}

class _MentorSearchResultListState extends State<MentorSearchResultList> {
  String _selectedSort = "인기순";

  /// 🔹 정렬 기준에 따라 멘토 리스트 정렬
  List<Mentor> getSortedMentors() {
    List<Mentor> sortedList = List.from(widget.filteredMentors);

    switch (_selectedSort) {
      case "평점순":
        // TODO: 평점 정렬 로직 추가
        // sortedList.sort((a, b) => b.rating?.compareTo(a.rating ?? -1) ?? 0);
        break;
      case "리뷰 많은 순":
        // TODO: 리뷰 정렬 로직 추가
        // sortedList.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
        break;
      default: // 인기순 (기본)
        break;
    }
    return sortedList;
  }

  /// 🔹 정렬 모달 바텀시트
  void _showSortBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: ['인기순', '평점순', '리뷰 많은 순'].map((option) {
            return ListTile(
              title: Text(
                option,
                style: TextStyle(
                  fontWeight: _selectedSort == option
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
              onTap: () {
                setState(() {
                  _selectedSort = option;
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  /// 🔹 상단 정렬 버튼 위젯
  Widget _buildSortButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: () => _showSortBottomSheet(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _selectedSort,
                    style: pretendardTextTheme.labelSmall?.copyWith(
                      fontSize: 14,
                      color: const Color(0xFF4B4B4B),
                      fontWeight: FontWeight.w500,
                    ),
                    // const TextStyle(
                    //   fontSize: 14,
                    //   color: Color(0xFF4B4B4B),
                    //   fontWeight: FontWeight.w500,
                    // ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    size: 18,
                    color: Color(0xFF4B4B4B),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 검색 결과가 없을 때의 UI
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 60, color: Colors.grey),
          const SizedBox(height: 10),
          const Text(
            "검색 결과가 없습니다.",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            "다른 검색 조건을 시도하거나 필터를 초기화해주세요.",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 15),
          ElevatedButton.icon(
            onPressed: widget.onResetFilters,
            icon: const Icon(Icons.refresh),
            label: const Text("필터 초기화"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 멘토 카드 리스트 UI
  Widget _buildMentorList(List<Mentor> mentors) {
    return Column(
      children: mentors
          .map((mentor) => CCSearchedMentorCard(mentor: mentor))
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sortedMentors = getSortedMentors();

    return Column(
      children: [
        _buildSortButton(),
        sortedMentors.isEmpty
            ? _buildEmptyState()
            : _buildMentorList(sortedMentors),
      ],
    );
  }
}
