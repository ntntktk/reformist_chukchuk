import 'package:flutter/material.dart';

// 각 페이지 Import (예제에서는 간단히 Text 위젯으로 대체)
class CelperFollowerList extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('팔로워 목록'));
}

class CelperFollowList extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('팔로잉 목록'));
}

class ViewNotReadAlarm extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('읽지 않은 알림'));
}

class ViewReadAlarm extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('읽은 알림'));
}

class ViewTotal extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('전체'));
}

class ViewField extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('내 관심 분야'));
}

class ViewFollowing extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('팔로잉'));
}

class ViewPointManagementHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('포인트 홈'));
}

class ViewPointManagementAccumulate extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('적립 내역'));
}

class ViewPointManagementUse extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text('사용 내역'));
}

// FollowNavigator 구현
class FollowNavigator extends StatelessWidget {
  final int initialIndex;

  FollowNavigator({required this.initialIndex});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: initialIndex,
      child: Scaffold(
        appBar: AppBar(
          title: Text('팔로우'),
          bottom: TabBar(
            tabs: [
              Tab(text: '팔로워'),
              Tab(text: '팔로잉'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            CelperFollowerList(),
            CelperFollowList(),
          ],
        ),
      ),
    );
  }
}

// AlarmNavigator 구현
class AlarmNavigator extends StatelessWidget {
  final int initialIndex;

  AlarmNavigator({required this.initialIndex});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: initialIndex,
      child: Scaffold(
        appBar: AppBar(
          title: Text('알림'),
          bottom: TabBar(
            tabs: [
              Tab(text: '읽지 않은 알림'),
              Tab(text: '읽은 알림'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ViewNotReadAlarm(),
            ViewReadAlarm(),
          ],
        ),
      ),
    );
  }
}

// CelperSearchNavigator 구현
class CelperSearchNavigator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('셀퍼 검색'),
          bottom: TabBar(
            tabs: [
              Tab(text: '전체'),
              Tab(text: '내 관심분야'),
              Tab(text: '팔로잉'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ViewTotal(),
            ViewField(),
            ViewFollowing(),
          ],
        ),
      ),
    );
  }
}

// CelperPointManageMentNavigator 구현
class CelperPointManageMentNavigator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('포인트 관리'),
          bottom: TabBar(
            tabs: [
              Tab(text: '홈'),
              Tab(text: '적립내역'),
              Tab(text: '사용내역'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ViewPointManagementHome(),
            ViewPointManagementAccumulate(),
            ViewPointManagementUse(),
          ],
        ),
      ),
    );
  }
}
