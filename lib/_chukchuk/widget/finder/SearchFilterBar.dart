import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lms_app/_chukchuk/supabase/api/search/search_controller.dart';

import 'package:lms_app/_chukchuk/widget/finder/FilterBottomSheet.dart';
import 'package:lms_app/_chukchuk/widget/finder/FilterButton.dart';

/// **📌 검색 필터 바 (다중 선택 가능)**
class SearchFilterBar extends ConsumerStatefulWidget {
  final Function(Map<String, Set<String>>) onFilterApplied;
  final VoidCallback onResetFilters;

  const SearchFilterBar({
    super.key,
    required this.onFilterApplied,
    required this.onResetFilters,
  });

  @override
  _SearchFilterBarState createState() => _SearchFilterBarState();
}

class _SearchFilterBarState extends ConsumerState<SearchFilterBar> {
  Set<String> selectedJobs = {};
  Set<String> selectedCompanies = {};
  Set<String> selectedCareers = {};

  /// **📌 필터 BottomSheet 열기**
  void _showFilterSheet(BuildContext context, String filterType) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return CCMentorFilterBottomSheet(
          initialFilterType: filterType,
          selectedJobs: selectedJobs,
          selectedCompanies: selectedCompanies,
          selectedCareers: selectedCareers,
          onFilterApplied: (jobs, companies, careers) {
            setState(() {
              selectedJobs = jobs;
              selectedCompanies = companies;
              selectedCareers = careers;
            });

            // ✅ 필터 변경 적용
            final appliedFilters = {
              "직무": selectedJobs,
              "회사": selectedCompanies,
              "연차": selectedCareers,
            };
            widget.onFilterApplied(appliedFilters);

            // ✅ 검색 실행
            ref.read(searchControllerProvider.notifier).searchMentors(
                  jobs: selectedJobs,
                  companies: selectedCompanies,
                  careers: selectedCareers,
                );
          },
          onResetFilters: resetFilters,
        );
      },
    );
  }

  /// **📌 필터 초기화**
  void resetFilters() {
    setState(() {
      selectedJobs.clear();
      selectedCompanies.clear();
      selectedCareers.clear();
    });

    // ✅ 필터 초기화 후 검색 실행
    widget.onResetFilters();
    ref.read(searchControllerProvider.notifier).searchMentors();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48, // 높이 고정 (버튼 높이에 맞게 조정)
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            CCFilterButton(
              label: "직무",
              selectedValue:
                  selectedJobs.isNotEmpty ? selectedJobs.join(", ") : "직무",
              onTap: () => _showFilterSheet(context, "직무"),
            ),
            const SizedBox(width: 8),
            CCFilterButton(
              label: "회사",
              selectedValue: selectedCompanies.isNotEmpty
                  ? selectedCompanies.join(", ")
                  : "회사",
              onTap: () => _showFilterSheet(context, "회사"),
            ),
            const SizedBox(width: 8),
            CCFilterButton(
              label: "연차",
              selectedValue: selectedCareers.isNotEmpty
                  ? selectedCareers.join(", ")
                  : "연차",
              onTap: () => _showFilterSheet(context, "연차"),
            ),
          ],
        ),
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
  //     child: Wrap(
  //       spacing: 8.w, // ✅ 버튼 간격 유지
  //       runSpacing: 8.h,
  //       children: [
  //         CCFilterButton(
  //           label: "직무",
  //           selectedValue:
  //               selectedJobs.isNotEmpty ? selectedJobs.join(", ") : "직무",
  //           onTap: () => _showFilterSheet(context, "직무"),
  //         ),
  //         CCFilterButton(
  //           label: "회사",
  //           selectedValue: selectedCompanies.isNotEmpty
  //               ? selectedCompanies.join(", ")
  //               : "회사",
  //           onTap: () => _showFilterSheet(context, "회사"),
  //         ),
  //         CCFilterButton(
  //           label: "연차",
  //           selectedValue:
  //               selectedCareers.isNotEmpty ? selectedCareers.join(", ") : "연차",
  //           onTap: () => _showFilterSheet(context, "연차"),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
