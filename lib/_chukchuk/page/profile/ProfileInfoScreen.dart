import 'package:flutter/material.dart';
import 'package:lms_app/_chukchuk/page/profile/ProfileFormScreen.dart';
import 'package:lms_app/utils/next_screen.dart';

// model class (공통 모델)
class ProfileInfo {
  final String title;
  final String? subtitle;

  ProfileInfo({required this.title, this.subtitle});
}

// enum for mode
enum ProfileInfoMode { education, certificate, link }

// Entry screen (공통 화면)
class ProfileInfoScreen extends StatelessWidget {
  final ProfileInfoMode mode;
  const ProfileInfoScreen({super.key, required this.mode});

  String get title {
    switch (mode) {
      case ProfileInfoMode.education:
        return "학력";
      case ProfileInfoMode.certificate:
        return "자격증";
      case ProfileInfoMode.link:
        return "링크";
    }
  }

  String? get subtitle {
    switch (mode) {
      case ProfileInfoMode.education:
        return "이전 학력부터 순차적으로 작성해주세요";
      case ProfileInfoMode.certificate:
        return "이전 자격증부터 순차적으로 작성해주세요";
      case ProfileInfoMode.link:
        return "전문성과 관련된 웹사이트를 작성해주세요";
    }
  }

  String get addButtonLabel {
    switch (mode) {
      case ProfileInfoMode.education:
        return "학력 추가";
      case ProfileInfoMode.certificate:
        return "자격증 추가";
      case ProfileInfoMode.link:
        return "링크 추가";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontSize: 16)),
        centerTitle: true,
        elevation: 0.5,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      backgroundColor: Colors.white,
      body: ProfileInfoBodySection(
          mode: mode,
          title: title,
          subtitle: subtitle,
          addButtonLabel: addButtonLabel),
      bottomNavigationBar: Container(
        height: 56,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child:
              Text("저장하기", style: TextStyle(color: Colors.grey, fontSize: 14)),
        ),
      ),
    );
  }
}

// Body section
class ProfileInfoBodySection extends StatefulWidget {
  final ProfileInfoMode mode;
  final String title;
  final String? subtitle;
  final String addButtonLabel;

  const ProfileInfoBodySection(
      {super.key,
      required this.mode,
      required this.title,
      required this.subtitle,
      required this.addButtonLabel});

  @override
  State<ProfileInfoBodySection> createState() => _ProfileInfoBodySectionState();
}

class _ProfileInfoBodySectionState extends State<ProfileInfoBodySection> {
  List<ProfileInfo> items = [
    ProfileInfo(title: "고려대학교", subtitle: "미디어커뮤니케이션 ・ 학사"),
    ProfileInfo(
        title: "NYU", subtitle: "Media, Culture, and Communication ・ 석사"),
  ];

  void _removeItem(int index) => setState(() => items.removeAt(index));

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          if (widget.subtitle != null)
            Text(widget.subtitle!,
                style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 24),

          /// + 추가 버튼
          GestureDetector(
            onTap: () {
              // TODO: 폼 화면으로 연결
              NextScreen.iOS(context, ProfileFormScreen(mode: widget.mode));
            },
            child: Container(
              height: 48,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add, size: 18, color: Colors.black),
                  const SizedBox(width: 8),
                  Text(widget.addButtonLabel,
                      style: const TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          /// 등록된 항목 리스트
          Column(
            children: List.generate(items.length, (index) {
              final item = items[index];
              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.title,
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold)),
                            if (item.subtitle != null) ...[
                              const SizedBox(height: 4),
                              Text(item.subtitle!,
                                  style: const TextStyle(
                                      fontSize: 13, color: Colors.grey)),
                            ]
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _removeItem(index),
                        child: const Icon(Icons.close,
                            size: 18, color: Colors.grey),
                      )
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1),
                  )
                ],
              );
            }),
          )
        ],
      ),
    );
  }
}
