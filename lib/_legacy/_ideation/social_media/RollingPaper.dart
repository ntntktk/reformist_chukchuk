import 'package:flutter/material.dart';
import 'dart:math';

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:giphy_get/giphy_get.dart';

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:giphy_get/giphy_get.dart';

class RollingPaperScreen extends StatefulWidget {
  @override
  _RollingPaperScreenState createState() => _RollingPaperScreenState();
}

class _RollingPaperScreenState extends State<RollingPaperScreen> {
  final Random _random = Random();
  List<Map<String, dynamic>> stickers = [];

  // Giphy API Key (개인 API 키로 변경하세요)
  final String giphyApiKey = "h9T2I7a8Efu87sPxl5rK09OZS0XKGO3T";
  // "YOUR_GIPHY_API_KEY";

  // 메모지 내용 리스트
  final List<String> messages = [
    "생일 축하드립니다! 아프지 말고 힘들지 말고 오래오래 방송해주세요 👍",
    "항상 응원해요! 건강 잘 챙기세요.",
    "올해도 좋은 일만 가득하길 바랍니다!",
    "넘 근 오이 양파 백숙용 닭 2마리 시리얼 왕란",
    "무럭무럭 잘 자라기를!",
    "새로운 목표를 위해 최선을 다하세요!",
    "늘 건강하고 행복하세요!"
  ];

  // 메모지 랜덤 색상 리스트
  final List<Color> noteColors = [
    Colors.pink.shade100,
    Colors.yellow.shade100,
    Colors.green.shade100,
    Colors.orange.shade100,
    Colors.cyan.shade100,
    Colors.red.shade100,
    Colors.purple.shade100,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("To. 엎드려 롤링페이퍼 받기"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: Icon(Icons.emoji_emotions),
            onPressed: _addSticker,
          ),
        ],
      ),
      body: Stack(
        children: [
          _buildBackground(),
          _buildRollingPaperGrid(),
          _buildStickerCanvas(),
        ],
      ),
    );
  }

  // 배경 화면
  Widget _buildBackground() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black87, Colors.deepPurple.shade900],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }

  // 롤링페이퍼 그리드뷰
  Widget _buildRollingPaperGrid() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2열 그리드
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final angle = (_random.nextDouble() * 0.3) - 0.15; // 랜덤 기울기
          return Transform.rotate(
            angle: angle,
            child: _buildNoteItem(index),
          );
        },
      ),
    );
  }

  // 메모지 위젯
  Widget _buildNoteItem(int index) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: noteColors[index % noteColors.length],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Text(
        messages[index],
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  // 스티커를 추가하는 함수
  Future<void> _addSticker() async {
    final GiphyGif? gif = await GiphyGet.getGif(
      context: context,
      apiKey: giphyApiKey,
      lang: GiphyLanguage.english,
      showStickers: true,
    );
    if (gif != null) {
      setState(() {
        stickers.add({
          'url': gif.images?.original!.url,
          'dx': _random.nextDouble() * 300,
          'dy': _random.nextDouble() * 500,
        });
      });
    }
  }

  // 스티커 캔버스
  Widget _buildStickerCanvas() {
    return Stack(
      children: stickers.map((sticker) {
        return Positioned(
          left: sticker['dx'],
          top: sticker['dy'],
          child: Draggable<Map<String, dynamic>>(
            data: sticker,
            feedback: Image.network(
              sticker['url'],
              width: 100,
              fit: BoxFit.contain,
            ),
            childWhenDragging: Opacity(
              opacity: 0.5,
              child: _buildSticker(sticker),
            ),
            onDragEnd: (dragDetails) {
              setState(() {
                sticker['dx'] = dragDetails.offset.dx;
                sticker['dy'] = dragDetails.offset.dy;
              });
            },
            child: _buildSticker(sticker),
          ),
        );
      }).toList(),
    );
  }

  // 스티커 개별 위젯
  Widget _buildSticker(Map<String, dynamic> sticker) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black26,
        //     blurRadius: 8,
        //     spreadRadius: 2,
        //   ),
        // ],
      ),
      width: 100,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          sticker['url'],
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

// class RollingPaperScreen extends StatefulWidget {
//   const RollingPaperScreen({Key? key}) : super(key: key);

