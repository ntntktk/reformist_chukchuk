import 'package:flutter/material.dart';

/// **🌐 채용 사이트 로그인 후 이력서 가져오기**
class RecruitmentSiteSelector extends StatelessWidget {
  final String siteName;
  final Function(List<Map<String, String>>) onResumeFetched;

  const RecruitmentSiteSelector({
    super.key,
    required this.siteName,
    required this.onResumeFetched,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("$siteName 로그인"),
      content: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("채용 사이트 계정으로 로그인하여 이력서를 가져오세요."),
          SizedBox(height: 10),
          TextField(
            decoration: InputDecoration(labelText: "이메일"),
          ),
          TextField(
            obscureText: true,
            decoration: InputDecoration(labelText: "비밀번호"),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("취소"),
        ),
        TextButton(
          onPressed: () {
            /// 📂 **이력서 불러오기 (모의 데이터)**
            List<Map<String, String>> fetchedCareers = [
              {"company": "네이버", "position": "프론트엔드 개발자", "years": "3년"},
              {"company": "카카오", "position": "백엔드 엔지니어", "years": "2년"},
            ];
            onResumeFetched(fetchedCareers);
            Navigator.pop(context);
          },
          child: const Text("로그인 후 불러오기"),
        ),
      ],
    );
  }
}
