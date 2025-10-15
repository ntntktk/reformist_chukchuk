import 'package:flutter/material.dart';

class MentorAgreementSection extends StatefulWidget {
  final Function(bool) onAgreementChanged;

  const MentorAgreementSection({super.key, required this.onAgreementChanged});

  @override
  _MentorAgreementScreenState createState() => _MentorAgreementScreenState();
}

class _MentorAgreementScreenState extends State<MentorAgreementSection> {
  bool isAllChecked = false;
  final List<bool> agreements = [false, false, false, false]; // 0~2 필수, 3 선택

  void _toggleAll(bool? value) {
    setState(() {
      isAllChecked = value!;
      for (int i = 0; i < agreements.length; i++) {
        agreements[i] = value;
      }
    });
    widget.onAgreementChanged(agreements.sublist(0, 3).every((e) => e));
  }

  void _toggleSingle(int index, bool? value) {
    setState(() {
      agreements[index] = value!;
      isAllChecked = agreements.every((e) => e);
    });
    widget.onAgreementChanged(agreements.sublist(0, 3).every((e) => e));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "약관 동의",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // 전체 동의
          CheckboxListTile(
            title: const Text("전체 동의"),
            value: isAllChecked,
            onChanged: _toggleAll,
          ),
          const Divider(),

          // 개별 약관 체크박스
          _buildAgreementItem(0, "서비스 이용약관 동의 (필수)", _showServiceTerms),
          _buildAgreementItem(1, "개인정보 수집 및 이용 동의 (필수)", _showPrivacyTerms),
          _buildAgreementItem(2, "결제 및 환불 규정 동의 (필수)", _showRefundTerms),
          _buildAgreementItem(3, "마케팅 및 프로모션 동의 (선택)", _showMarketingTerms),

          // const Spacer(),
        ],
      ),
    );
  }

  Widget _buildAgreementItem(int index, String title, VoidCallback onTap) {
    return CheckboxListTile(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontSize: 14))),
          TextButton(
            onPressed: onTap,
            child: const Text("보기", style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
      value: agreements[index],
      onChanged: (value) => _toggleSingle(index, value),
    );
  }

  void _showServiceTerms() {
    _showTermsDialog(
      "서비스 이용약관",
      "본 서비스는 멘토와 멘티 간의 지식 공유를 위한 플랫폼입니다. 멘토는 정확한 정보를 제공해야 하며, 허위 사실 기재 시 이용 제한될 수 있습니다.",
    );
  }

  void _showPrivacyTerms() {
    _showTermsDialog(
      "개인정보 수집 및 이용 동의",
      "수집하는 개인정보 항목: 이름, 연락처, 경력 사항 등. 해당 정보는 멘토 프로필 및 서비스 제공 목적으로 사용됩니다.",
    );
  }

  void _showRefundTerms() {
    _showTermsDialog(
      "결제 및 환불 규정",
      "결제 완료 후 멘토링 진행 24시간 전까지 취소 가능하며, 이후 취소 시 환불이 제한될 수 있습니다.",
    );
  }

  void _showMarketingTerms() {
    _showTermsDialog(
      "마케팅 및 프로모션 동의",
      "커피챗에서 제공하는 뉴스레터, 이벤트 정보 수신에 동의하는 경우 마케팅 정보를 제공받을 수 있습니다.",
    );
  }

  void _showTermsDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("닫기"),
            ),
          ],
        );
      },
    );
  }
}