//   @override
//   _RollingPaperScreenState createState() => _RollingPaperScreenState();
// }

// class _RollingPaperScreenState extends State<RollingPaperScreen> {
//   final Random _random = Random();
//   List<Map<String, dynamic>> stickers = [];

//   // Giphy API Key (등록 후 자신의 키로 변경)
//   final String giphyApiKey = "h9T2I7a8Efu87sPxl5rK09OZS0XKGO3T";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("To. 엎드려 롤링페이퍼 받기"),
//         backgroundColor: Colors.deepPurple,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.emoji_emotions),
//             onPressed: () async {
//               final GiphyGif? gif = await GiphyGet.getGif(
//                 context: context,
//                 apiKey: giphyApiKey,
//                 lang: GiphyLanguage.korean,
//                 showEmojis: true,
//                 showStickers: true,
//               );
//               if (gif != null) {
//                 setState(() {
//                   stickers.add({
//                     'url': gif.images?.original!.url,
//                     'dx': _random.nextDouble() * 200,
//                     'dy': _random.nextDouble() * 400,
//                   });
//                 });
//               }
//             },
//           ),
//         ],
//       ),
//       body: Stack(
//         children: [
//           _buildBackground(),
//           _buildStickerCanvas(),
//         ],
//       ),
//     );
//   }

//   // 배경 화면
//   Widget _buildBackground() {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.black87, Colors.deepPurple.shade900],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//       ),
//     );
//   }

//   // 스티커를 배치하는 캔버스
//   Widget _buildStickerCanvas() {
//     return Stack(
//       children: stickers.map((sticker) {
//         return Positioned(
//           left: sticker['dx'],
//           top: sticker['dy'],
//           child: Draggable<Map<String, dynamic>>(
//             data: sticker,
//             feedback: Image.network(
//               sticker['url'],
//               width: 100,
//               fit: BoxFit.contain,
//             ),
//             childWhenDragging:
//                 Opacity(opacity: 0.5, child: _buildSticker(sticker)),
//             onDragEnd: (dragDetails) {
//               setState(() {
//                 sticker['dx'] = dragDetails.offset.dx;
//                 sticker['dy'] = dragDetails.offset.dy;
//               });
//             },
//             child: _buildSticker(sticker),
//           ),
//         );
//       }).toList(),
//     );
//   }

//   // 스티커 위젯
//   Widget _buildSticker(Map<String, dynamic> sticker) {
//     return Container(
//       width: 100,
//       child: Image.network(
//         sticker['url'],
//         fit: BoxFit.contain,
//       ),
//     );
//   }
// }

// class RollingPaperScreen extends StatefulWidget {
//   const RollingPaperScreen({Key? key}) : super(key: key);

//   @override
//   _RollingPaperScreenState createState() => _RollingPaperScreenState();
// }

// class _RollingPaperScreenState extends State<RollingPaperScreen>
//     with SingleTickerProviderStateMixin {
//   final Random _random = Random();

//   List<String> messages = [
//     "생일 축하드려요! 오래오래 건강하세요.",
//     "아프지 말고, 힘들지 말고 오래 함께해요!",
//     "멋진 방송 늘 응원해요!",
//     "당신 덕분에 항상 즐겁습니다!",
//     "하루하루 의미있게 보내세요!",
//     "행복 가득한 하루 되세요!",
//   ];

//   List<Color> cardColors = [
//     Colors.white,
//     Colors.pink.shade100,
//     Colors.black87,
//     Colors.redAccent,
//     Colors.blue.shade100,
//     Colors.green.shade100,
//   ];

//   late AnimationController _controller;
//   late List<Animation<double>> _animations;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: 1),
//     )..forward();

//     _animations = List.generate(messages.length, (index) {
//       return Tween<double>(begin: -1.0, end: 0.0).animate(
//         CurvedAnimation(
//           parent: _controller,
//           curve: Interval(
//             index * 0.1,
//             1.0,
//             curve: Curves.easeOut,
//           ),
//         ),
//       );
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: buildBody(),
//     );
//   }

