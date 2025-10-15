// import 'package:flutter/material.dart';
// import 'package:lms_app/_ui/_review/screen/login/Login.dart';
// import 'package:lms_app/utils/next_screen.dart';

// void main() {
//   runApp(const ThriveApp());
// }

// class ThriveApp extends StatelessWidget {
//   const ThriveApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: InterestSelectionScreen(),
//     );
//   }
// }

// class InterestSelectionScreen extends StatefulWidget {
//   @override
//   _InterestSelectionScreenState createState() =>
//       _InterestSelectionScreenState();
// }

// class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
//   final Map<String, String> interests = {
//     "Entrepreneurship": "🚀", // 창업
//     "Tech Innovation": "💡", // 기술 혁신
//     "Finance & Investment": "💰", // 금융 & 투자
//     "Leadership": "👑", // 리더십
//     "Marketing Strategy": "📈", // 마케팅 전략
//     "Networking": "🤝", // 네트워킹
//     "Personal Branding": "🌟", // 개인 브랜딩
//     "Product Management": "🛠️", // 제품 관리
//     "Public Speaking": "🎤", // 발표 & 스피킹
//     // "TV": "📺",
//     // "Cooking": "🍳",
//     // "Soccer": "⚽",
//     // "Movies": "🎬",
//     // "Reading": "📚",
//     // "Yoga": "🧘",
//     // "Shopping": "🛍️",
//     // "Theater": "🎭",
//     // "Golf": "⛳"
//   };

//   final List<Color> neonColors = [
//     Colors.blueAccent,
//     Colors.purpleAccent,
//     Colors.cyanAccent,
//     Colors.greenAccent,
//     Colors.orangeAccent,
//     Colors.pinkAccent,
//   ];

//   Set<String> selectedInterests = {};
//   final int maxSelection = 3;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: _buildBackgroundGradient(),
//         child: Column(
//           children: [
//             const SizedBox(height: 50),
//             _buildAppBar(),
//             const SizedBox(height: 10),
//             _buildSelectedTags(),
//             Expanded(child: _buildBubbleSelection()),
//             _buildNextButton(),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ 배경에 약한 그라데이션 적용
//   BoxDecoration _buildBackgroundGradient() {
//     return const BoxDecoration(
//       gradient: LinearGradient(
//         colors: [Color(0xFF1A1E2A), Color(0xFF252A40)],
//         begin: Alignment.topLeft,
//         end: Alignment.bottomRight,
//       ),
//     );
//   }

//   /// ✅ 상단 앱 바
//   Widget _buildAppBar() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {},
//         ),
//         const Text(
//           "Please, select your favorite activities",
//           style: TextStyle(fontSize: 16, color: Colors.white70),
//         ),
//         TextButton(
//           onPressed: () {},
//           child: const Text("Skip", style: TextStyle(color: Colors.white)),
//         ),
//       ],
//     );
//   }

//   /// ✅ 선택된 관심사 태그 리스트
//   Widget _buildSelectedTags() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Wrap(
//         spacing: 8,
//         runSpacing: 8,
//         children: selectedInterests.map((interest) {
//           return Chip(
//             label: Text("${interests[interest]} $interest",
//                 style: const TextStyle(color: Colors.white)),
//             backgroundColor: Colors.blueAccent,
//             deleteIcon: const Icon(Icons.close, color: Colors.white),
//             onDeleted: () {
//               setState(() {
//                 selectedInterests.remove(interest);
//               });
//             },
//           );
//         }).toList(),
//       ),
//     );
//   }

//   /// ✅ 버블 선택 UI (정확한 포지션 + 네온 효과 적용)
//   Widget _buildBubbleSelection() {
//     return Stack(
//       children: [
//         _positionBubble("Entrepreneurship", 80 - 25, 50, 140, 0),
//         _positionBubble("Tech Innovation", 240 - 25, 50, 160, 1),
//         _positionBubble("Finance & Investment", 130 - 25, 150, 200, 2),
//         _positionBubble("Leadership", 40 - 25, 220, 150, 3),
//         _positionBubble("Marketing Strategy", 230 - 25, 230, 180, 4),
//         _positionBubble("Networking", 110 - 25, 300, 120, 5),
//         _positionBubble("Personal Branding", 170 - 25, 370, 170, 0),
//         _positionBubble("Product Management", 50 - 25, 400, 140, 1),
//         _positionBubble("Public Speaking", 260 - 25, 400, 160, 2),

//         // _positionBubble("Entrepreneurship", 60, 40, 140, 0),
//         // _positionBubble("Tech Innovation", 220, 50, 160, 1),
//         // _positionBubble("Finance & Investment", 130, 160, 200, 2),
//         // _positionBubble("Leadership", 20, 200, 150, 3),
//         // _positionBubble("Marketing Strategy", 210, 220, 180, 4),
//         // _positionBubble("Networking", 100, 300, 120, 5),
//         // _positionBubble("Personal Branding", 140, 390, 170, 0),
//         // _positionBubble("Product Management", 20, 410, 140, 1),
//         // _positionBubble("Public Speaking", 250, 380, 160, 2),
//         // _positionBubble("TV", 60, 40, 140, 0),
//         // _positionBubble("Cooking", 220, 50, 160, 1),
//         // _positionBubble("Soccer", 130, 160, 200, 2),
//         // _positionBubble("Movies", 20, 200, 150, 3),
//         // _positionBubble("Reading", 210, 220, 180, 4),
//         // _positionBubble("Yoga", 100, 300, 120, 5),
//         // _positionBubble("Shopping", 140, 390, 170, 0),
//         // _positionBubble("Theater", 20, 410, 140, 1),
//         // _positionBubble("Golf", 250, 380, 160, 2),
//       ],
//     );
//   }

//   /// ✅ 개별 버블 배치 함수 (선택 시 색상 변경 및 네온 효과)
//   Widget _positionBubble(
//       String interest, double left, double top, double size, int colorIndex) {
//     bool isSelected = selectedInterests.contains(interest);
//     Color bubbleColor = isSelected
//         ? neonColors[colorIndex % neonColors.length]
//         : Colors.white38;

