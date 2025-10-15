// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:lms_app/_data/_review/activity-field/sub.dart';
// import 'package:lms_app/_data/_review/celper/celper.dart';
// // import 'package:your_project/services/reverse_geo_service.dart';
// // import 'package:your_project/components/header/back_title.dart';

// class LocaleMap extends StatefulWidget {
//   final Function? navigation;

//   const LocaleMap({Key? key, this.navigation}) : super(key: key);

//   @override
//   _LocaleMapState createState() => _LocaleMapState();
// }

// class _LocaleMapState extends State<LocaleMap> {
//   bool loading = true;
//   double latitude = 0.0;
//   double longitude = 0.0;
//   String region1depth = ''; // e.g., 대전광역시
//   String region2depth = ''; // e.g., 서구

//   late GoogleMapController mapController;

//   @override
//   void initState() {
//     super.initState();
//     init();
//   }

//   // Initialize the map and location
//   Future<void> init() async {
//     try {
//       // Request location permissions
//       LocationPermission permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied ||
//           permission == LocationPermission.deniedForever) {
//         showAlert('위치정보권한이 필요합니다');
//         return;
//       }

//       // Get current position
//       Position position = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.high);

//       setState(() {
//         latitude = position.latitude;
//         longitude = position.longitude;
//       });

//       // Get region details using reverseGeo service
//       final response = await
//           // Map<String, dynamic>? geoData = await
//           CelperService(apiClient: apiClient).reverseGeo(
//         // ReverseGeoService.getReverseGeo(
//         latitude,
//         longitude,
//       );
//       final geoData = response?.data['content'];

//       if (geoData != null) {
//         setState(() {
//           region1depth = geoData['region_1depth_name'] ?? '';
//           region2depth = geoData['region_2depth_name'] ?? '';
//           loading = false;
//         });
//       } else {
//         showAlert('위치정보를 불러오는 중 입니다. 다시 시도해주세요.');
//       }
//     } catch (e) {
//       showAlert('오류가 발생했습니다: $e');
//     }
//   }

//   // Update marker position
//   void changeMarker(LatLng position) {
//     setState(() {
//       latitude = position.latitude;
//       longitude = position.longitude;
//     });
//   }

//   // Show an alert
//   void showAlert(String message) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('알림'),
//         content: Text(message),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('확인'),
//           ),
//         ],
//       ),
//     );
//   }

//   // Go back and pass data to the previous screen
//   void goBack() {
//     widget.navigation?.pop({'selected': true});
//   }

//   // Build the main body
//   Widget buildBody(BuildContext context) {
//     return Column(
//       children: [
//         BackTitle(
//           navigation: widget.navigation,
//           title: '위치선택',
//           resetName: 'Home',
//         ),
//         Expanded(
//           child: loading
//               ? const Center(child: CircularProgressIndicator())
//               : GoogleMap(
//                   initialCameraPosition: CameraPosition(
//                     target: LatLng(latitude, longitude),
//                     zoom: 15,
//                   ),
//                   onMapCreated: (GoogleMapController controller) {
//                     mapController = controller;
//                   },
//                   markers: {
//                     Marker(
//                       markerId: const MarkerId('selected_location'),
//                       position: LatLng(latitude, longitude),
//                     ),
//                   },
//                   onCameraMove: (CameraPosition position) {
//                     changeMarker(position.target);
//                   },
//                 ),
//         ),
//         Container(
//           height: 60,
//           padding: const EdgeInsets.all(10),
//           child: ElevatedButton(
//             onPressed: goBack,
//             child: const Text('위치 선택 완료'),
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: buildBody(context),
//       ),
//     );
//   }
// }
