// import 'package:flutter/material.dart';
// import 'package:lms_app/_data/_review/activity-field/large.dart';
// import 'package:lms_app/_data/_review/activity-field/sub.dart';
// import 'package:provider/provider.dart';
// // import 'package:your_app/services/activity_field_service.dart';
// // import 'package:your_app/models/favorite.dart';

// class ModifyFavorite extends StatefulWidget {
//   final int celperId;

//   ModifyFavorite({required this.celperId});

//   @override
//   _ModifyFavoriteState createState() => _ModifyFavoriteState();
// }

// class _ModifyFavoriteState extends State<ModifyFavorite> {
//   // TODO: CP Favorite 모델 추가
//   List _selectedFavorites = [];
//   // List<Favorite> _selectedFavorites = [];
//   bool _isButtonEnabled = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFF736BAF),
//       appBar: AppBar(
//         title: Text('Modify Favorites'),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: SelectFavorite(
//                   onSelectedFavoritesChanged: (favorites) {
//                     setState(() {
//                       _selectedFavorites = favorites;
//                       _isButtonEnabled = _selectedFavorites
//                               .where((fav) => fav.selected)
//                               .length ==
//                           5;
//                     });
//                   },
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: ElevatedButton(
//                 onPressed: _isButtonEnabled ? _updateFavorites : null,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor:
//                       _isButtonEnabled ? Color(0xFF736BAF) : Color(0xFFBDBDBD),
//                   // primary: _isButtonEnabled ? Colors.blue : Colors.grey,
//                   padding: EdgeInsets.symmetric(vertical: 16.0),
//                 ),
//                 child: Text(
//                   '수정완료',
//                   style: TextStyle(fontSize: 16, color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _updateFavorites() async {
//     try {
//       // final activityFieldService =
//       //     Provider.of<ActivityFieldService>(context, listen: false);
//       final filteredFavorites =
//           _selectedFavorites.where((fav) => fav.selected).toList();
//       final favoriteDto = {
//         'content': filteredFavorites.map((fav) => fav?.name).toList(),
//       };

//       final response = await LargeActivityFieldService(apiClient: apiClient)
//           .putLargeActivityField(
//               // activityFieldService.putLargeActivityField(
//               widget.celperId.toString(),
//               favoriteDto);
//       if (response != null) {
//         Navigator.pop(context, true); // Return success
//       } else {
//         throw Exception('Failed to update favorites');
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('Error: $e')));
//     }
//   }
// }