//     return Positioned(
//       left: left,
//       top: top,
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             if (isSelected) {
//               selectedInterests.remove(interest);
//             } else {
//               if (selectedInterests.length >= maxSelection) {
//                 _showMaxSelectionWarning();
//                 return;
//               }
//               selectedInterests.add(interest);
//             }
//           });
//         },
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           width: size,
//           height: size,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             gradient: RadialGradient(
//               colors: isSelected
//                   ? [bubbleColor.withOpacity(0.6), bubbleColor.withOpacity(0.2)]
//                   : [Colors.white30, Colors.transparent],
//               center: Alignment.center,
//               radius: 1.0,
//             ),
//             boxShadow: isSelected
//                 ? [
//                     BoxShadow(
//                       color: bubbleColor.withOpacity(0.6),
//                       blurRadius: 10,
//                       spreadRadius: 3,
//                     )
//                   ]
//                 : [],
//           ),
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               ConstrainedBox(
//                 constraints: BoxConstraints(
//                   maxWidth: size,
//                   maxHeight: size,
//                 ),
//                 child: Text(
//                   "${interests[interest]}\n$interest",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: size * 0.11,
//                     // 0.18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               if (isSelected)
//                 Positioned(
//                   right: 10,
//                   top: 10,
//                   child:
//                       Icon(Icons.check_circle, color: Colors.white, size: 32),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// ✅ NEXT 버튼
//   Widget _buildNextButton() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
//       child: ElevatedButton(
//         onPressed: selectedInterests.isNotEmpty
//             ? () {
//                 NextScreen.iOS(context, LoginScreen());
//               }
//             : null,
//         style: ElevatedButton.styleFrom(
//           backgroundColor:
//               selectedInterests.isNotEmpty ? Colors.blueAccent : Colors.grey,
//           foregroundColor: Colors.white,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(30),
//           ),
//           minimumSize: const Size(double.infinity, 50),
//         ),
//         child: const Text("NEXT", style: TextStyle(fontSize: 16)),
//       ),
//     );
//   }

//   /// ✅ 최대 선택 경고 메시지 표시
//   void _showMaxSelectionWarning() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text("You can select up to 3 activities."),
//         backgroundColor: Colors.redAccent,
//         duration: Duration(seconds: 2),
//       ),
//     );
//   }
// }

// // class ThriveApp extends StatelessWidget {
// //   const ThriveApp({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: InterestSelectionScreen(),
// //     );
// //   }
// // }

// // class InterestSelectionScreen extends StatefulWidget {
// //   @override
// //   _InterestSelectionScreenState createState() =>
// //       _InterestSelectionScreenState();
// // }

// // class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
// //   final Map<String, String> interests = {
// //     "TV": "📺",
// //     "Cooking": "🍳",
// //     "Soccer": "⚽",
// //     "Movies": "🎬",
// //     "Reading": "📚",
// //     "Yoga": "🧘",
// //     "Shopping": "🛍️",
// //     "Theater": "🎭",
// //     "Golf": "⛳"
// //   };

// //   Set<String> selectedInterests = {};
// //   final int maxSelection = 3;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF1A1E2A), // 다크 배경 적용
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back, color: Colors.white),
// //           onPressed: () {},
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {},
// //             child: const Text("Skip", style: TextStyle(color: Colors.white)),
// //           )
// //         ],
// //       ),
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 20),
// //           const Text(
// //             "Please, select your favorite activities",
// //             style: TextStyle(fontSize: 16, color: Colors.white70),
// //           ),
// //           const SizedBox(height: 10),
// //           _buildSelectedTags(), // 선택된 관심사 태그 리스트
// //           Expanded(
// //             child: _buildBubbleSelection(), // 버블 선택 UI
// //           ),
// //           _buildNextButton(), // NEXT 버튼
// //         ],
// //       ),
// //     );
// //   }

// //   /// ✅ 선택된 관심사 태그 리스트
// //   Widget _buildSelectedTags() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 20),
// //       child: Wrap(
// //         spacing: 8,
// //         runSpacing: 8,
// //         children: selectedInterests.map((interest) {
// //           return Chip(
// //             label: Text(
// //               "${interests[interest]} $interest",
// //               style: const TextStyle(color: Colors.white),
// //             ),
// //             backgroundColor: Colors.blueAccent,
// //             deleteIcon: const Icon(Icons.close, color: Colors.white),
// //             onDeleted: () {
// //               setState(() {
// //                 selectedInterests.remove(interest);
// //               });
// //             },
// //           );
// //         }).toList(),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 형태 관심사 선택 UI (정확한 포지션 적용)
// //   Widget _buildBubbleSelection() {
// //     return Stack(
// //       children: [
// //         _positionBubble("TV", 50, 40, 140),
// //         _positionBubble("Cooking", 220, 50, 160),
// //         _positionBubble("Soccer", 130, 160, 170),
// //         _positionBubble("Movies", 30, 200, 150),
// //         _positionBubble("Reading", 210, 220, 160),
// //         _positionBubble("Yoga", 100, 300, 100),
// //         _positionBubble("Shopping", 140, 380, 170),
// //         _positionBubble("Theater", 40, 350, 120),
// //         _positionBubble("Golf", 250, 360, 140),
// //       ],
// //     );
// //   }

