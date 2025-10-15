import 'package:flutter/material.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/terms/terms.dart';
// import 'package:celping/services/celping_service.dart';

class Terms extends StatefulWidget {
  const Terms({Key? key}) : super(key: key);

  @override
  _TermsState createState() => _TermsState();
}

class _TermsState extends State<Terms> {
  Map<String, dynamic> celpingService = {};
  Map<String, dynamic> locationService = {};
  Map<String, dynamic> personalService = {};

  @override
  void initState() {
    super.initState();
    _getTermsList();
  }

  Future<void> _getTermsList() async {
    final terms = await TermsService(apiClient: apiClient).getTerms();
    // CelpingService().getTerms();
    if (terms != null) {
      for (var term in terms) {
        switch (term['title']) {
          case '셀핑 서비스 이용약관':
            celpingService = term;
            break;
          case '위치기반 서비스 이용약관':
            locationService = term;
            break;
          default:
            personalService = term;
            break;
        }
      }
      setState(() {});
    }
  }

  void _navigateToWebView(String termType) {
    String? termUrl;

    switch (termType) {
      case 'service':
        termUrl = 'https://www.celping.com/celping_policy_221120.html';
        break;
      case 'personalInfo':
        termUrl = 'https://www.celping.com/celping_privacy_221120.html';
        break;
      case 'location':
        termUrl = 'https://www.celping.com/celping_position_221120.html';
        break;
    }

    if (termUrl != null) {
      Navigator.pushNamed(context, '/TermWebView', arguments: {'url': termUrl});
    }
  }

  Widget buildBody() {
    return Column(
      children: [
        // 셀핑 서비스 이용약관
        _buildTermItem(
          title: '셀핑 서비스 이용약관',
          onTap: () => _navigateToWebView('service'),
        ),

        // 개인정보 처리방침
        _buildTermItem(
          title: '개인정보 처리방침',
          onTap: () => _navigateToWebView('personalInfo'),
        ),

        // 위치기반 서비스 이용약관
        _buildTermItem(
          title: '위치기반 서비스 이용약관',
          onTap: () => _navigateToWebView('location'),
        ),

        // 사업자 정보확인
        _buildTermItem(
          title: '사업자 정보확인',
          onTap: () => Navigator.pushNamed(context, '/CompanyInfo'),
        ),
      ],
    );
  }

  Widget _buildTermItem({required String title, required VoidCallback onTap}) {
    return Column(
      children: [
        ListTile(
          title: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: onTap,
        ),
        const Divider(color: Color(0xFFF5F5F5)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('약관 및 정책'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: buildBody(),
        ),
      ),
    );
  }
}
