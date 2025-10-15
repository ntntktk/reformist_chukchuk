import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/cupertino.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/volunteer/volunteer.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:your_app/services/celping_service.dart';

class VolunteerCertView extends StatefulWidget {
  const VolunteerCertView({Key? key}) : super(key: key);

  @override
  _VolunteerCertViewState createState() => _VolunteerCertViewState();
}

class _VolunteerCertViewState extends State<VolunteerCertView> {
  // final CelpingService _celpingService = CelpingService();

  late String dateTime;
  String birthDayY = '';
  String birthDayM = '';
  String birthDayD = '';
  String volunteerId = '';
  String email = '';
  String selectedSido = '전체';
  String selectedCenter = '';
  bool privacy = false;

  List<String> sidoList = ['전체'];
  List<String> centerList = ['전체'];
  int volunteerTotal = 0;
  int volunteerListPage = 0;
  bool volunteerListLast = false;
  List<dynamic> volunteerList = [];

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final today = DateTime.now();
    dateTime =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    await _initSiDo();
    setState(() {});
  }

  Future<void> _initSiDo() async {
    final regions = await VolunteerService(apiClient: apiClient)
        .getVolunteerCenter(type: 'SIDO', page: 0, sort: 'sido');
    // _celpingService.getVolunteerCenter(type: 'SIDO');
    if (regions != null) {
      setState(() {
        sidoList = [
          '전체',
          ...regions.data.map((region) => region['sido']).toList()
        ];
      });
    }
  }

  Future<void> _initCenter() async {
    if (selectedSido == '전체') {
      setState(() {
        centerList = ['전체'];
      });
      return;
    }

    final centers =
        await VolunteerService(apiClient: apiClient).getVolunteerCenter(
            page: 0,
            sort: 'name',
            // _celpingService.getVolunteerCenter(
            type: 'CENTER',
            sido: selectedSido);
    if (centers != null) {
      setState(() {
        centerList = [
          '전체',
          ...centers.data.map((center) => center['name']).toList()
        ];
      });
    }
  }

  Future<void> _initVolunteerList() async {
    final response =
        await VolunteerService(apiClient: apiClient).getVolunteerList(
      requestTime: dateTime,
      celperIdx: 1234, // Replace with actual user ID
      page: 0,
      sort: 'date',

      // date: dateTime.substring(0, 7),
      // _celpingService.getVolunteerList(
      // page: 0,
      // userId: 1234, // Replace with actual user ID
      // date: dateTime.substring(0, 7),
    );

    if (response != null) {
      setState(() {
        volunteerList = response.data['content'];
        volunteerTotal = response.data['totalElements'];
        volunteerListLast = response.data['last'];
        volunteerListPage = 1;
      });
    }
  }

  Future<void> _loadMoreVolunteerList() async {
    if (volunteerListLast) return;

    final response =
        await VolunteerService(apiClient: apiClient).getVolunteerList(
      // _celpingService.getVolunteerList(
      page: volunteerListPage,
      sort: 'date',
      requestTime: dateTime,
      celperIdx: 1234, // Replace with actual user ID
      // userId: 1234, // Replace with actual user ID
      // date: dateTime.substring(0, 7),
    );

    if (response != null) {
      setState(() {
        volunteerList.addAll(response.data['content']);
        volunteerListLast = response.data['last'];
        volunteerListPage++;
      });
    }
  }

  Future<void> _printCert() async {
    if (!privacy) {
      _showAlert('개인정보 수집 및 이용 동의서에 동의해주세요.');
      return;
    }

    if (!_validateInput()) {
      _showAlert('빈칸을 모두 채워주세요.');
      return;
    }

    final response =
        await VolunteerService(apiClient: apiClient).getVolunteerPDF(
      celperIdx: 1234, // Replace with actual user ID
      birthDay: '$birthDayY-$birthDayM-$birthDayD',
      volunteerCenterName: selectedCenter,
      requestTime: dateTime,
      // _celpingService.getVolunteerPDF(
      // userId: 1234, // Replace with actual user ID
      name: 'UserName', // Replace with actual user name
      // birthDate: '$birthDayY년 $birthDayM월 $birthDayD일',
      volunteerId: volunteerId,
      // center: '$selectedSido $selectedCenter',
      // date: dateTime.substring(0, 7),
      email: email,
    );

    if (response == null || response.data['result'] == 'FALSE') {
      _showAlert('봉사활동 인증서 발급에 실패하였습니다.\n계속 반복되면 관리자에게 문의해주세요.');
    } else {
      _showAlert('봉사활동 인증서를 발급했습니다.\n입력한 메일을 확인해주세요.');
    }
  }

  bool _validateInput() {
    return birthDayY.isNotEmpty &&
        birthDayM.isNotEmpty &&
        birthDayD.isNotEmpty &&
        volunteerId.isNotEmpty &&
        email.isNotEmpty &&
        selectedSido.isNotEmpty &&
        selectedCenter.isNotEmpty &&
        privacy;
  }

  void _showAlert(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }

  Widget buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 25),
          Text('기간: ${dateTime.split('-')[0]}년 ${dateTime.split('-')[1]}월',
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          // Add more widgets for input fields, dropdowns, and lists here
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('봉사셀핑 활동 인증'),
        ),
        body: buildBody(),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: _printCert,
            child: const Text('봉사활동 인증서 보내기'),
          ),
        ),
      ),
    );
  }
}