// //   /// ✅ 개별 버블 배치 함수
// //   Widget _positionBubble(
// //       String interest, double left, double top, double size) {
// //     bool isSelected = selectedInterests.contains(interest);
// //     return Positioned(
// //       left: left,
// //       top: top,
// //       child: GestureDetector(
// //         onTap: () {
// //           setState(() {
// //             if (isSelected) {
// //               selectedInterests.remove(interest);
// //             } else {
// //               if (selectedInterests.length >= maxSelection) {
// //                 _showMaxSelectionWarning();
// //                 return;
// //               }
// //               selectedInterests.add(interest);
// //             }
// //           });
// //         },
// //         child: AnimatedContainer(
// //           duration: const Duration(milliseconds: 300),
// //           width: size,
// //           height: size,
// //           decoration: BoxDecoration(
// //             color: isSelected ? Colors.blueAccent : Colors.white24,
// //             shape: BoxShape.circle,
// //           ),
// //           child: Stack(
// //             alignment: Alignment.center,
// //             children: [
// //               Text(
// //                 "${interests[interest]}\n$interest",
// //                 textAlign: TextAlign.center,
// //                 style: TextStyle(
// //                   color: Colors.white,
// //                   fontSize: size * 0.18,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //               ),
// //               if (isSelected)
// //                 Positioned(
// //                   right: 8,
// //                   top: 8,
// //                   child:
// //                       Icon(Icons.check_circle, color: Colors.white, size: 24),
// //                 ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ NEXT 버튼
// //   Widget _buildNextButton() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
// //       child: ElevatedButton(
// //         onPressed: selectedInterests.isNotEmpty ? () {} : null,
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor:
// //               selectedInterests.isNotEmpty ? Colors.blueAccent : Colors.grey,
// //           foregroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(30),
// //           ),
// //           minimumSize: const Size(double.infinity, 50),
// //         ),
// //         child: const Text("NEXT", style: TextStyle(fontSize: 16)),
// //       ),
// //     );
// //   }

// //   /// ✅ 최대 선택 경고 메시지 표시
// //   void _showMaxSelectionWarning() {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       const SnackBar(
// //         content: Text("You can select up to 3 activities."),
// //         backgroundColor: Colors.redAccent,
// //         duration: Duration(seconds: 2),
// //       ),
// //     );
// //   }
// // }

// // void main() {
// //   runApp(const ThriveApp());
// // }

// // class ThriveApp extends StatelessWidget {
// //   const ThriveApp({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: InterestSelectionScreen(),
// //     );
// //   }
// // }

// // class InterestSelectionScreen extends StatefulWidget {
// //   @override
// //   _InterestSelectionScreenState createState() =>
// //       _InterestSelectionScreenState();
// // }

// // class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
// //   final Map<String, String> interests = {
// //     "Football": "⚽",
// //     "Dance": "💃",
// //     "Climbing": "🧗",
// //     "Poker": "🃏",
// //     "Fashion": "👗",
// //     "Athletics": "🏃",
// //     "Art": "🎨",
// //     "Sushi": "🍣",
// //     "Picnic": "🧺",
// //     "Motorcycle": "🏍️",
// //     "Swimming": "🏊",
// //     "Automobile": "🚗",
// //     "Parties": "🎉",
// //     "Baseball": "⚾",
// //     "Marvel": "🦸",
// //     "Choir": "🎶",
// //     "Tarot": "🔮",
// //     "Photography": "📷",
// //     "Netflix": "📺",
// //   };

// //   Set<String> selectedInterests = {};
// //   Map<String, bool> animateMap = {};
// //   final int maxSelection = 3;
// //   final Random random = Random();

// //   @override
// //   void initState() {
// //     super.initState();
// //     for (var interest in interests.keys) {
// //       animateMap[interest] = false;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF1A1E2A),
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: Icon(Icons.arrow_back, color: Colors.white),
// //           onPressed: () {},
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {},
// //             child: Text("Skip", style: TextStyle(color: Colors.white)),
// //           )
// //         ],
// //       ),
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 20),
// //           const Text(
// //             "Please, select up to 3 activities",
// //             style: TextStyle(fontSize: 16, color: Colors.white70),
// //           ),
// //           const SizedBox(height: 10),
// //           _buildSelectedTags(),
// //           Expanded(child: _buildBubbleSelection()),
// //           _buildNextButton(),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildSelectedTags() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 20),
// //       child: Wrap(
// //         spacing: 8,
// //         runSpacing: 8,
// //         children: selectedInterests.map((interest) {
// //           return Chip(
// //             label: Text("${interests[interest]} $interest",
// //                 style: TextStyle(color: Colors.white)),
// //             backgroundColor: Colors.blueAccent,
// //             deleteIcon: Icon(Icons.close, color: Colors.white),
// //             onDeleted: () {
// //               setState(() {
// //                 selectedInterests.remove(interest);
// //               });
// //             },
// //           );
// //         }).toList(),
// //       ),
// //     );
// //   }

// //   Widget _buildBubbleSelection() {
// //     return LayoutBuilder(
// //       builder: (context, constraints) {
// //         double screenWidth = constraints.maxWidth;
// //         double screenHeight = constraints.maxHeight;
// //         double padding = 15; // 화면 경계 최소화

// //         return Center(
// //           child: Stack(
// //             children: List.generate(interests.length, (index) {
// //               final position =
// //                   _getBubblePosition(index, screenWidth, screenHeight, padding);
// //               final size = _getBubbleSize(index);
// //               String interest = interests.keys.elementAt(index);
// //               return Positioned(
// //                 left: position.dx,
// //                 top: position.dy,
// //                 child: _buildBubble(interest, size),
// //               );
// //             }),
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   Offset _getBubblePosition(
// //       int index, double screenWidth, double screenHeight, double padding) {
// //     double col = index % 4;
// //     double row = (index ~/ 4).toDouble();
// //     double spacingX = (screenWidth - 2 * padding) / 4;
// //     double spacingY = screenHeight / (interests.length ~/ 4 + 1);

// //     return Offset(
// //       padding + col * spacingX + (row % 2 == 0 ? spacingX / 2 : 0),
// //       padding + row * spacingY,
// //     );
// //   }

// //   double _getBubbleSize(int index) {
// //     return [80, 100, 120][index % 3].toDouble();
// //   }

// //   Widget _buildBubble(String interest, double size) {
// //     bool isSelected = selectedInterests.contains(interest);
// //     return GestureDetector(
// //       onTap: () {
// //         setState(() {
// //           if (isSelected) {
// //             selectedInterests.remove(interest);
// //           } else {
// //             if (selectedInterests.length >= maxSelection) {
// //               _showMaxSelectionWarning();
// //               return;
// //             }
// //             selectedInterests.add(interest);
// //             _triggerAnimation(interest);
// //           }
// //         });
// //       },
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 300),
// //         width: size,
// //         height: size,
// //         curve: Curves.easeInOut,
// //         decoration: BoxDecoration(
// //           color: isSelected ? Colors.blueAccent : Colors.white24,
// //           shape: BoxShape.circle,
// //         ),
// //         child: Stack(
// //           alignment: Alignment.center,
// //           children: [
// //             Text(
// //               "${interests[interest]} $interest",
// //               textAlign: TextAlign.center,
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: size * 0.2,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             if (isSelected)
// //               Positioned(
// //                 right: 6,
// //                 top: 6,
// //                 child: AnimatedOpacity(
// //                   duration: Duration(milliseconds: 500),
// //                   opacity: animateMap[interest]! ? 1 : 0,
// //                   child:
// //                       Icon(Icons.check_circle, color: Colors.white, size: 20),
// //                 ),
// //               ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildNextButton() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
// //       child: ElevatedButton(
// //         onPressed: selectedInterests.isNotEmpty ? () {} : null,
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor:
// //               selectedInterests.isNotEmpty ? Colors.blueAccent : Colors.grey,
// //           foregroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(30),
// //           ),
// //           minimumSize: const Size(double.infinity, 50),
// //         ),
// //         child: const Text("NEXT", style: TextStyle(fontSize: 16)),
// //       ),
// //     );
// //   }

