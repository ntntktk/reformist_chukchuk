import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

class QualificationResultScreen extends ConsumerStatefulWidget {
  final List<dynamic> resultList;

  const QualificationResultScreen({
    super.key,
    required this.resultList,
  });

  @override
  ConsumerState<QualificationResultScreen> createState() =>
      _QualificationResultScreenState();
}

class _QualificationResultScreenState
    extends ConsumerState<QualificationResultScreen> {
  final selectedItems = <int>{};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "멘토 등록",
          style: pretendardTextTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        leading: const BackButton(),
        centerTitle: true,
      ),
      body: buildBody(),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: selectedItems.isNotEmpty
              ? () {
                  // TODO: 다음 단계 처리
                }
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1B4BFF),
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text("다음"),
        ),
      ),
    );
  }

  Widget _buildCareerItemCard({
    required int index,
    required String company,
    required String displayText,
    required bool isCurrent,
  }) {
    final isSelected = selectedItems.contains(index);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedItems.remove(index);
          } else {
            selectedItems.add(index);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          // border: Border.all(
          //   color: isSelected ? const Color(0xFF1B4BFF) : Colors.grey.shade300,
          //   width: 1.5,
          // ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: isSelected,
              onChanged: (_) {
                setState(() {
                  if (isSelected) {
                    selectedItems.remove(index);
                  } else {
                    selectedItems.add(index);
                  }
                });
              },
              activeColor: const Color(0xFF1B4BFF),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(company.isNotEmpty ? company : '회사명 없음',
                      style: pretendardTextTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      )
                      // const TextStyle(
                      //   fontWeight: FontWeight.w600,
                      //   fontSize: 16,
                      // ),
                      ),
                  const SizedBox(height: 4),
                  Text(displayText,
                      style: pretendardTextTheme.bodySmall?.copyWith(
                        fontSize: 13,
                        color: isCurrent ? Colors.black : Colors.grey,
                        fontWeight:
                            isCurrent ? FontWeight.bold : FontWeight.normal,
                      )
                      //  TextStyle(
                      //   fontSize: 13,
                      //   color: isCurrent ? Colors.black : Colors.grey,
                      //   fontWeight:
                      //       isCurrent ? FontWeight.bold : FontWeight.normal,
                      // ),
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBody() {
    final filteredList = widget.resultList
        .where((item) => item['GaibjaGubun'] == '직장가입자')
        .toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("공개할 경력을 선택해주세요",
              style: pretendardTextTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 20,
              )
              //  TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          const SizedBox(height: 8),
          Text(
              "현재 재직중인 회사는 프로필에 필수로 공개돼요.\n재직 중인 회사의 경력이 1개월 미만인 경우, 정보를 불러오지 못할 수 있어요.",
              style: pretendardTextTheme.labelSmall?.copyWith(
                fontSize: 13,
                color: Colors.black54,
              )
              // TextStyle(color: Colors.black54, fontSize: 13),
              ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
                itemCount: filteredList.length,
                //  widget.resultList.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final item = filteredList[index];
                  final company = item['SaeobjaMyeongching'] ?? '';
                  final start =
                      (item['Chwideugil'] as String?)?.substring(0, 7) ?? '';
                  final endRaw = item['Sangsilil'] as String?;
                  final isCurrent = endRaw == null;
                  final end = isCurrent ? '재직중' : endRaw.substring(0, 7);
                  final displayText = '$start - $end';

                  return _buildCareerItemCard(
                    index: index,
                    company: company,
                    displayText: displayText,
                    isCurrent: isCurrent,
                  );
                }

                // itemBuilder: (context, index) {
                //   final item = filteredList[index];
                //   //  widget.resultList[index];
                //   final company = item['SaeobjaMyeongching'] ?? '';
                //   final start =
                //       (item['Chwideugil'] as String?)?.substring(0, 7) ?? '';
                //   final endRaw = item['Sangsilil'] as String?;
                //   final isCurrent = endRaw == null;
                //   final end = isCurrent ? '재직중' : endRaw.substring(0, 7);
                //   final displayText = '$start - $end';

                //   return GestureDetector(
                //     onTap: () {
                //       setState(() {
                //         if (selectedItems.contains(index)) {
                //           selectedItems.remove(index);
                //         } else {
                //           selectedItems.add(index);
                //         }
                //       });
                //     },
                //     child: Row(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         Checkbox(
                //           value: selectedItems.contains(index),
                //           onChanged: (_) {
                //             setState(() {
                //               if (selectedItems.contains(index)) {
                //                 selectedItems.remove(index);
                //               } else {
                //                 selectedItems.add(index);
                //               }
                //             });
                //           },
                //           activeColor: const Color(0xFF1B4BFF),
                //         ),
                //         const SizedBox(width: 8),
                //         Expanded(
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Text(
                //                 company,
                //                 style: const TextStyle(
                //                   fontWeight: FontWeight.bold,
                //                   fontSize: 16,
                //                 ),
                //               ),
                //               const SizedBox(height: 4),
                //               Text(
                //                 displayText,
                //                 style: TextStyle(
                //                   fontSize: 13,
                //                   color: isCurrent ? Colors.black : Colors.grey,
                //                   fontWeight: isCurrent
                //                       ? FontWeight.bold
                //                       : FontWeight.normal,
                //                 ),
                //               ),
                //             ],
                //           ),
                //         )
                //       ],
                //     ),
                //   );
                // },
                ),
          ),
        ],
      ),
    );
  }
}
