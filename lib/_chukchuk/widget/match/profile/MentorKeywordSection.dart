import 'package:flutter/material.dart';

class MentorKeywordSection extends StatefulWidget {
  final List<String> keywords;
  final Function(List<String>) onKeywordsUpdated; // ✅ 키워드 업데이트 콜백 추가

  const MentorKeywordSection({
    super.key,
    required this.keywords,
    required this.onKeywordsUpdated, // ✅ 필수 인자로 추가
  });

  @override
  _MentorKeywordSectionState createState() => _MentorKeywordSectionState();
}

class _MentorKeywordSectionState extends State<MentorKeywordSection> {
  bool isEditing = false; // 편집 모드 여부
  late List<String> keywords;

  @override
  void initState() {
    super.initState();
    keywords = List.from(widget.keywords); // 원본 데이터 복사
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 "대표 키워드" 타이틀 & 편집 버튼
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("대표 키워드",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () {
                  setState(() {
                    isEditing = !isEditing; // 편집 모드 토글
                  });

                  // ✅ 편집 모드 해제 시 변경된 키워드 부모에 전달
                  if (!isEditing) {
                    widget.onKeywordsUpdated(keywords);
                  }
                },
                child: Text(isEditing ? "저장" : "편집",
                    style: const TextStyle(fontSize: 14, color: Colors.grey)),
              ),
            ],
          ),
          const Divider(height: 1, thickness: 1), // 🔹 구분선
          const SizedBox(height: 8),

          /// 🔹 키워드 리스트 (편집 모드에 따라 UI 변경)
          Wrap(
            spacing: 8,
            children: keywords.map((keyword) {
              return isEditing
                  ? _buildEditableKeyword(keyword) // 🔹 편집 모드
                  : _buildStaticKeyword(keyword); // 🔹 일반 모드
            }).toList(),
          ),

          /// 🔹 키워드 추가 버튼 (편집 모드에서만 보임)
          if (isEditing)
            TextButton(
              onPressed: _addKeyword,
              child: const Text("+ 키워드 추가",
                  style: TextStyle(fontSize: 14, color: Colors.grey)),
            ),
        ],
      ),
    );
  }

  /// **📌 일반 모드: 키워드 버튼**
  Widget _buildStaticKeyword(String keyword) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(keyword, style: const TextStyle(fontSize: 14)),
    );
  }

  /// **📌 편집 모드: 키워드 버튼 (삭제 가능)**
  Widget _buildEditableKeyword(String keyword) {
    return GestureDetector(
      onTap: () => _removeKeyword(keyword), // 클릭 시 삭제
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(keyword, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 6),
            const Icon(Icons.close, size: 14, color: Colors.black54), // 삭제 아이콘
          ],
        ),
      ),
    );
  }

  /// **📌 키워드 추가**
  void _addKeyword() {
    setState(() {
      keywords.add("새 키워드"); // 기본 키워드 추가
    });
  }

  /// **📌 키워드 삭제**
  void _removeKeyword(String keyword) {
    setState(() {
      keywords.remove(keyword);
    });
  }
}