// //   void _triggerAnimation(String interest) {
// //     Future.delayed(Duration(milliseconds: 200), () {
// //       setState(() {
// //         animateMap[interest] = true;
// //       });
// //     });
// //   }

// //   void _showMaxSelectionWarning() {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text("You can select up to 3 activities."),
// //         backgroundColor: Colors.redAccent,
// //         duration: Duration(seconds: 2),
// //       ),
// //     );
// //   }
// // }

// // void main() {
// //   runApp(const ThriveApp());
// // }

// // class ThriveApp extends StatelessWidget {
// //   const ThriveApp({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: InterestSelectionScreen(),
// //     );
// //   }
// // }

// // /// 관심사 선택 화면
// // class InterestSelectionScreen extends StatefulWidget {
// //   @override
// //   _InterestSelectionScreenState createState() =>
// //       _InterestSelectionScreenState();
// // }

// // class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
// //   final Map<String, String> interests = {
// //     "Football": "⚽",
// //     "Dance": "💃",
// //     "Climbing": "🧗",
// //     "Poker": "🃏",
// //     "Fashion": "👗",
// //     "Athletics": "🏃",
// //     "Art": "🎨",
// //     "Sushi": "🍣",
// //     "Picnic": "🧺",
// //     "Motorcycle": "🏍️",
// //     "Swimming": "🏊",
// //     "Automobile": "🚗",
// //     "Parties": "🎉",
// //     "Baseball": "⚾",
// //     "Marvel": "🦸",
// //     "Choir": "🎶",
// //     "Tarot": "🔮",
// //     "Photography": "📷",
// //     "Netflix": "📺",
// //   };

// //   Set<String> selectedInterests = {};
// //   Map<String, bool> animateMap = {}; // 애니메이션을 제어하는 맵
// //   final int maxSelection = 3; // 최대 선택 가능 개수
// //   final Random random = Random();

// //   @override
// //   void initState() {
// //     super.initState();
// //     for (var interest in interests.keys) {
// //       animateMap[interest] = false;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF1A1E2A), // 다크 테마 적용
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: Icon(Icons.arrow_back, color: Colors.white),
// //           onPressed: () {},
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {},
// //             child: Text("Skip", style: TextStyle(color: Colors.white)),
// //           )
// //         ],
// //       ),
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 20),
// //           const Text(
// //             "Please, select up to 3 activities",
// //             style: TextStyle(fontSize: 16, color: Colors.white70),
// //           ),
// //           const SizedBox(height: 10),
// //           _buildSelectedTags(), // 선택된 관심사 태그 리스트
// //           Expanded(
// //             child: _buildBubbleSelection(), // 버블 선택 UI
// //           ),
// //           _buildNextButton() // NEXT 버튼
// //         ],
// //       ),
// //     );
// //   }

// //   /// ✅ 선택된 관심사 태그 리스트
// //   Widget _buildSelectedTags() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 20),
// //       child: Wrap(
// //         spacing: 8,
// //         runSpacing: 8,
// //         children: selectedInterests.map((interest) {
// //           return Chip(
// //             label: Text(
// //               "${interests[interest]} $interest",
// //               style: TextStyle(color: Colors.white),
// //             ),
// //             backgroundColor: Colors.blueAccent,
// //             deleteIcon: Icon(Icons.close, color: Colors.white),
// //             onDeleted: () {
// //               setState(() {
// //                 selectedInterests.remove(interest);
// //               });
// //             },
// //           );
// //         }).toList(),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 선택 UI (화면 밖으로 넘치지 않도록 정렬)
// //   Widget _buildBubbleSelection() {
// //     return LayoutBuilder(
// //       builder: (context, constraints) {
// //         double screenWidth = constraints.maxWidth;
// //         double screenHeight = constraints.maxHeight;
// //         double padding = 20; // 화면 경계 여유