//   Widget buildBody() {
//     return Stack(
//       children: [
//         _buildBackground(),
//         Column(
//           children: [
//             _buildHeader(),
//             Expanded(child: _buildAnimatedMessageGrid()),
//           ],
//         ),
//         _buildFloatingButtons(),
//       ],
//     );
//   }

//   Widget _buildAnimatedMessageGrid() {
//     return Padding(
//       padding: const EdgeInsets.all(12.0),
//       child: GridView.builder(
//         itemCount: messages.length,
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2, // 2개의 컬럼으로 배치
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//           childAspectRatio: 0.8, // 메모지 비율 조정
//         ),
//         itemBuilder: (context, index) {
//           double randomAngle =
//               _random.nextDouble() * 0.4 - 0.2; // -0.2 ~ 0.2 사이의 랜덤 값

//           return AnimatedBuilder(
//             animation: _animations[index],
//             builder: (context, child) {
//               return Transform.translate(
//                 offset: Offset(0.0, _animations[index].value * 100),
//                 child: Transform.rotate(
//                   angle: randomAngle, // 랜덤한 기울기 적용
//                   child: ClipPath(
//                     clipper: PaperClipper(),
//                     child: Container(
//                       padding: EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: cardColors[index % cardColors.length],
//                         boxShadow: [
//                           BoxShadow(
//                               color: Colors.black26,
//                               blurRadius: 8,
//                               spreadRadius: 2),
//                         ],
//                       ),
//                       child: Text(
//                         messages[index],
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w500,
//                           color: index % 2 == 0 ? Colors.black : Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildBackground() {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.black87, Colors.deepPurple.shade900],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 40.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Icon(Icons.share, color: Colors.white, size: 28),
//           Column(
//             children: [
//               Text(
//                 "To. 엎드려 롤링페이퍼 받기",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 decoration: BoxDecoration(
//                   color: Colors.redAccent,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   "${messages.length}개 작성",
//                   style: TextStyle(
//                       color: Colors.white, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ],
//           ),
//           Icon(Icons.menu, color: Colors.white, size: 28),
//         ],
//       ),
//     );
//   }

//   Widget _buildFloatingButtons() {
//     return Positioned(
//       bottom: 30,
//       right: 20,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           FloatingActionButton(
//             heroTag: "share",
//             onPressed: () {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text("롤링페이퍼가 공유되었습니다!")),
//               );
//             },
//             backgroundColor: Colors.white,
//             child: Icon(Icons.share, color: Colors.black),
//           ),
//           SizedBox(height: 15),
//           FloatingActionButton(
//             heroTag: "add",
//             onPressed: () {},
//             backgroundColor: Colors.redAccent,
//             child: Icon(Icons.add, color: Colors.white),
//           ),
//         ],
//       ),
//     );
//   }
// }

// 메모지 끝을 구부러진 효과를 주는 클리퍼
class PaperClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double curveHeight = 20;

    path.moveTo(0, 0);
    path.lineTo(size.width - curveHeight, 0);
    path.quadraticBezierTo(size.width, 0, size.width, curveHeight);
    path.lineTo(size.width, size.height - curveHeight);
    path.quadraticBezierTo(
        size.width, size.height, size.width - curveHeight, size.height);
    path.lineTo(curveHeight, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - curveHeight);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(PaperClipper oldClipper) => false;
}

// class RollingPaperScreen extends StatefulWidget {
//   @override
//   _RollingPaperScreenState createState() => _RollingPaperScreenState();
// }

// class _RollingPaperScreenState extends State<RollingPaperScreen>
//     with SingleTickerProviderStateMixin {
//   List<String> messages = [
//     "생일 축하드려요! 오래오래 건강하세요.",
//     "아프지 말고, 힘들지 말고 오래 함께해요!",
//     "멋진 방송 늘 응원해요!",
//     "당신 덕분에 항상 즐겁습니다!",
//     "하루하루 의미있게 보내세요!",
//     "행복 가득한 하루 되세요!",
//   ];

//   List<Color> cardColors = [
//     Colors.white,
//     Colors.pink.shade100,
//     Colors.black87,
//     Colors.redAccent,
//     Colors.blue.shade100,
//     Colors.green.shade100,
//   ];

