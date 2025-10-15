import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// void main() {
//   runApp(TetrisApp());
// }

// class TetrisApp extends StatelessWidget {
//   const TetrisApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return TetrisScreen();
//   }
// }

import 'package:flutter/material.dart';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class TetrisScreen extends StatefulWidget {
  const TetrisScreen({super.key});

  @override
  _TetrisScreenState createState() => _TetrisScreenState();
}

class _TetrisScreenState extends State<TetrisScreen> {
  final int colCount = 4;

  // 유저별 기여도, 프로필 이미지, 프로덕트 이미지 및 블록 속성 설정 (12개 아이템 추가)
  // 유저별 기여도, 프로필 이미지, 프로덕트 이미지 및 블록 속성 설정 (12개 아이템)
  final List<Map<String, dynamic>> userContributions = [
    {
      'name': 'Alice',
      'colSpan': 1,
      'rowSpan': 1,
      'color': Colors.blueAccent,
      'profileImage':
          "https://plus.unsplash.com/premium_photo-1683121366070-5ceb7e007a97?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dXNlcnxlbnwwfHwwfHx8MA%3D%3D",
      // 'https://images.unsplash.com/photo-1595152772835-219674b2a8a0',
      'productImage':
          "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      // 'https://images.unsplash.com/photo-1606761568499-6b0b464a1a38',
      'productName': 'Product A'
    },
    {
      'name': 'Bob',
      'colSpan': 2,
      'rowSpan': 2,
      'color': Colors.greenAccent,
      'profileImage':
          'https://images.unsplash.com/photo-1544723795-3fb6469f5b39',
      'productImage':
          "https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      // 'https://images.unsplash.com/photo-1616627455294-0a3b1f4a6f4b',
      'productName': 'Product B'
    },
    {
      'name': 'Charlie',
      'colSpan': 1,
      'rowSpan': 1,
      'color': Colors.orangeAccent,
      'profileImage':
          "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8dXNlcnxlbnwwfHwwfHx8MA%3D%3D",
      // 'https://images.unsplash.com/photo-1502767089025-6572583495b0',
      'productImage':
          "https://images.unsplash.com/photo-1503602642458-232111445657?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      // 'https://images.unsplash.com/photo-1612831455543-3f31f9eb8e2a',
      'productName': 'Product C'
    },
    {
      'name': 'Dave',
      'colSpan': 3,
      'rowSpan': 2,
      'color': Colors.purpleAccent,
      'profileImage':
          'https://images.unsplash.com/photo-1527980965255-d3b416303d12',
      'productImage':
          "https://images.unsplash.com/photo-1556228578-f9707385e031?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      // 'https://images.unsplash.com/photo-1606761568499-6b0b464a1a38',
      'productName': 'Product D'
    },
    {
      'name': 'Eve',
      'colSpan': 4,
      'rowSpan': 3,
      'color': Colors.redAccent,
      'profileImage':
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb',
      'productImage':
          "https://images.unsplash.com/photo-1615396899839-c99c121888b0?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fHByb2R1Y3R8ZW58MHx8MHx8fDA%3D",
      // 'https://images.unsplash.com/photo-1616627455294-0a3b1f4a6f4b',
      'productName': 'Product E'
    },
    {
      'name': 'Frank',
      'colSpan': 2,
      'rowSpan': 1,
      'color': Colors.cyanAccent,
      'profileImage':
          'https://images.unsplash.com/photo-1519345182560-3f2917c472ef',
      'productImage':
          "https://images.unsplash.com/photo-1615397349754-cfa2066a298e?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      // 'https://images.unsplash.com/photo-1612831455543-3f31f9eb8e2a',
      'productName': 'Product F'
    },
    {
      'name': 'Grace',
      'colSpan': 2,
      'rowSpan': 2,
      'color': Colors.tealAccent,
      'profileImage':
          'https://images.unsplash.com/photo-1520813792240-56fc4a3765a7',
      'productImage':
          "https://images.unsplash.com/photo-1541643600914-78b084683601?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fHByb2R1Y3R8ZW58MHx8MHx8fDA%3D",
      // 'https://images.unsplash.com/photo-1606761568499-6b0b464a1a38',
      'productName': 'Product G'
    },
    {
      'name': 'Hank',
      'colSpan': 1,
      'rowSpan': 1,
      'color': Colors.amberAccent,
      'profileImage':
          'https://images.unsplash.com/photo-1527980965255-d3b416303d12',
      'productImage':
          "https://plus.unsplash.com/premium_photo-1677541205130-51e60e937318?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTN8fHByb2R1Y3R8ZW58MHx8MHx8fDA%3D",
      // 'https://images.unsplash.com/photo-1616627455294-0a3b1f4a6f4b',
      'productName': 'Product H'
    },
    {
      'name': 'Ivy',
      'colSpan': 3,
      'rowSpan': 1,
      'color': Colors.indigoAccent,
      'profileImage':
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb',
      'productImage':
          "https://images.unsplash.com/photo-1524638067-feba7e8ed70f?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTR8fHByb2R1Y3R8ZW58MHx8MHx8fDA%3D",
      // 'https://images.unsplash.com/photo-1612831455543-3f31f9eb8e2a',
      'productName': 'Product I'
    },
    {
      'name': 'Jack',
      'colSpan': 1,
      'rowSpan': 2,
      'color': Colors.pinkAccent,
      'profileImage':
          'https://images.unsplash.com/photo-1519345182560-3f2917c472ef',
      'productImage':
          "https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTZ8fHByb2R1Y3R8ZW58MHx8MHx8fDA%3D",
      // 'https://images.unsplash.com/photo-1606761568499-6b0b464a1a38',
      'productName': 'Product J'
    },
    {
      'name': 'Karen',
      'colSpan': 2,
      'rowSpan': 1,
      'color': Colors.brown,
      'profileImage':
          'https://images.unsplash.com/photo-1520813792240-56fc4a3765a7',
      'productImage':
          "https://images.unsplash.com/photo-1504274066651-8d31a536b11a?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fHByb2R1Y3R8ZW58MHx8MHx8fDA%3D",
      // 'https://images.unsplash.com/photo-1616627455294-0a3b1f4a6f4b',
      'productName': 'Product K'
    },
    {
      'name': 'Leo',
      'colSpan': 4,
      'rowSpan': 2,
      'color': Colors.deepPurpleAccent,
      'profileImage':
          "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8dXNlcnxlbnwwfHwwfHx8MA%3D%3D",
      // 'https://images.unsplash.com/photo-1502767089025-6572583495b0',
      'productImage':
          "https://plus.unsplash.com/premium_photo-1679913792906-13ccc5c84d44?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTd8fHByb2R1Y3R8ZW58MHx8MHx8fDA%3D",
      // 'https://images.unsplash.com/photo-1612831455543-3f31f9eb8e2a',
      'productName': 'Product L'
    },
  ];
  // final List<Map<String, dynamic>> userContributions = [
  //   {
  //     'name': 'Alice',
  //     'colSpan': 1,
  //     'rowSpan': 1,
  //     'color': Colors.blueAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product A'
  //   },
  //   {
  //     'name': 'Bob',
  //     'colSpan': 2,
  //     'rowSpan': 2,
  //     'color': Colors.greenAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product B'
  //   },
  //   {
  //     'name': 'Charlie',
  //     'colSpan': 1,
  //     'rowSpan': 1,
  //     'color': Colors.orangeAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product C'
  //   },
  //   {
  //     'name': 'Dave',
  //     'colSpan': 3,
  //     'rowSpan': 2,
  //     'color': Colors.purpleAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product D'
  //   },
  //   {
  //     'name': 'Eve',
  //     'colSpan': 4,
  //     'rowSpan': 3,
  //     'color': Colors.redAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product E'
  //   },
  //   {
  //     'name': 'Frank',
  //     'colSpan': 2,
  //     'rowSpan': 1,
  //     'color': Colors.cyanAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product F'
  //   },
  //   {
  //     'name': 'Grace',
  //     'colSpan': 2,
  //     'rowSpan': 2,
  //     'color': Colors.tealAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product G'
  //   },
  //   {
  //     'name': 'Hank',
  //     'colSpan': 1,
  //     'rowSpan': 1,
  //     'color': Colors.amberAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product H'
  //   },
  //   {
  //     'name': 'Ivy',
  //     'colSpan': 3,
  //     'rowSpan': 1,
  //     'color': Colors.indigoAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product I'
  //   },
  //   {
  //     'name': 'Jack',
  //     'colSpan': 1,
  //     'rowSpan': 2,
  //     'color': Colors.pinkAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product J'
  //   },
  //   {
  //     'name': 'Karen',
  //     'colSpan': 2,
  //     'rowSpan': 1,
  //     'color': Colors.brown,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product K'
  //   },
  //   {
  //     'name': 'Leo',
  //     'colSpan': 4,
  //     'rowSpan': 2,
  //     'color': Colors.deepPurpleAccent,
  //     'profileImage': 'https://via.placeholder.com/100',
  //     'productImage': 'https://via.placeholder.com/150',
  //     'productName': 'Product L'
  //   },
  // ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Community Contribution Board'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: StaggeredGrid.count(
            // StaggeredGrid.count(
            crossAxisCount: colCount, // 열 개수
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            children: userContributions.map((user) {
              return StaggeredGridTile.count(
                crossAxisCellCount: user['colSpan'], // 유저 기여도에 따른 열 크기
                mainAxisCellCount: user['rowSpan'], // 유저 기여도에 따른 행 크기
                child: buildGridItem(user),
              );
            }).toList(),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _shuffleGrid,
        child: const Icon(Icons.shuffle),
        backgroundColor: Colors.deepPurpleAccent,
      ),
    );
  }

  // 블록 크기에 따라 다른 정보를 표시
  Widget buildGridItem(Map<String, dynamic> user) {
    bool showProductImage = user['colSpan'] >= 2 && user['rowSpan'] >= 2;
    bool showProductName = user['colSpan'] >= 3 && user['rowSpan'] >= 2;

    return Container(
      decoration: BoxDecoration(
        color: user['color'],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (showProductImage)
            Image.network(
              user['productImage'],
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            )
          else
            ClipOval(
              child: Image.network(
                user['profileImage'],
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
          const SizedBox(height: 8),
          if (showProductName)
            Text(
              user['productName'],
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            )
          else
            Text(
              user['name'],
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }

  // 랜덤으로 블록 위치를 재배치하는 기능 추가
  void _shuffleGrid() {
    setState(() {
      userContributions.shuffle();
    });
  }
}

// class TetrisScreen extends StatefulWidget {
//   const TetrisScreen({super.key});

//   @override
//   _TetrisScreenState createState() => _TetrisScreenState();
// }

// class _TetrisScreenState extends State<TetrisScreen> {
//   final int colCount = 4;

//   // 유저별 기여도, 프로필 이미지, 프로덕트 이미지 및 블록 속성 설정
//   final List<Map<String, dynamic>> userContributions = [
//     {
//       'name': 'Alice',
//       'colSpan': 1,
//       'rowSpan': 1,
//       'color': Colors.blueAccent,
//       'profileImage': 'https://via.placeholder.com/100',
//       'productImage': 'https://via.placeholder.com/150',
//       'productName': 'Product A'
//     },
//     {
//       'name': 'Bob',
//       'colSpan': 2,
//       'rowSpan': 2,
//       'color': Colors.greenAccent,
//       'profileImage': 'https://via.placeholder.com/100',
//       'productImage': 'https://via.placeholder.com/150',
//       'productName': 'Product B'
//     },
//     {
//       'name': 'Charlie',
//       'colSpan': 3,
//       'rowSpan': 2,
//       'color': Colors.orangeAccent,
//       'profileImage': 'https://via.placeholder.com/100',
//       'productImage': 'https://via.placeholder.com/150',
//       'productName': 'Product C'
//     },
//     {
//       'name': 'Dave',
//       'colSpan': 2,
//       'rowSpan': 1,
//       'color': Colors.purpleAccent,
//       'profileImage': 'https://via.placeholder.com/100',
//       'productImage': 'https://via.placeholder.com/150',
//       'productName': 'Product D'
//     },
//     {
//       'name': 'Eve',
//       'colSpan': 4,
//       'rowSpan': 3,
//       'color': Colors.redAccent,
//       'profileImage': 'https://via.placeholder.com/100',
//       'productImage': 'https://via.placeholder.com/150',
//       'productName': 'Product E'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: const Text('Community Contribution Board'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(10),
//         child: StaggeredGrid.count(
//           crossAxisCount: colCount, // 열 개수
//           mainAxisSpacing: 4,
//           crossAxisSpacing: 4,
//           children: userContributions.map((user) {
//             return StaggeredGridTile.count(
//               crossAxisCellCount: user['colSpan'], // 유저 기여도에 따른 열 크기
//               mainAxisCellCount: user['rowSpan'], // 유저 기여도에 따른 행 크기
//               child: buildGridItem(user),
//             );
//           }).toList(),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _shuffleGrid,
//         child: const Icon(Icons.shuffle),
//         backgroundColor: Colors.deepPurpleAccent,
//       ),
//     );
//   }

//   // 블록 크기에 따라 다른 정보를 표시
//   Widget buildGridItem(Map<String, dynamic> user) {
//     bool showProductImage = user['colSpan'] >= 2 && user['rowSpan'] >= 2;
//     bool showProductName = user['colSpan'] >= 3 && user['rowSpan'] >= 2;

//     return Container(
//       decoration: BoxDecoration(
//         color: user['color'],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           if (showProductImage)
//             Image.network(
//               user['productImage'],
//               width: 80,
//               height: 80,
//               fit: BoxFit.cover,
//             )
//           else
//             ClipOval(
//               child: Image.network(
//                 user['profileImage'],
//                 width: 50,
//                 height: 50,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           const SizedBox(height: 8),
//           if (showProductName)
//             Text(
//               user['productName'],
//               style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             )
//           else
//             Text(
//               user['name'],
//               style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             ),
//         ],
//       ),
//     );
//   }

//   // 랜덤으로 블록 위치를 재배치하는 기능 추가
//   void _shuffleGrid() {
//     setState(() {
//       userContributions.shuffle();
//     });
//   }
// }

// class TetrisScreen extends StatefulWidget {
//   const TetrisScreen({super.key});

//   @override
//   _TetrisScreenState createState() => _TetrisScreenState();
// }

// class _TetrisScreenState extends State<TetrisScreen> {
//   final int rowCount = 20;
//   final int colCount = 10;
//   List<List<int>> tetrisGrid =
//       List.generate(20, (i) => List.generate(10, (j) => 0));

//   // 유저별 기여도 및 인기에 따른 크기와 색상 정의
//   final Map<String, int> userContributions = {
//     'Alice': 4,
//     'Bob': 6,
//     'Charlie': 3,
//     'Dave': 8,
//     'Eve': 5,
//   };

//   final List<Color> colors = [
//     Colors.blueAccent,
//     Colors.greenAccent,
//     Colors.purpleAccent,
//     Colors.orangeAccent,
//     Colors.redAccent,
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: Text('Community Tetris Board'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Center(
//         child: Container(
//           padding: EdgeInsets.all(10),
//           child: buildTetrisGrid(),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _generateBlocks,
//         child: Icon(Icons.add),
//         backgroundColor: Colors.deepPurpleAccent,
//       ),
//     );
//   }

//   Widget buildTetrisGrid() {
//     return AspectRatio(
//       aspectRatio: colCount / rowCount,
//       child: GridView.builder(
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: colCount,
//           crossAxisSpacing: 2,
//           mainAxisSpacing: 2,
//         ),
//         itemCount: rowCount * colCount,
//         itemBuilder: (context, index) {
//           int x = index % colCount;
//           int y = index ~/ colCount;
//           return Container(
//             decoration: BoxDecoration(
//               color: tetrisGrid[y][x] > 0
//                   ? colors[tetrisGrid[y][x] - 1]
//                   : Colors.white12,
//               borderRadius: BorderRadius.circular(4),
//             ),
//             child: tetrisGrid[y][x] > 0
//                 ? Center(
//                     child: Text(
//                       _getUserByValue(tetrisGrid[y][x]),
//                       style: TextStyle(color: Colors.white, fontSize: 8),
//                       textAlign: TextAlign.center,
//                     ),
//                   )
//                 : null,
//           );
//         },
//       ),
//     );
//   }

//   void _generateBlocks() {
//     setState(() {
//       int startRow = 0;
//       userContributions.forEach((user, contribution) {
//         int randomX = Random().nextInt(colCount - contribution);
//         for (int i = 0; i < contribution; i++) {
//           if (randomX + i < colCount) {
//             tetrisGrid[startRow][randomX + i] =
//                 userContributions.keys.toList().indexOf(user) + 1;
//           }
//         }
//         startRow += 2; // 다음 유저 블록을 아래에 배치
//       });
//     });
//   }

//   String _getUserByValue(int value) {
//     return userContributions.keys.elementAt(value - 1);
//   }
// }

// class TetrisScreen extends StatefulWidget {
//   const TetrisScreen({super.key});

//   @override
//   _TetrisScreenState createState() => _TetrisScreenState();
// }

// class _TetrisScreenState extends State<TetrisScreen> {
//   final int rowCount = 20;
//   final int colCount = 10;
//   List<List<bool>> tetrisGrid =
//       List.generate(20, (i) => List.generate(10, (j) => false));

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: Text('Tetris Game'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Center(
//         child: Container(
//           padding: EdgeInsets.all(10),
//           child: buildTetrisGrid(),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _generateBlock,
//         child: Icon(Icons.play_arrow),
//         backgroundColor: Colors.deepPurpleAccent,
//       ),
//     );
//   }

//   Widget buildTetrisGrid() {
//     return AspectRatio(
//       aspectRatio: colCount / rowCount,
//       child: GridView.builder(
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: colCount,
//           crossAxisSpacing: 2,
//           mainAxisSpacing: 2,
//         ),
//         itemCount: rowCount * colCount,
//         itemBuilder: (context, index) {
//           int x = index % colCount;
//           int y = index ~/ colCount;
//           return Container(
//             decoration: BoxDecoration(
//               color: tetrisGrid[y][x] ? Colors.blueAccent : Colors.white12,
//               borderRadius: BorderRadius.circular(4),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   void _generateBlock() {
//     setState(() {
//       int randomX = (colCount / 2).toInt();
//       for (int i = 0; i < 3; i++) {
//         if (randomX + i < colCount) {
//           tetrisGrid[0][randomX + i] = true; // 블록을 상단에 배치
//         }
//       }
//     });
//   }
// }
