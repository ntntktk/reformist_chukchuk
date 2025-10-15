import 'package:flutter/material.dart';
import 'CoffeeChatTopicForm.dart';

class MentorCoffeeChatTopicStep extends StatefulWidget {
  final VoidCallback onNext;
  final Function(List<Map<String, String>>) onChanged;

  const MentorCoffeeChatTopicStep({
    super.key,
    required this.onNext,
    required this.onChanged,
  });

  @override
  State<MentorCoffeeChatTopicStep> createState() =>
      _MentorCoffeeChatTopicStepState();
}

class _MentorCoffeeChatTopicStepState extends State<MentorCoffeeChatTopicStep> {
  List<Map<String, String>> topics = [
    {"title": "", "content": ""}
  ];

  void _addTopic() {
    if (topics.length >= 5) return; // 최대 5개까지 허용
    setState(() {
      topics.add({"title": "", "content": ""});
    });
  }

  bool get _isAllValid {
    return topics.every((t) =>
        t["title"]!.trim().isNotEmpty && t["content"]!.trim().isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '커피챗 주제를 작성해주세요',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            '커피챗 주제는 3개 이상 작성했을 때\n멘티들의 커피챗 신청 확률이 높아요',
            style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              itemCount: topics.length,
              separatorBuilder: (_, __) => const SizedBox(height: 24),
              itemBuilder: (context, index) {
                final topic = topics[index];
                return CoffeeChatTopicForm(
                  title: topic["title"] ?? "",
                  content: topic["content"] ?? "",
                  onTitleChanged: (val) {
                    setState(() {
                      topics[index]["title"] = val;
                      widget.onChanged(topics);
                    });
                  },
                  onContentChanged: (val) {
                    setState(() {
                      topics[index]["content"] = val;
                      widget.onChanged(topics);
                    });
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: topics.length >= 5 ? null : _addTopic,
              icon: Icon(Icons.add,
                  size: 18,
                  color: topics.length >= 5 ? Colors.grey : Colors.black),
              label: Text(
                '주제 추가',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: topics.length >= 5 ? Colors.grey : Colors.black87,
                ),
              ),
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFF1F3F5),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            // TextButton.icon(
            //   onPressed: _addTopic,
            //   style: TextButton.styleFrom(
            //     backgroundColor: const Color(0xFFF1F3F5),
            //     foregroundColor: Colors.black87,
            //     padding: const EdgeInsets.symmetric(vertical: 12),
            //     shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(12)),
            //   ),
            //   icon: const Icon(Icons.add, size: 18),
            //   label: const Text(
            //     '주제 추가',
            //     style: TextStyle(fontWeight: FontWeight.w500),
            //   ),
            // ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _isAllValid ? widget.onNext : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isAllValid
                    ? const Color(0xFF3E68FF)
                    : Colors.grey.shade300,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("다음"),
            ),
          ),
        ],
      ),
    );
  }
}
