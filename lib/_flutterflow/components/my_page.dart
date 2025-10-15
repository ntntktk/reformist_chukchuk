import 'package:flutter/material.dart';

class MyPageWidget extends StatelessWidget {
  const MyPageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Main background color
      body: CustomScrollView(
        slivers: [
          // Sliver AppBar (Header)
          SliverAppBar(
            backgroundColor: const Color(0xFF7C4FFF), // Purple background
            expandedHeight: 180.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
              title: const Text(
                '마이페이지',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Padding(
                padding:
                    const EdgeInsets.only(top: 56.0, left: 16.0, right: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Profile Section inside AppBar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'CELPY',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '3,500',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                              child: ClipOval(
                                child: Image.network(
                                  'https://via.placeholder.com/150',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black,
                              ),
                              child: const Icon(
                                Icons.edit,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              children: const [
                                Text(
                                  '3.5',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  '(12)',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: List.generate(
                                5,
                                (index) => Icon(
                                  index < 3 ? Icons.star : Icons.star_border,
                                  color: Colors.yellow,
                                  size: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Sliver List (Body)
          SliverList(
            delegate: SliverChildListDelegate(
              [
                // Notification Section
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      notificationTile('1', '신규요청', Colors.red),
                      notificationTile('27', '알림', Colors.blue),
                      notificationTile('103', '팔로워', Colors.blueAccent),
                      notificationTile('289', '팔로잉', Colors.green),
                    ],
                  ),
                ),
                const SizedBox(height: 24.0),

                // Profile and Settings Section
                settingTile(
                  title: '프로필 보기',
                  backgroundColor: const Color(0xFF7C4FFF),
                  textColor: Colors.white,
                  onTap: () {
                    print('프로필 보기 tapped');
                  },
                ),
                const SizedBox(height: 16.0),
                settingTile(
                  title: '기본정보 수정',
                  onTap: () {
                    print('기본정보 수정 tapped');
                  },
                ),
                settingTile(
                  title: '요청서 템플릿 관리',
                  textColor: Colors.green,
                  onTap: () {
                    print('요청서 템플릿 관리 tapped');
                  },
                ),
                settingTile(
                  title: '셀핑 이용권 관리',
                  onTap: () {
                    print('셀핑 이용권 관리 tapped');
                  },
                ),
                settingTile(
                  title: '셀퍼 차단 관리',
                  onTap: () {
                    print('셀퍼 차단 관리 tapped');
                  },
                ),
                const SizedBox(height: 24.0),

                // 기타 Section
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    '기타',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),
                settingTile(
                  title: '공지사항',
                  onTap: () {
                    print('공지사항 tapped');
                  },
                ),
                settingTile(
                  title: '고객지원',
                  onTap: () {
                    print('고객지원 tapped');
                  },
                ),
                settingTile(
                  title: '앱 설정',
                  onTap: () {
                    print('앱 설정 tapped');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget for Notification Tile
  Widget notificationTile(String count, String label, Color color) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4.0),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  // Widget for Setting Tile
  Widget settingTile({
    required String title,
    Color backgroundColor = Colors.white,
    Color textColor = Colors.black,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
        child: Container(
          height: 50.0,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: const Color(0xFFD9D9D9),
              width: 1.0,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16.0,
                  color: Color(0xFFB5B5B5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