//   late AnimationController _controller;
//   late List<Animation<double>> _animations;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: 1),
//     )..forward();

//     _animations = List.generate(messages.length, (index) {
//       return Tween<double>(begin: -1.0, end: 0.0).animate(
//         CurvedAnimation(
//           parent: _controller,
//           curve: Interval(
//             index * 0.1,
//             1.0,
//             curve: Curves.easeOut,
//           ),
//         ),
//       );
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _addNewMessage() {
//     TextEditingController _messageController = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text("새 메시지 작성"),
//         content: TextField(
//           controller: _messageController,
//           decoration: InputDecoration(hintText: "메시지를 입력하세요"),
//           maxLength: 100,
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text("취소"),
//           ),
//           TextButton(
//             onPressed: () {
//               if (_messageController.text.isNotEmpty) {
//                 setState(() {
//                   messages.add(_messageController.text);
//                   _animations.add(Tween<double>(begin: -1.0, end: 0.0).animate(
//                     CurvedAnimation(
//                       parent: _controller,
//                       curve: Interval(
//                         messages.length * 0.1,
//                         1.0,
//                         curve: Curves.easeOut,
//                       ),
//                     ),
//                   ));
//                 });
//               }
//               Navigator.pop(context);
//             },
//             child: Text("추가"),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: buildBody(),
//     );
//   }

//   Widget buildBody() {
//     return Stack(
//       children: [
//         _buildBackground(),
//         Column(
//           children: [
//             _buildHeader(),
//             Expanded(child: _buildAnimatedMessageGrid()),
//           ],
//         ),
//         _buildFloatingButtons(),
//       ],
//     );
//   }

//   Widget _buildBackground() {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.black87, Colors.deepPurple.shade900],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 40.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Icon(Icons.share, color: Colors.white, size: 28),
//           Column(
//             children: [
//               Text(
//                 "To. 엎드려 롤링페이퍼 받기",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 decoration: BoxDecoration(
//                   color: Colors.redAccent,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   "${messages.length}개 작성",
//                   style: TextStyle(
//                       color: Colors.white, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ],
//           ),
//           Icon(Icons.menu, color: Colors.white, size: 28),
//         ],
//       ),
//     );
//   }

//   Widget _buildAnimatedMessageGrid() {
//     return Padding(
//       padding: const EdgeInsets.all(12.0),
//       child: GridView.builder(
//         itemCount: messages.length,
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2, // 2개의 컬럼으로 배치
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//           childAspectRatio: 0.8, // 메모지 비율 조정
//         ),
//         itemBuilder: (context, index) {
//           return AnimatedBuilder(
//             animation: _animations[index],
//             builder: (context, child) {
//               return Transform.translate(
//                 offset: Offset(0.0, _animations[index].value * 100),
//                 child: Transform.rotate(
//                   angle: (index % 2 == 0 ? 0.1 : -0.1), // 기울기 효과 적용
//                   child: ClipPath(
//                     clipper: PaperClipper(),
//                     child: Container(
//                       padding: EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: cardColors[index % cardColors.length],
//                         boxShadow: [
//                           BoxShadow(
//                               color: Colors.black26,
//                               blurRadius: 8,
//                               spreadRadius: 2),
//                         ],
//                       ),
//                       child: Text(
//                         messages[index],
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w500,
//                           color: index % 2 == 0 ? Colors.black : Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildFloatingButtons() {
//     return Positioned(
//       bottom: 30,
//       right: 20,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           FloatingActionButton(
//             heroTag: "share",
//             onPressed: () {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text("롤링페이퍼가 공유되었습니다!")),
//               );
//             },
//             backgroundColor: Colors.white,
//             child: Icon(Icons.share, color: Colors.black),
//           ),
//           SizedBox(height: 15),
//           FloatingActionButton(
//             heroTag: "add",
//             onPressed: _addNewMessage,
//             backgroundColor: Colors.redAccent,
//             child: Icon(Icons.add, color: Colors.white),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // 메모지 끝을 구부러진 효과를 주는 클리퍼
// class PaperClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     double curveHeight = 20;

//     path.moveTo(0, 0);
//     path.lineTo(size.width - curveHeight, 0);
//     path.quadraticBezierTo(size.width, 0, size.width, curveHeight);
//     path.lineTo(size.width, size.height - curveHeight);
//     path.quadraticBezierTo(
//         size.width, size.height, size.width - curveHeight, size.height);
//     path.lineTo(curveHeight, size.height);
//     path.quadraticBezierTo(0, size.height, 0, size.height - curveHeight);
//     path.close();

//     return path;
//   }

//   @override
//   bool shouldReclip(PaperClipper oldClipper) => false;
// }

// class RollingPaperScreen extends StatefulWidget {
//   const RollingPaperScreen({super.key});

//   @override
//   _RollingPaperScreenState createState() => _RollingPaperScreenState();
// }

// class _RollingPaperScreenState extends State<RollingPaperScreen>
//     with SingleTickerProviderStateMixin {
//   List<String> messages = [
//     "생일 축하드려요! 오래오래 건강하세요.",
//     "아프지 말고, 힘들지 말고 오래 함께해요!",
//     "멋진 방송 늘 응원해요!",
//     "당신 덕분에 항상 즐겁습니다!",
//     "하루하루 의미있게 보내세요!",
//     "행복 가득한 하루 되세요!",
//   ];

//   List<Color> cardColors = [
//     Colors.white,
//     Colors.pink.shade100,
//     Colors.black87,
//     Colors.redAccent
//   ];

//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: 1),
//     )..forward();
//     _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _addNewMessage() {
//     TextEditingController _messageController = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text("새 메시지 작성"),
//         content: TextField(
//           controller: _messageController,
//           decoration: InputDecoration(hintText: "메시지를 입력하세요"),
//           maxLength: 100,
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text("취소"),
//           ),
//           TextButton(
//             onPressed: () {
//               if (_messageController.text.isNotEmpty) {
//                 setState(() {
//                   messages.add(_messageController.text);
//                 });
//               }
//               Navigator.pop(context);
//             },
//             child: Text("추가"),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: buildBody(),
//     );
//   }

//   Widget buildBody() {
//     return Stack(
//       children: [
//         _buildBackground(),
//         Column(
//           children: [
//             _buildHeader(),
//             Expanded(child: _buildMessageList()),
//           ],
//         ),
//         _buildFloatingButtons(),
//       ],
//     );
//   }

//   Widget _buildBackground() {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.black87, Colors.deepPurple.shade900],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 40.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Icon(Icons.share, color: Colors.white, size: 28),
//           Column(
//             children: [
//               Text(
//                 "To. 엎드려 롤링페이퍼 받기",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 decoration: BoxDecoration(
//                   color: Colors.redAccent,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   "${messages.length}개 작성",
//                   style: TextStyle(
//                       color: Colors.white, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ],
//           ),
//           Icon(Icons.menu, color: Colors.white, size: 28),
//         ],
//       ),
//     );
//   }

//   Widget _buildMessageList() {
//     return FadeTransition(
//       opacity: _fadeAnimation,
//       child: GridView.builder(
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: 10,
//           mainAxisSpacing: 10,
//         ),
//         // ListView.builder(
//         itemCount: messages.length,
//         padding: EdgeInsets.symmetric(horizontal: 16.0),
//         itemBuilder: (context, index) {
//           return Transform.rotate(
//             angle: (index % 2 == 0 ? 0.05 : -0.05),
//             child: Card(
//               color: cardColors[index % cardColors.length],
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(15)),
//               margin: EdgeInsets.symmetric(vertical: 10),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Text(
//                   messages[index],
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                     color: index % 2 == 0 ? Colors.black : Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildFloatingButtons() {
//     return Positioned(
//       bottom: 30,
//       right: 20,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           FloatingActionButton(
//             heroTag: "share",
//             onPressed: () {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text("롤링페이퍼가 공유되었습니다!")),
//               );
//             },
//             backgroundColor: Colors.white,
//             child: Icon(Icons.share, color: Colors.black),
//           ),
//           SizedBox(height: 15),
//           FloatingActionButton(
//             heroTag: "add",
//             onPressed: _addNewMessage,
//             backgroundColor: Colors.redAccent,
//             child: Icon(Icons.add, color: Colors.white),
//           ),
//         ],
//       ),
//     );
//   }
// }