// //         return Center(
// //           child: Stack(
// //             children: List.generate(interests.length, (index) {
// //               final position =
// //                   _getBubblePosition(index, screenWidth, screenHeight, padding);
// //               final size = _getBubbleSize(index);
// //               String interest = interests.keys.elementAt(index);
// //               return Positioned(
// //                 left: position.dx,
// //                 top: position.dy,
// //                 child: _buildBubble(interest, size),
// //               );
// //             }),
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   /// ✅ 버블 개별 위젯
// //   Widget _buildBubble(String interest, double size) {
// //     bool isSelected = selectedInterests.contains(interest);
// //     return GestureDetector(
// //       onTap: () {
// //         setState(() {
// //           if (isSelected) {
// //             selectedInterests.remove(interest);
// //           } else {
// //             if (selectedInterests.length >= maxSelection) {
// //               _showMaxSelectionWarning();
// //               return;
// //             }
// //             selectedInterests.add(interest);
// //             _triggerAnimation(interest);
// //           }
// //         });
// //       },
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 300),
// //         width: size,
// //         height: size,
// //         curve: Curves.easeInOut,
// //         decoration: BoxDecoration(
// //           color: isSelected ? Colors.blueAccent : Colors.white24,
// //           shape: BoxShape.circle,
// //         ),
// //         child: Stack(
// //           alignment: Alignment.center,
// //           children: [
// //             Text(
// //               "${interests[interest]} $interest",
// //               textAlign: TextAlign.center,
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: size * 0.2,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             if (isSelected)
// //               Positioned(
// //                 right: 8,
// //                 top: 8,
// //                 child: AnimatedOpacity(
// //                   duration: Duration(milliseconds: 500),
// //                   opacity: animateMap[interest]! ? 1 : 0,
// //                   child:
// //                       Icon(Icons.check_circle, color: Colors.white, size: 24),
// //                 ),
// //               ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ NEXT 버튼
// //   Widget _buildNextButton() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
// //       child: ElevatedButton(
// //         onPressed: selectedInterests.isNotEmpty ? () {} : null,
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor:
// //               selectedInterests.isNotEmpty ? Colors.blueAccent : Colors.grey,
// //           foregroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(30),
// //           ),
// //           minimumSize: const Size(double.infinity, 50),
// //         ),
// //         child: const Text("NEXT", style: TextStyle(fontSize: 16)),
// //       ),
// //     );
// //   }

// //   /// ✅ 선택된 아이템에 딜레이 애니메이션 적용
// //   void _triggerAnimation(String interest) {
// //     Future.delayed(Duration(milliseconds: 200), () {
// //       setState(() {
// //         animateMap[interest] = true;
// //       });
// //     });
// //   }

// //   /// ✅ 최대 선택 경고 메시지 표시
// //   void _showMaxSelectionWarning() {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text("You can select up to 3 activities."),
// //         backgroundColor: Colors.redAccent,
// //         duration: Duration(seconds: 2),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 위치 계산 (화면 안에 배치)
// //   Offset _getBubblePosition(
// //       int index, double screenWidth, double screenHeight, double padding) {
// //     double col = index % 4;
// //     double row = (index ~/ 4).toDouble();
// //     double spacingX = (screenWidth - 2 * padding) / 4;
// //     double spacingY = screenHeight / (interests.length ~/ 4 + 1);

// //     return Offset(
// //       padding + col * spacingX + (row % 2 == 0 ? spacingX / 2 : 0),
// //       padding + row * spacingY,
// //     );
// //   }

// //   /// ✅ 버블 크기 조정 (다양한 크기로 설정)
// //   double _getBubbleSize(int index) {
// //     return [80, 100, 120][index % 3].toDouble();
// //   }
// // }

// // void main() {
// //   runApp(const ThriveApp());
// // }

// // class ThriveApp extends StatelessWidget {
// //   const ThriveApp({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: InterestSelectionScreen(),
// //     );
// //   }
// // }

// // /// 관심사 선택 화면
// // class InterestSelectionScreen extends StatefulWidget {
// //   @override
// //   _InterestSelectionScreenState createState() =>
// //       _InterestSelectionScreenState();
// // }

// // class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
// //   final Map<String, String> interests = {
// //     "TV": "📺",
// //     "Cooking": "🍳",
// //     "Soccer": "⚽",
// //     "Movies": "🎬",
// //     "Reading": "📚",
// //     "Yoga": "🧘",
// //     "Shopping": "🛍️",
// //     "Theater": "🎭",
// //     "Golf": "⛳"
// //   };

// //   Set<String> selectedInterests = {};
// //   Map<String, bool> animateMap = {}; // 애니메이션을 제어하는 맵
// //   final int maxSelection = 3; // 최대 선택 가능 개수

// //   @override
// //   void initState() {
// //     super.initState();
// //     for (var interest in interests.keys) {
// //       animateMap[interest] = false;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF1A1E2A), // 다크 배경 적용
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: Icon(Icons.arrow_back, color: Colors.white),
// //           onPressed: () {},
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {},
// //             child: Text("Skip", style: TextStyle(color: Colors.white)),
// //           )
// //         ],
// //       ),
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 20),
// //           const Text(
// //             "Please, select up to 3 activities",
// //             style: TextStyle(fontSize: 16, color: Colors.white70),
// //           ),
// //           const SizedBox(height: 10),
// //           _buildSelectedTags(), // 선택된 관심사 태그 리스트
// //           Expanded(
// //             child: _buildBubbleSelection(), // 버블 선택 UI
// //           ),
// //           _buildNextButton() // NEXT 버튼
// //         ],
// //       ),
// //     );
// //   }

