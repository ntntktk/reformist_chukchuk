import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MultiProfileCarouselScreen(),
  ));
}

class MultiProfileCarouselScreen extends StatefulWidget {
  const MultiProfileCarouselScreen({super.key});

  @override
  _ProfileCarouselScreenState createState() => _ProfileCarouselScreenState();
}

class _ProfileCarouselScreenState extends State<MultiProfileCarouselScreen>
    with SingleTickerProviderStateMixin {
  int activeIndex = 0;

  final List<Map<String, dynamic>> profiles = [
    {
      "name": "나누구",
      "role": "녹 스토어 운영자",
      "phone": "010-1234-5678",
      "linkedin": "@nooc.store",
      "instagram": "@nooc.store.sns",
      "intro": "녹 스토어를 운영하고 있어요 :)",
      "background":
          "https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0?w=1000",
      "image":
          "https://image.lexica.art/full_webp/dcd8002f-908a-4e0b-991c-7a9a516e6a66",
      "links": [
        {
          "title": "GPTs",
          "url":
              "https://chatgpt.com/g/g-Dyw3gWhVQ-romantic-poetry-writing-coach-sisseugi-koci"
        },
        {"title": "내 블로그", "url": "https://myblog.com"},
        {"title": "인스타그램", "url": "https://instagram.com/myprofile"},
        {"title": "유튜브", "url": "https://youtube.com/mychannel"},
      ]
    },
    {
      "name": "홍길동",
      "role": "프리랜서 디자이너",
      "phone": "010-5678-1234",
      "linkedin": "@hong.design",
      "instagram": "@hong.design.sns",
      "intro": "프리랜서로 디자인 작업을 하고 있어요 :)",
      "background":
          "https://images.unsplash.com/photo-1508921912186-1d1a45ebb3c1?w=1000",
      "image":
          "https://image.lexica.art/full_webp/6c874282-af2f-448d-b7e4-c5a48e3bf8eb",
      "links": [
        {
          "title": "GPTs",
          "url":
              "https://chatgpt.com/g/g-c1iWakBh2-udiyi-dijain-cwieob-kocing-poteupolrio-myeonjeob-dijain-raiting-munje-haegyeolhyeong-poteupolrio"
        },
        {"title": "포트폴리오", "url": "https://portfolio.com"},
        {"title": "링크드인", "url": "https://linkedin.com/myprofile"},
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CarouselSlider.builder(
              itemCount: profiles.length,
              itemBuilder: (context, index, realIndex) {
                return buildProfileCard(profiles[index]);
              },
              options: CarouselOptions(
                height: 650,
                enlargeCenterPage: true,
                enableInfiniteScroll: true,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 5),
                onPageChanged: (index, reason) {
                  setState(() {
                    activeIndex = index;
                  });
                },
              ),
            ),
            const SizedBox(height: 20),
            buildIndicator(),
          ],
        ),
      ),
    );
  }

  // 프로필 카드 UI
  Widget buildProfileCard(Map<String, dynamic> profile) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(blurRadius: 10, color: Colors.black12, spreadRadius: 2)
        ],
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // 배경 이미지
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3), BlendMode.darken),
              child: Image.network(
                profile['background'],
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 원형 프로필 사진 및 빛나는 경계 링
          Positioned(
            top: 120,
            child: Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Colors.purple, Colors.orange, Colors.pinkAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 47,
                  backgroundImage: NetworkImage(profile['image']),
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(top: 200),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(profile['name'],
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text(profile['role'],
                      style: TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 20),
                  buildContactButtons(),
                  const SizedBox(height: 20),
                  buildInfoSection(profile),
                  const SizedBox(height: 20),
                  LinkTreeComponent(links: profile['links']),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 연락처 버튼 섹션
  Widget buildContactButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _iconButton(Icons.phone, '전화'),
        _iconButton(Icons.message, '문자'),
        _iconButton(Icons.link, '링크드인'),
        _iconButton(Icons.qr_code, 'QR'),
      ],
    );
  }

  // 연락처 정보 표시 섹션
  Widget buildInfoSection(Map<String, dynamic> profile) {
    return Column(
      children: [
        _infoTile('휴대폰번호', profile['phone']),
        _infoTile('링크드인', profile['linkedin']),
        _infoTile('인스타그램', profile['instagram']),
        _infoTile('자기소개', profile['intro']),
      ],
    );
  }

  // 아이콘 버튼 위젯
  Widget _iconButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.deepPurple),
        const SizedBox(height: 5),
        Text(label,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      ],
    );
  }

  // 정보 표시 위젯
  Widget _infoTile(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 5),
          Text(subtitle,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          const Divider(),
        ],
      ),
    );
  }

  // 닷 인디케이터
  Widget buildIndicator() {
    return AnimatedSmoothIndicator(
      activeIndex: activeIndex,
      count: profiles.length,
      effect: ExpandingDotsEffect(
        dotHeight: 10,
        dotWidth: 10,
        activeDotColor: Colors.deepPurple,
        dotColor: Colors.grey.shade400,
      ),
    );
  }
}

