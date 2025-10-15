import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:lms_app/_celping/data/celping/celping.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
// import 'celping_service.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({Key? key}) : super(key: key);

  @override
  _SettingScreenState createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  // late CelpingService celpingService;
  bool alarmSetting = false;
  bool advertiseSetting = false;
  bool profilePublicSetting = false;
  String appVersion = "";
  String updateDate = "2023년 2월 23일";

  @override
  void initState() {
    super.initState();
    // celpingService = CelpingService();
    _loadSettings();
    _getAppVersion();
  }

  Future<void> _loadSettings() async {
    // Load settings from shared preferences or other local storage
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      alarmSetting = prefs.getBool('alarmSetting') ?? false;
      advertiseSetting = prefs.getBool('advertiseSetting') ?? false;
      profilePublicSetting = prefs.getBool('profilePublicSetting') ?? false;
    });
  }

  Future<void> _saveSetting(String key, bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  Future<void> _updateCelperSetting(String settingKey, bool value) async {
    try {
      await AuthService(apiClient: apiClient).putCelperInfoByIdx(0, {
        // celpingService.updateCelperInfo({
        settingKey: value,
      });
      _saveSetting(settingKey, value);
    } catch (e) {
      print("Error updating setting: $e");
    }
  }

  Future<void> _getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      appVersion = packageInfo.version;
    });
  }

  Widget buildBody() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text("알람 및 공개 설정", style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 10),
            _buildSettingRow(
              title: "앱 푸시 알림",
              value: alarmSetting,
              onChanged: (value) {
                setState(() => alarmSetting = value);
                _updateCelperSetting("alarm", value);
              },
            ),
            const SizedBox(height: 10),
            _buildSettingRow(
              title: "광고 메일 수신 여부",
              value: advertiseSetting,
              onChanged: (value) {
                setState(() => advertiseSetting = value);
                _updateCelperSetting("advertise", value);
              },
            ),
            const SizedBox(height: 10),
            _buildSettingRow(
              title: "프로필 공개",
              value: profilePublicSetting,
              onChanged: (value) {
                setState(() => profilePublicSetting = value);
                _updateCelperSetting("publicCelper", value);
              },
            ),
            if (!profilePublicSetting)
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: Text(
                  "프로필 비공개 시 셀퍼로 노출되지 않습니다.",
                  style: TextStyle(color: Colors.blue, fontSize: 12),
                ),
              ),
            const SizedBox(height: 30),
            Text("사용자 설정 및 기타", style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 10),
            _buildNavigationRow(
              title: "약관 및 정책",
              onTap: () => Navigator.pushNamed(context, '/terms'),
            ),
            const SizedBox(height: 10),
            _buildNavigationRow(
              title: "로그아웃",
              onTap: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                prefs.clear();
                Navigator.pushReplacementNamed(context, '/login');
                await AuthService(apiClient: apiClient)
                    .putCelperInfoByIdx(0, {"fcmToken": ""});
                // celpingService.updateCelperInfo({"fcmToken": ""});
              },
            ),
            const SizedBox(height: 10),
            _buildNavigationRow(
              title: "탈퇴하기",
              onTap: () => Navigator.pushNamed(context, '/signOut'),
            ),
            const Spacer(),
            Text(
              "현재버전 v$appVersion",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              updateDate,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingRow({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16)),
        Switch(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildNavigationRow({
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("앱 설정"),
      ),
      body: buildBody(),
    );
  }
}