// //   /// ✅ 선택된 관심사 태그 리스트
// //   Widget _buildSelectedTags() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 20),
// //       child: Wrap(
// //         spacing: 8,
// //         runSpacing: 8,
// //         children: selectedInterests.map((interest) {
// //           return Chip(
// //             label: Text(
// //               "${interests[interest]} $interest",
// //               style: TextStyle(color: Colors.white),
// //             ),
// //             backgroundColor: Colors.blueAccent,
// //             deleteIcon: Icon(Icons.close, color: Colors.white),
// //             onDeleted: () {
// //               setState(() {
// //                 selectedInterests.remove(interest);
// //               });
// //             },
// //           );
// //         }).toList(),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 형태 관심사 선택 UI
// //   Widget _buildBubbleSelection() {
// //     return Center(
// //       child: Stack(
// //         children: List.generate(interests.length, (index) {
// //           final position = _getBubblePosition(index, interests.length);
// //           final size = _getBubbleSize(index);
// //           String interest = interests.keys.elementAt(index);
// //           return Positioned(
// //             left: position.dx,
// //             top: position.dy,
// //             child: _buildBubble(interest, size, index),
// //           );
// //         }),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 개별 위젯 (체크 아이콘을 원래대로 우상단에 배치)
// //   Widget _buildBubble(String interest, double size, int index) {
// //     bool isSelected = selectedInterests.contains(interest);
// //     return GestureDetector(
// //       onTap: () {
// //         setState(() {
// //           if (isSelected) {
// //             selectedInterests.remove(interest);
// //           } else {
// //             if (selectedInterests.length >= maxSelection) {
// //               _showMaxSelectionWarning();
// //               return;
// //             }
// //             selectedInterests.add(interest);
// //             _triggerAnimation(interest);
// //           }
// //         });
// //       },
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 300),
// //         width: size,
// //         height: size,
// //         curve: Curves.easeInOut,
// //         decoration: BoxDecoration(
// //           color: isSelected ? Colors.blueAccent : Colors.white24,
// //           shape: BoxShape.circle,
// //         ),
// //         child: Stack(
// //           alignment: Alignment.center,
// //           children: [
// //             Text(
// //               "${interests[interest]} $interest",
// //               textAlign: TextAlign.center,
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: size * 0.18, // 동적으로 폰트 크기 조정
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             if (isSelected)
// //               Positioned(
// //                 right: 8,
// //                 // -5,
// //                 top: 8,
// //                 // -5,
// //                 child: AnimatedOpacity(
// //                   duration: Duration(milliseconds: 500),
// //                   opacity: animateMap[interest]! ? 1 : 0,
// //                   child:
// //                       Icon(Icons.check_circle, color: Colors.white, size: 24),
// //                 ),
// //               ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ NEXT 버튼
// //   Widget _buildNextButton() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
// //       child: ElevatedButton(
// //         onPressed: selectedInterests.isNotEmpty
// //             ? () {
// //                 NextScreen.iOS(context, LoginScreen());
// //               }
// //             : null,
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor: selectedInterests.isNotEmpty
// //               ? Colors.blueAccent
// //               : Colors.grey, // 선택하지 않으면 버튼 비활성화
// //           foregroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(30),
// //           ),
// //           minimumSize: const Size(double.infinity, 50),
// //         ),
// //         child: const Text("NEXT", style: TextStyle(fontSize: 16)),
// //       ),
// //     );
// //   }

// //   /// ✅ 선택된 아이템에 딜레이 애니메이션 적용
// //   void _triggerAnimation(String interest) {
// //     Future.delayed(Duration(milliseconds: 200), () {
// //       setState(() {
// //         animateMap[interest] = true;
// //       });
// //     });
// //   }

// //   /// ✅ 최대 선택 경고 메시지 표시
// //   void _showMaxSelectionWarning() {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text("You can select up to 3 activities."),
// //         backgroundColor: Colors.redAccent,
// //         duration: Duration(seconds: 2),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 위치 계산 (랜덤 배치 대신 패턴 적용)
// //   Offset _getBubblePosition(int index, int total) {
// //     double baseX = 80;
// //     double baseY = 120;
// //     double spacingX = 120;
// //     double spacingY = 120;

// //     return Offset(
// //       (index % 3) * spacingX + baseX + (index.isEven ? 30 : -30),
// //       (index ~/ 3) * spacingY + baseY,
// //     );
// //   }

// //   /// ✅ 버블 크기 조정 (크기를 1.2배 증가)
// //   double _getBubbleSize(int index) {
// //     return (100 - (index % 3) * 15) * 1.2;
// //   }
// // }

// // void main() {
// //   runApp(const ThriveApp());
// // }

// // class ThriveApp extends StatelessWidget {
// //   const ThriveApp({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: InterestSelectionScreen(),
// //     );
// //   }
// // }

// // /// 관심사 선택 화면
// // class InterestSelectionScreen extends StatefulWidget {
// //   @override
// //   _InterestSelectionScreenState createState() =>
// //       _InterestSelectionScreenState();
// // }

// // class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
// //   final Map<String, String> interests = {
// //     "TV": "📺",
// //     "Cooking": "🍳",
// //     "Soccer": "⚽",
// //     "Movies": "🎬",
// //     "Reading": "📚",
// //     "Yoga": "🧘",
// //     "Shopping": "🛍️",
// //     "Theater": "🎭",
// //     "Golf": "⛳"
// //   };

// //   Set<String> selectedInterests = {};
// //   Map<String, bool> animateMap = {}; // 애니메이션을 제어하는 맵

// //   @override
// //   void initState() {
// //     super.initState();
// //     for (var interest in interests.keys) {
// //       animateMap[interest] = false;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF1A1E2A), // 다크 배경 적용
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: Icon(Icons.arrow_back, color: Colors.white),
// //           onPressed: () {},
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {},
// //             child: Text("Skip", style: TextStyle(color: Colors.white)),
// //           )
// //         ],
// //       ),
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 20),
// //           const Text(
// //             "Please, select your favorite activities",
// //             style: TextStyle(fontSize: 16, color: Colors.white70),
// //           ),
// //           const SizedBox(height: 10),
// //           _buildSelectedTags(), // 선택된 관심사 태그 리스트
// //           Expanded(
// //             child: _buildBubbleSelection(), // 버블 선택 UI
// //           ),
// //           _buildNextButton() // NEXT 버튼
// //         ],
// //       ),
// //     );
// //   }

