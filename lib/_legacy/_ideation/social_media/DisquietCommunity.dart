import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: CommunityScreen(),
//     );
//   }
// }

class DisquietCommunityScreen extends StatelessWidget {
  const DisquietCommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('D* 커뮤니티'),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      drawer: buildDrawer(), // 왼쪽 메뉴
      body: buildBody(), // 메인 콘텐츠
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: buildBottomNavigationBar(), // 하단 네비게이션 바
    );
  }

  // 메인 콘텐츠 영역을 구성하는 buildBody 함수
  Widget buildBody() {
    return Row(
      children: [
        Expanded(
          flex: 3, // 메인 콘텐츠 영역 (게시물 리스트)
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(10.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: '로그를 작성해보세요...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 5, // 샘플 게시물 수
                  itemBuilder: (context, index) {
                    return buildPostCard();
                  },
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 1, // 우측 사이드바
          child: buildSidebar(),
        ),
      ],
    );
  }

  // 게시물 카드를 생성하는 함수
  Widget buildPostCard() {
    return Card(
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage:
                      NetworkImage('https://example.com/avatar.png'),
                ),
                SizedBox(width: 10),
                Text(
                  '이현우 - 2시간 전',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              '수백통의 로그에도 답장이 없다면? 답장이 오게 하는 방법.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.thumb_up, color: Colors.orange),
                SizedBox(width: 5),
                Text('10'),
                SizedBox(width: 20),
                Icon(Icons.comment, color: Colors.blue),
                SizedBox(width: 5),
                Text('2'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 우측 사이드바 구성 함수
  Widget buildSidebar() {
    return Container(
      padding: EdgeInsets.all(10),
      color: Colors.grey[200],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🔥 트렌딩 프로젝트',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          buildTrendingItem('Stashby', '새로 나온'),
          buildTrendingItem('GentleTalk', '새로 나온'),
          Divider(),
          Text(
            '📚 트렌딩 아티클',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          buildTrendingItem('스타트업 성공 전략', '인기글'),
        ],
      ),
    );
  }

  // 트렌딩 아이템을 생성하는 함수
  Widget buildTrendingItem(String title, String tag) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(Icons.trending_up, color: Colors.red),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Text(
            tag,
            style: TextStyle(color: Colors.orange),
          ),
        ],
      ),
    );
  }

  // 왼쪽 네비게이션 드로어(메뉴)
  Widget buildDrawer() {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child:
                Text('메뉴', style: TextStyle(color: Colors.white, fontSize: 24)),
          ),
          ListTile(leading: Icon(Icons.home), title: Text('홈')),
          ListTile(leading: Icon(Icons.search), title: Text('검색')),
          ListTile(leading: Icon(Icons.people), title: Text('커뮤니티')),
          ListTile(leading: Icon(Icons.settings), title: Text('설정')),
        ],
      ),
    );
  }

  // 하단 네비게이션 바
  Widget buildBottomNavigationBar() {
    return BottomNavigationBar(
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: '홈'),
        BottomNavigationBarItem(icon: Icon(Icons.school), label: '프로젝트'),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: '커뮤니티'),
      ],
      currentIndex: 0,
      onTap: (index) {
        // 페이지 전환 로직 추가 가능
      },
    );
  }
}
