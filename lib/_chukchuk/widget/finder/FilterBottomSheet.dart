import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

/// **📌 필터 BottomSheet (직무, 회사, 연차 선택)**
class CCMentorFilterBottomSheet extends ConsumerStatefulWidget {
  final String initialFilterType;
  final Set<String> selectedJobs;
  final Set<String> selectedCompanies;
  final Set<String> selectedCareers;
  final Function(Set<String>, Set<String>, Set<String>) onFilterApplied;
  final VoidCallback onResetFilters;

  const CCMentorFilterBottomSheet({
    super.key,
    required this.initialFilterType,
    required this.selectedJobs,
    required this.selectedCompanies,
    required this.selectedCareers,
    required this.onFilterApplied,
    required this.onResetFilters,
  });

  @override
  _FilterBottomSheetState createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends ConsumerState<CCMentorFilterBottomSheet>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late Set<String> selectedJobs;
  late Set<String> selectedCompanies;
  late Set<String> selectedCareers;

  @override
  void initState() {
    super.initState();
    selectedJobs = {...widget.selectedJobs};
    selectedCompanies = {...widget.selectedCompanies};
    selectedCareers = {...widget.selectedCareers};

    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: _getInitialTabIndex(widget.initialFilterType),
    );
  }

  int _getInitialTabIndex(String filterType) {
    if (filterType == "직무") return 0;
    if (filterType == "회사") return 1;
    return 2;
  }

  List<String> _getFilterOptions(String filterType) {
    if (filterType == "직무") {
      return ["서비스 전체", "개발", "서비스기획", "디자인", "마케팅", "AI · 데이터", "인사"];
    } else if (filterType == "회사") {
      return ["대기업", "중소기업", "스타트업", "외국계기업", "다국적기업"];
    } else {
      return ["신입 (0-1년차)", "주니어 (1-3년차)", "시니어 (4-10년차)"];
    }
  }

  void _toggleSelection(String filterType, String value) {
    setState(() {
      if (filterType == "직무") {
        selectedJobs.contains(value)
            ? selectedJobs.remove(value)
            : selectedJobs.add(value);
      } else if (filterType == "회사") {
        selectedCompanies.contains(value)
            ? selectedCompanies.remove(value)
            : selectedCompanies.add(value);
      } else {
        selectedCareers.contains(value)
            ? selectedCareers.remove(value)
            : selectedCareers.add(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeRef = ref.watch(themeProvider);
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              labelStyle:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              unselectedLabelStyle:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
              indicatorColor: Colors.black,
              indicatorWeight: 2,
              indicatorPadding: EdgeInsets.only(left: 0),
              tabAlignment: TabAlignment.start,
              tabs: const [
                Tab(
                  height: 51,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 16),
                      child: Text("직무"),
                    ),
                  ),
                ),
                Tab(
                  height: 51,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 16),
                      child: Text("회사"),
                    ),
                  ),
                ),
                Tab(
                  height: 51,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 16),
                      child: Text("연차"),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// 🔹 **필터 선택 리스트**
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildFilterOptionList("직무", selectedJobs),
                _buildFilterOptionList("회사", selectedCompanies),
                _buildFilterOptionList("연차", selectedCareers),
              ],
            ),
          ),

          /// 🔹 **초기화 & 필터 적용 버튼**
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                /// 🔘 초기화 버튼
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        selectedJobs.clear();
                        selectedCompanies.clear();
                        selectedCareers.clear();
                      });
                      widget.onResetFilters();
                    },
                    child: Text(
                      "초기화",
                      style: TextStyle(
                        color: themeRef.gray400,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                /// 🔵 필터 적용 버튼
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onFilterApplied(
                          selectedJobs, selectedCompanies, selectedCareers);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      backgroundColor: themeRef.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      "필터 적용하기",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// **📌 필터 옵션 리스트 (직무 / 회사 / 연차)**
  Widget _buildFilterOptionList(String filterType, Set<String> selectedValues) {
    final options = _getFilterOptions(filterType);
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: options.length,
      separatorBuilder: (_, __) =>
          const Divider(height: 1, color: Color(0xFFE0E0E0)),
      itemBuilder: (context, index) {
        final option = options[index];
        final isSelected = selectedValues.contains(option);

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          title: Text(
            option,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.black : Colors.grey[800],
            ),
          ),
          tileColor: isSelected ? Colors.blue[50] : Colors.white,
          onTap: () => _toggleSelection(filterType, option),
        );
      },
    );
  }
}
