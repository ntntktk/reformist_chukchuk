import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/survey/PreQuestionScreen.dart';
import 'package:lms_app/_chukchuk/widget/survey/TopicSelectionTile.dart';
import 'package:lms_app/utils/next_screen.dart';
// import 'topic_selection_tile.dart'; // TopicSelectionTile 위젯을 import

class TopicSelectionScreen extends StatefulWidget {
  final void Function(dynamic) onNext;
  const TopicSelectionScreen({super.key, required this.onNext});

  @override
  _TopicSelectionScreenState createState() => _TopicSelectionScreenState();
}

class _TopicSelectionScreenState extends State<TopicSelectionScreen> {
  String? selectedTopic;

  final List<String> topics = [
    "취업",
    "이직",
    "면접",
    "자소서/이력서",
  ];

  void _onTopicSelected(String topic) {
    setState(() {
      selectedTopic = topic;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("커피챗 예약"),
      //   backgroundColor: Colors.grey[200],
      //   elevation: 0,
      //   actions: [
      //     IconButton(
      //       icon: const Icon(Icons.close),
      //       onPressed: () => Navigator.pop(context),
      //     ),
      //   ],
      // ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              "어떤 커피챗 주제로 대화하고 싶으신가요?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Column(
              children: topics.map((topic) {
                return TopicSelectionTile(
                  title: topic,
                  isSelected: selectedTopic == topic,
                  onTap: () => _onTopicSelected(topic),
                );
              }).toList(),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: selectedTopic != null
                      ? () {
                          widget.onNext({
                            "category": selectedTopic!,
                          });
                        }
                      : null,
                  // onPressed: selectedTopic != null
                  //     ? () {
                  //         widget.onNext();
                  //         // NextScreen.iOS(context, PreQuestionScreen());
                  //       }
                  //     : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        selectedTopic != null ? Colors.black : Colors.grey[400],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "다음",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
