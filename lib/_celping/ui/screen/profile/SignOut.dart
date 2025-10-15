import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/celper/celper.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:your_app/services/celping_service.dart';

class SignOutScreen extends StatefulWidget {
  const SignOutScreen({Key? key}) : super(key: key);

  @override
  _SignOutScreenState createState() => _SignOutScreenState();
}

class _SignOutScreenState extends State<SignOutScreen> {
  // final CelpingService celpingService = CelpingService();
  bool checkService1 = false;
  bool checkService2 = false;
  bool checkService3 = false;
  bool checkService4 = false;
  String reason = '';
  String? choiceReason;
  bool focusInputBox = false;

  final List<Map<String, String>> reasonList = [
    {
      'label': '- 장기간 미사용 예정으로 인한 개인정보 노출우려',
      'value': '- 장기간 미사용 예정으로 인한 개인정보 노출우려'
    },
    {'label': '- 셀핑 지원시 불미스러운 상황 발생', 'value': '- 셀핑 지원시 불미스러운 상황 발생'},
    {
      'label': '- 셀핑 요청자가 무리한 요구를 하거나 불쾌한 언행을 해서',
      'value': '- 셀핑 요청자가 무리한 요구를 하거나 불쾌한 언행을 해서'
    },
    {'label': '- 셀핑 이용권이 비싸서', 'value': '- 셀핑 이용권이 비싸서'},
    {'label': '- 셀핑 지원 시 수익이 많지 않아서', 'value': '- 셀핑 지원 시 수익이 많지 않아서'},
    {'label': '- 셀핑 서비스에 전반 대한 불만족', 'value': '- 셀핑 서비스에 전반 대한 불만족'},
    {'label': '- 기타 (직접입력)', 'value': '- 기타 (직접입력)'},
  ];

  Future<void> onClickSignOut() async {
    try {
      await CelperService(apiClient: apiClient)
          .deleteCelperByCelperIdx(0); // Pass required data if needed
      // await celpingService.deleteCelperByIdx(); // Pass required data if needed
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
    } catch (e) {
      print("Sign out error: $e");
    }
  }

  Widget buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Center(
            child: Column(
              children: const [
                Text("회원탈퇴",
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 16),
                Text("정말로 회원을 탈퇴하시나요?", style: TextStyle(fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text("회원탈퇴시 아래의 사항을 확인해주세요.",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          buildCheckItem(
            "제공된 포인트등의 혜택을 더이상 받으실 수 없으며, 남은 보너스 포인트는 삭제됩니다.",
            checkService1,
            (value) => setState(() => checkService1 = value),
          ),
          buildCheckItem(
            "탈퇴 후 재가입 시 7일의 유예기간이 있으며, 기존의 어떠한 자료도 복구 할 수 없습니다.",
            checkService2,
            (value) => setState(() => checkService2 = value),
          ),
          buildCheckItem(
            "커뮤니티에 작성하신 글들은 삭제되지 않습니다.",
            checkService3,
            (value) => setState(() => checkService3 = value),
          ),
          buildCheckItem(
            "회원탈퇴 전 정산가능한 포인트를 정산받지 않으시면, 모두 소멸 됩니다.",
            checkService4,
            (value) => setState(() => checkService4 = value),
          ),
          const SizedBox(height: 20),
          const Text("회원탈퇴 이유를 선택해주세요.",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          DropdownButton<String>(
            isExpanded: true,
            hint: const Text("아래에서 탈퇴사유를 선택하세요"),
            value: choiceReason,
            items: reasonList
                .map((reason) => DropdownMenuItem(
                      value: reason['value'],
                      child: Text(reason['label']!),
                    ))
                .toList(),
            onChanged: (value) {
              setState(() {
                choiceReason = value;
                if (value != '- 기타 (직접입력)') {
                  reason = value!;
                }
              });
            },
          ),
          if (choiceReason == '- 기타 (직접입력)')
            TextField(
              onChanged: (value) => setState(() => reason = value),
              decoration: InputDecoration(
                hintText: "탈퇴사유 직접 입력",
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget buildCheckItem(String text, bool value, ValueChanged<bool> onChanged) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Checkbox(value: value, onChanged: onChanged as void Function(bool?)?),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("회원탈퇴")),
      body: buildBody(),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: ElevatedButton(
          onPressed:
              checkService1 && checkService2 && checkService3 && checkService4
                  ? onClickSignOut
                  : null,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
          ),
          child: const Text("회원 탈퇴 하기"),
        ),
      ),
    );
  }
}