// LinkTree 스타일 컴포넌트
class LinkTreeComponent extends StatelessWidget {
  final List<Map<String, String>> links;

  LinkTreeComponent({required this.links});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: links.map((link) => _buildLinkButton(link)).toList(),
    );
  }

  Widget _buildLinkButton(Map<String, String> link) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      child: GestureDetector(
        onTap: () {
          launchUrl(Uri.parse(link['url']!));
          // print("Navigating to: ${link['url']}");
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              colors: [Colors.purpleAccent, Colors.deepPurple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.link, color: Colors.white, size: 28),
                SizedBox(width: 16),
                Expanded(
                  child: Text(
                    link['title']!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// class LinkTreeComponent extends StatelessWidget {
//   final List<Map<String, String>> links;

//   LinkTreeComponent({required this.links});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: links.map((link) => _buildLinkButton(link)).toList(),
//     );
//   }

//   Widget _buildLinkButton(Map<String, String> link) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 40),
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.deepPurple,
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//         ),
//         onPressed: () => print("Navigating to: ${link['url']}"),
//         child: Text(link['title']!,
//             style: TextStyle(fontSize: 18, color: Colors.white)),
//       ),
//     );
//   }
// }

// class MultiProfileCarouselScreen extends StatefulWidget {
//   const MultiProfileCarouselScreen({super.key});

//   @override
//   _ProfileCarouselScreenState createState() => _ProfileCarouselScreenState();
// }

// class _ProfileCarouselScreenState extends State<MultiProfileCarouselScreen>
//     with SingleTickerProviderStateMixin {
//   int activeIndex = 0;

//   final List<Map<String, dynamic>> profiles = [
//     {
//       "name": "나누구",
//       "role": "녹 스토어 운영자",
//       "phone": "010-1234-5678",
//       "linkedin": "@nooc.store",
//       "instagram": "@nooc.store.sns",
//       "intro": "녹 스토어를 운영하고 있어요 :)",
//       "image":
//           "https://image.lexica.art/full_webp/dcd8002f-908a-4e0b-991c-7a9a516e6a66",
//       // "https://via.placeholder.com/150",
//       "links": [
//         {"title": "내 블로그", "url": "https://myblog.com"},
//         {"title": "인스타그램", "url": "https://instagram.com/myprofile"},
//         {"title": "유튜브", "url": "https://youtube.com/mychannel"},
//       ]
//     },
//     {
//       "name": "홍길동",
//       "role": "프리랜서 디자이너",
//       "phone": "010-5678-1234",
//       "linkedin": "@hong.design",
//       "instagram": "@hong.design.sns",
//       "intro": "프리랜서로 디자인 작업을 하고 있어요 :)",
//       "image":
//           "https://image.lexica.art/full_webp/6c874282-af2f-448d-b7e4-c5a48e3bf8eb",
//       // "https://via.placeholder.com/150",
//       "links": [
//         {"title": "포트폴리오", "url": "https://portfolio.com"},
//         {"title": "링크드인", "url": "https://linkedin.com/myprofile"},
//       ]
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[200],
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CarouselSlider.builder(
//               itemCount: profiles.length,
//               itemBuilder: (context, index, realIndex) {
//                 return buildProfileCard(profiles[index]);
//               },
//               options: CarouselOptions(
//                 height: 650,
//                 enlargeCenterPage: true,
//                 enableInfiniteScroll: true,
//                 autoPlay: true,
//                 autoPlayInterval: Duration(seconds: 5),
//                 onPageChanged: (index, reason) {
//                   setState(() {
//                     activeIndex = index;
//                   });
//                 },
//               ),
//             ),
//             const SizedBox(height: 20),
//             buildIndicator(),
//           ],
//         ),
//       ),
//     );
//   }

//   // 프로필 카드 UI
//   Widget buildProfileCard(Map<String, dynamic> profile) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 20),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(blurRadius: 10, color: Colors.black12, spreadRadius: 2)
//         ],
//       ),
//       child: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // 상단 프로필 이미지 및 배경
//             Container(
//               height: 150,
//               decoration: BoxDecoration(
//                 color: Colors.deepPurple,
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//               ),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 30),
//                   CircleAvatar(
//                     radius: 40,
//                     backgroundImage: NetworkImage(profile['image']),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 10),
//             Text(profile['name'],
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 5),
//             Text(profile['role'],
//                 style: TextStyle(fontSize: 16, color: Colors.grey)),
//             const SizedBox(height: 20),

//             buildContactButtons(),

//             const SizedBox(height: 20),

//             buildInfoSection(profile),

//             const SizedBox(height: 20),

//             // 링크트리 섹션 추가
//             LinkTreeComponent(links: profile['links']),
//           ],
//         ),
//       ),
//     );
//   }

//   // 연락처 버튼 섹션
//   Widget buildContactButtons() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         _iconButton(Icons.phone, '전화'),
//         _iconButton(Icons.message, '문자'),
//         _iconButton(Icons.link, '링크드인'),
//         _iconButton(Icons.qr_code, 'QR'),
//       ],
//     );
//   }

//   // 연락처 정보 표시 섹션
//   Widget buildInfoSection(Map<String, dynamic> profile) {
//     return Column(
//       children: [
//         _infoTile('휴대폰번호', profile['phone']),
//         _infoTile('링크드인', profile['linkedin']),
//         _infoTile('인스타그램', profile['instagram']),
//         _infoTile('자기소개', profile['intro']),
//       ],
//     );
//   }

//   // 아이콘 버튼 위젯
//   Widget _iconButton(IconData icon, String label) {
//     return Column(
//       children: [
//         Icon(icon, size: 30, color: Colors.deepPurple),
//         const SizedBox(height: 5),
//         Text(label,
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
//       ],
//     );
//   }

//   // 정보 표시 위젯
//   Widget _infoTile(String title, String subtitle) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: TextStyle(fontSize: 14, color: Colors.grey)),
//           const SizedBox(height: 5),
//           Text(subtitle,
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//           const Divider(),
//         ],
//       ),
//     );
//   }

//   // 닷 인디케이터
//   Widget buildIndicator() {
//     return AnimatedSmoothIndicator(
//       activeIndex: activeIndex,
//       count: profiles.length,
//       effect: ExpandingDotsEffect(
//         dotHeight: 10,
//         dotWidth: 10,
//         activeDotColor: Colors.deepPurple,
//         dotColor: Colors.grey.shade400,
//       ),
//     );
//   }
// }

// // LinkTree 스타일 컴포넌트
// class LinkTreeComponent extends StatelessWidget {
//   final List<Map<String, String>> links;

//   LinkTreeComponent({required this.links});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: links.map((link) => _buildLinkButton(link)).toList(),
//     );
//   }

//   Widget _buildLinkButton(Map<String, String> link) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 40),
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.deepPurple,
//           padding: EdgeInsets.symmetric(vertical: 15),
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//         ),
//         onPressed: () {
//           print("Navigating to: ${link['url']}");
//         },
//         child: Text(
//           link['title']!,
//           style: TextStyle(fontSize: 18, color: Colors.white),
//         ),
//       ),
//     );
//   }
// }

// class MultiProfileCarouselScreen extends StatefulWidget {
//   const MultiProfileCarouselScreen({super.key});

//   @override
//   _ProfileCarouselScreenState createState() => _ProfileCarouselScreenState();
// }

// class _ProfileCarouselScreenState extends State<MultiProfileCarouselScreen>
//     with SingleTickerProviderStateMixin {
//   int activeIndex = 0;
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;

//   // 프로필 데이터 리스트
//   final List<Map<String, String>> profiles = [
//     {
//       "name": "나누구",
//       "role": "녹 스토어 운영자",
//       "phone": "010-1234-5678",
//       "linkedin": "@nooc.store",
//       "instagram": "@nooc.store.sns",
//       "intro": "녹 스토어를 운영하고 있어요 :)",
//       "image":
//           "https://image.lexica.art/full_webp/dcd8002f-908a-4e0b-991c-7a9a516e6a66"
//       // "https://via.placeholder.com/150"
//     },
//     {
//       "name": "홍길동",
//       "role": "프리랜서 디자이너",
//       "phone": "010-5678-1234",
//       "linkedin": "@hong.design",
//       "instagram": "@hong.design.sns",
//       "intro": "프리랜서로 디자인 작업을 하고 있어요 :)",
//       "image":
//           "https://image.lexica.art/full_webp/6c874282-af2f-448d-b7e4-c5a48e3bf8eb"
//       // "https://via.placeholder.com/150"
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _controller =
//         AnimationController(vsync: this, duration: Duration(milliseconds: 800));
//     _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   // 프로필 카드 UI
//   Widget buildProfileCard(Map<String, String> profile) {
//     return FadeTransition(
//       opacity: _fadeAnimation,
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 20),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(blurRadius: 10, color: Colors.black12, spreadRadius: 2)
//           ],
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Container(
//                 height: 150,
//                 decoration: BoxDecoration(
//                   color: Colors.deepPurple,
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//                 ),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 30),
//                     CircleAvatar(
//                       radius: 40,
//                       backgroundImage: NetworkImage(profile['image']!),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Text(profile['name']!,
//                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//               const SizedBox(height: 5),
//               Text(profile['role']!,
//                   style: TextStyle(fontSize: 16, color: Colors.grey)),
//               const SizedBox(height: 20),
//               buildContactButtons(),
//               const SizedBox(height: 20),
//               buildInfoSection(profile),
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // 연락처 버튼 섹션
//   Widget buildContactButtons() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         _iconButton(Icons.phone, '전화'),
//         _iconButton(Icons.message, '문자'),
//         _iconButton(Icons.link, '링크드인'),
//         _iconButton(Icons.qr_code, 'QR'),
//       ],
//     );
//   }

//   // 연락처 정보 표시 섹션
//   Widget buildInfoSection(Map<String, String> profile) {
//     return Column(
//       children: [
//         _infoTile('휴대폰번호', profile['phone']!),
//         _infoTile('링크드인', profile['linkedin']!),
//         _infoTile('인스타그램', profile['instagram']!),
//         _infoTile('자기소개', profile['intro']!),
//       ],
//     );
//   }

//   // 아이콘 버튼 위젯
//   Widget _iconButton(IconData icon, String label) {
//     return Column(
//       children: [
//         Icon(icon, size: 30, color: Colors.deepPurple),
//         const SizedBox(height: 5),
//         Text(label,
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
//       ],
//     );
//   }

//   // 정보 표시 위젯
//   Widget _infoTile(String title, String subtitle) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: TextStyle(fontSize: 14, color: Colors.grey)),
//           const SizedBox(height: 5),
//           Text(subtitle,
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//           const Divider(),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[200],
//       body: buildBody(),
//     );
//   }

//   // 빌드 바디 함수로 분리
//   Widget buildBody() {
//     return Center(
//       child: SingleChildScrollView(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CarouselSlider.builder(
//               itemCount: profiles.length,
//               itemBuilder: (context, index, realIndex) {
//                 return buildProfileCard(profiles[index]);
//               },
//               options: CarouselOptions(
//                 height: 600,
//                 enlargeCenterPage: true,
//                 enableInfiniteScroll: true,
//                 autoPlay: true,
//                 autoPlayInterval: Duration(seconds: 5),
//                 onPageChanged: (index, reason) {
//                   setState(() {
//                     activeIndex = index;
//                   });
//                 },
//               ),
//             ),
//             const SizedBox(height: 20),
//             buildIndicator(),
//           ],
//         ),
//       ),
//     );
//   }

//   // 닷 인디케이터
//   Widget buildIndicator() {
//     return AnimatedSmoothIndicator(
//       activeIndex: activeIndex,
//       count: profiles.length,
//       effect: ExpandingDotsEffect(
//         dotHeight: 10,
//         dotWidth: 10,
//         activeDotColor: Colors.deepPurple,
//         dotColor: Colors.grey.shade400,
//       ),
//     );
//   }
// }

// void main() {
//   runApp(MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: MultiProfileCarouselScreen(),
//   ));
// }

// class MultiProfileCarouselScreen extends StatefulWidget {
//   const MultiProfileCarouselScreen({super.key});

//   @override
//   _ProfileCarouselScreenState createState() => _ProfileCarouselScreenState();
// }

// class _ProfileCarouselScreenState extends State<MultiProfileCarouselScreen>
//     with SingleTickerProviderStateMixin {
//   int activeIndex = 0;
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;

//   // 프로필 데이터 리스트
//   final List<Map<String, String>> profiles = [
//     {
//       "name": "나누구",
//       "role": "녹 스토어 운영자",
//       "phone": "010-1234-5678",
//       "linkedin": "@nooc.store",
//       "instagram": "@nooc.store.sns",
//       "intro": "녹 스토어를 운영하고 있어요 :)",
//       "image":
//           "https://image.lexica.art/full_webp/dcd8002f-908a-4e0b-991c-7a9a516e6a66"
//       // "https://via.placeholder.com/150"
//     },
//     {
//       "name": "홍길동",
//       "role": "프리랜서 디자이너",
//       "phone": "010-5678-1234",
//       "linkedin": "@hong.design",
//       "instagram": "@hong.design.sns",
//       "intro": "프리랜서로 디자인 작업을 하고 있어요 :)",
//       "image":
//           "https://image.lexica.art/full_webp/6c874282-af2f-448d-b7e4-c5a48e3bf8eb"
//       // "https://via.placeholder.com/150"
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _controller =
//         AnimationController(vsync: this, duration: Duration(milliseconds: 800));
//     _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   // 프로필 카드 UI
//   Widget buildProfileCard(Map<String, String> profile) {
//     return FadeTransition(
//       opacity: _fadeAnimation,
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 20),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(blurRadius: 10, color: Colors.black12, spreadRadius: 2)
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // 상단 배경 및 프로필 이미지
//             Container(
//               height: 150,
//               decoration: BoxDecoration(
//                 color: Colors.deepPurple,
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//               ),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 30),
//                   CircleAvatar(
//                     radius: 40,
//                     backgroundImage: NetworkImage(profile['image']!),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 10),
//             Text(profile['name']!,
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 5),
//             Text(profile['role']!,
//                 style: TextStyle(fontSize: 16, color: Colors.grey)),
//             const SizedBox(height: 20),

//             // 버튼 리스트
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _iconButton(Icons.phone, '전화'),
//                 _iconButton(Icons.message, '문자'),
//                 _iconButton(Icons.link, '링크드인'),
//                 _iconButton(Icons.qr_code, 'QR'),
//               ],
//             ),
//             const SizedBox(height: 20),

//             // 연락처 정보
//             _infoTile('휴대폰번호', profile['phone']!),
//             _infoTile('링크드인', profile['linkedin']!),
//             _infoTile('인스타그램', profile['instagram']!),
//             _infoTile('자기소개', profile['intro']!),

//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   // 아이콘 버튼 위젯
//   Widget _iconButton(IconData icon, String label) {
//     return Column(
//       children: [
//         Icon(icon, size: 30, color: Colors.deepPurple),
//         const SizedBox(height: 5),
//         Text(label,
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
//       ],
//     );
//   }

//   // 정보 표시 위젯
//   Widget _infoTile(String title, String subtitle) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: TextStyle(fontSize: 14, color: Colors.grey)),
//           const SizedBox(height: 5),
//           Text(subtitle,
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//           const Divider(),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[200],
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CarouselSlider.builder(
//             itemCount: profiles.length,
//             itemBuilder: (context, index, realIndex) {
//               return buildProfileCard(profiles[index]);
//             },
//             options: CarouselOptions(
//               height: 550,
//               enlargeCenterPage: true,
//               enableInfiniteScroll: true,
//               autoPlay: true,
//               autoPlayInterval: Duration(seconds: 5),
//               onPageChanged: (index, reason) {
//                 setState(() {
//                   activeIndex = index;
//                 });
//               },
//             ),
//           ),
//           const SizedBox(height: 20),
//           // 닷 인디케이터 추가
//           buildIndicator(),
//         ],
//       ),
//     );
//   }

//   // 닷 인디케이터
//   Widget buildIndicator() {
//     return AnimatedSmoothIndicator(
//       activeIndex: activeIndex,
//       count: profiles.length,
//       effect: ExpandingDotsEffect(
//         dotHeight: 10,
//         dotWidth: 10,
//         activeDotColor: Colors.deepPurple,
//         dotColor: Colors.grey.shade400,
//       ),
//     );
//   }
// }