// //   /// ✅ 선택된 관심사 태그 리스트
// //   Widget _buildSelectedTags() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 20),
// //       child: Wrap(
// //         spacing: 8,
// //         runSpacing: 8,
// //         children: selectedInterests.map((interest) {
// //           return Chip(
// //             label: Text(
// //               "${interests[interest]} $interest",
// //               style: TextStyle(color: Colors.white),
// //             ),
// //             backgroundColor: Colors.blueAccent,
// //             deleteIcon: Icon(Icons.close, color: Colors.white),
// //             onDeleted: () {
// //               setState(() {
// //                 selectedInterests.remove(interest);
// //               });
// //             },
// //           );
// //         }).toList(),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 형태 관심사 선택 UI
// //   Widget _buildBubbleSelection() {
// //     return Center(
// //       child: Stack(
// //         children: List.generate(interests.length, (index) {
// //           final position = _getBubblePosition(index, interests.length);
// //           final size = _getBubbleSize(index);
// //           String interest = interests.keys.elementAt(index);
// //           return Positioned(
// //             left: position.dx,
// //             top: position.dy,
// //             child: _buildBubble(interest, size, index),
// //           );
// //         }),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 개별 위젯 (체크 아이콘을 원래대로 우상단에 배치)
// //   Widget _buildBubble(String interest, double size, int index) {
// //     bool isSelected = selectedInterests.contains(interest);
// //     return GestureDetector(
// //       onTap: () {
// //         setState(() {
// //           if (isSelected) {
// //             selectedInterests.remove(interest);
// //           } else {
// //             selectedInterests.add(interest);
// //             _triggerAnimation(interest);
// //           }
// //         });
// //       },
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 300),
// //         width: size,
// //         height: size,
// //         curve: Curves.easeInOut,
// //         decoration: BoxDecoration(
// //           color: isSelected ? Colors.blueAccent : Colors.white24,
// //           shape: BoxShape.circle,
// //         ),
// //         child: Stack(
// //           alignment: Alignment.center,
// //           children: [
// //             Text(
// //               "${interests[interest]} $interest",
// //               textAlign: TextAlign.center,
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: size * 0.18, // 동적으로 폰트 크기 조정
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             if (isSelected)
// //               Positioned(
// //                 right: 8,
// //                 top: 8,
// //                 child: Icon(Icons.check_circle, color: Colors.white, size: 20),
// //               ),
// //             // if (isSelected)
// //             // Positioned(
// //             //   right: -5,
// //             //   top: -5,
// //             //   child: AnimatedOpacity(
// //             //     duration: Duration(milliseconds: 500),
// //             //     opacity: animateMap[interest]! ? 1 : 0,
// //             //     child:
// //             //         Icon(Icons.check_circle, color: Colors.white, size: 24),
// //             //   ),
// //             // ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ NEXT 버튼
// //   Widget _buildNextButton() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
// //       child: ElevatedButton(
// //         onPressed: () {},
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor: Colors.blueAccent,
// //           foregroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(30),
// //           ),
// //           minimumSize: const Size(double.infinity, 50),
// //         ),
// //         child: const Text("NEXT", style: TextStyle(fontSize: 16)),
// //       ),
// //     );
// //   }

// //   /// ✅ 선택된 아이템에 딜레이 애니메이션 적용
// //   void _triggerAnimation(String interest) {
// //     Future.delayed(Duration(milliseconds: 200), () {
// //       setState(() {
// //         animateMap[interest] = true;
// //       });
// //     });
// //   }

// //   /// ✅ 버블 위치 계산 (랜덤 배치 대신 패턴 적용)
// //   Offset _getBubblePosition(int index, int total) {
// //     double baseX = 80;
// //     double baseY = 120;
// //     double spacingX = 120;
// //     double spacingY = 120;

// //     return Offset(
// //       (index % 3) * spacingX + baseX + (index.isEven ? 30 : -30),
// //       (index ~/ 3) * spacingY + baseY,
// //     );
// //   }

// //   /// ✅ 버블 크기 조정 (크기를 1.2배 증가)
// //   double _getBubbleSize(int index) {
// //     return (100 - (index % 3) * 15) * 1.2;
// //   }
// // }

// // void main() {
// //   runApp(const ThriveApp());
// // }

// // class ThriveApp extends StatelessWidget {
// //   const ThriveApp({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: InterestSelectionScreen(),
// //     );
// //   }
// // }

// // /// 관심사 선택 화면
// // class InterestSelectionScreen extends StatefulWidget {
// //   @override
// //   _InterestSelectionScreenState createState() =>
// //       _InterestSelectionScreenState();
// // }

// // class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
// //   List<String> interests = [
// //     "TV",
// //     "Cooking",
// //     "Soccer",
// //     "Movies",
// //     "Reading",
// //     "Yoga",
// //     "Shopping",
// //     "Theater",
// //     "Golf"
// //   ];
// //   Set<String> selectedInterests = {};
// //   Map<String, bool> animateMap = {}; // 애니메이션을 제어하는 맵

// //   @override
// //   void initState() {
// //     super.initState();
// //     for (var interest in interests) {
// //       animateMap[interest] = false;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF1A1E2A), // 다크 배경 적용
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: Icon(Icons.arrow_back, color: Colors.white),
// //           onPressed: () {},
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {},
// //             child: Text("Skip", style: TextStyle(color: Colors.white)),
// //           )
// //         ],
// //       ),
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 20),
// //           const Text(
// //             "Please, select your favorite activities",
// //             style: TextStyle(fontSize: 16, color: Colors.white70),
// //           ),
// //           const SizedBox(height: 20),
// //           Expanded(
// //             child: _buildBubbleSelection(), // 버블 선택 UI
// //           ),
// //           _buildNextButton() // NEXT 버튼
// //         ],
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 형태 관심사 선택 UI
// //   Widget _buildBubbleSelection() {
// //     return Center(
// //       child: Stack(
// //         children: List.generate(interests.length, (index) {
// //           final position = _getBubblePosition(index, interests.length);
// //           final size = _getBubbleSize(index);
// //           return Positioned(
// //             left: position.dx,
// //             top: position.dy,
// //             child: _buildBubble(interests[index], size, index),
// //           );
// //         }),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 개별 위젯 (선택된 아이템은 딜레이 애니메이션 추가)
// //   Widget _buildBubble(String interest, double size, int index) {
// //     bool isSelected = selectedInterests.contains(interest);
// //     return GestureDetector(
// //       onTap: () {
// //         setState(() {
// //           if (isSelected) {
// //             selectedInterests.remove(interest);
// //           } else {
// //             selectedInterests.add(interest);
// //             _triggerAnimation(interest);
// //           }
// //         });
// //       },
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 300),
// //         width: size,
// //         height: size,
// //         curve: Curves.easeInOut,
// //         decoration: BoxDecoration(
// //           color: isSelected ? Colors.blueAccent : Colors.white24,
// //           shape: BoxShape.circle,
// //         ),
// //         child: Stack(
// //           alignment: Alignment.center,
// //           children: [
// //             Text(
// //               interest,
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: size * 0.2, // 동적으로 폰트 크기 조정
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             if (isSelected)
// //               AnimatedOpacity(
// //                 duration: Duration(milliseconds: 500),
// //                 opacity: animateMap[interest]! ? 1 : 0,
// //                 child: Positioned(
// //                   right: 8,
// //                   top: 8,
// //                   child:
// //                       Icon(Icons.check_circle, color: Colors.white, size: 20),
// //                 ),
// //               ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ NEXT 버튼
// //   Widget _buildNextButton() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
// //       child: ElevatedButton(
// //         onPressed: () {},
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor: Colors.blueAccent,
// //           foregroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(30),
// //           ),
// //           minimumSize: const Size(double.infinity, 50),
// //         ),
// //         child: const Text("NEXT", style: TextStyle(fontSize: 16)),
// //       ),
// //     );
// //   }

// //   /// ✅ 선택된 아이템에 딜레이 애니메이션 적용
// //   void _triggerAnimation(String interest) {
// //     Future.delayed(Duration(milliseconds: 200), () {
// //       setState(() {
// //         animateMap[interest] = true;
// //       });
// //     });
// //   }

// //   /// ✅ 버블 위치 계산 (랜덤 배치 대신 패턴 적용)
// //   Offset _getBubblePosition(int index, int total) {
// //     double baseX = 80;
// //     double baseY = 120;
// //     double spacingX = 120;
// //     double spacingY = 120;

// //     return Offset(
// //       (index % 3) * spacingX + baseX + (index.isEven ? 30 : -30),
// //       (index ~/ 3) * spacingY + baseY,
// //     );
// //   }

// //   /// ✅ 버블 크기 조정 (크기를 1.2배 증가)
// //   double _getBubbleSize(int index) {
// //     return (100 - (index % 3) * 15) * 1.2;
// //   }
// // }

// // void main() {
// //   runApp(const ThriveApp());
// // }

// // class ThriveApp extends StatelessWidget {
// //   const ThriveApp({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: InterestSelectionScreen(),
// //     );
// //   }
// // }

// // /// 관심사 선택 화면
// // class InterestSelectionScreen extends StatefulWidget {
// //   const InterestSelectionScreen({super.key});

// //   @override
// //   _InterestSelectionScreenState createState() =>
// //       _InterestSelectionScreenState();
// // }

// // class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
// //   List<String> interests = [
// //     "TV",
// //     "Cooking",
// //     "Soccer",
// //     "Movies",
// //     "Reading",
// //     "Yoga",
// //     "Shopping",
// //     "Theater",
// //     "Golf"
// //   ];
// //   Set<String> selectedInterests = {};

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF1A1E2A), // 다크 배경 적용
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: Icon(Icons.arrow_back, color: Colors.white),
// //           onPressed: () {},
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {},
// //             child: Text("Skip", style: TextStyle(color: Colors.white)),
// //           )
// //         ],
// //       ),
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 20),
// //           const Text(
// //             "Please, select your favorite activities",
// //             style: TextStyle(fontSize: 16, color: Colors.white70),
// //           ),
// //           const SizedBox(height: 20),
// //           Expanded(
// //             child: _buildBubbleSelection(), // 버블 선택 UI
// //           ),
// //           _buildNextButton() // NEXT 버튼
// //         ],
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 형태 관심사 선택 UI
// //   Widget _buildBubbleSelection() {
// //     return Center(
// //       child: Stack(
// //         children: List.generate(interests.length, (index) {
// //           final position = _getBubblePosition(index, interests.length);
// //           final size = _getBubbleSize(index);
// //           return Positioned(
// //             left: position.dx,
// //             top: position.dy,
// //             child: _buildBubble(interests[index], size),
// //           );
// //         }),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 개별 위젯
// //   Widget _buildBubble(String interest, double size) {
// //     bool isSelected = selectedInterests.contains(interest);
// //     return GestureDetector(
// //       onTap: () {
// //         setState(() {
// //           if (isSelected) {
// //             selectedInterests.remove(interest);
// //           } else {
// //             selectedInterests.add(interest);
// //           }
// //         });
// //       },
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 300),
// //         width: size,
// //         height: size,
// //         decoration: BoxDecoration(
// //           color: isSelected ? Colors.blueAccent : Colors.white24,
// //           shape: BoxShape.circle,
// //         ),
// //         child: Stack(
// //           alignment: Alignment.center,
// //           children: [
// //             Text(
// //               interest,
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: size * 0.18, // 동적으로 폰트 크기 조정
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             if (isSelected)
// //               Positioned(
// //                 right: 8,
// //                 top: 8,
// //                 child: Icon(Icons.check_circle, color: Colors.white, size: 20),
// //               ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   /// ✅ NEXT 버튼
// //   Widget _buildNextButton() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
// //       child: ElevatedButton(
// //         onPressed: () {},
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor: Colors.blueAccent,
// //           foregroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(30),
// //           ),
// //           minimumSize: const Size(double.infinity, 50),
// //         ),
// //         child: const Text("NEXT", style: TextStyle(fontSize: 16)),
// //       ),
// //     );
// //   }

// //   /// ✅ 버블 위치 계산 (랜덤 배치 대신 패턴 적용)
// //   Offset _getBubblePosition(int index, int total) {
// //     double baseX = 80;
// //     double baseY = 100;
// //     double spacingX = 100;
// //     double spacingY = 100;

// //     return Offset(
// //       (index % 3) * spacingX + baseX + (index.isEven ? 20 : -20),
// //       (index ~/ 3) * spacingY + baseY,
// //     );
// //   }

// //   /// ✅ 버블 크기 동적 조정 (중심이 클수록 큰 버블)
// //   double _getBubbleSize(int index) {
// //     return 100 - (index % 3) * 15;
// //   }
// // }
