// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:lms_app/_legacy/_ideation/ui/service/firebase.dart';
// import '../model/ExpertModel.dart';

// import 'package:cloud_firestore/cloud_firestore.dart';
// // import '../model/ExpertProfileModel.dart';

// class ExpertFirebaseService {
//   // final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   /// ✅ Firestore에서 전문가 리스트 가져오기
//   Future<List<ExpertModel>> getExperts() async {
//     try {
//       QuerySnapshot querySnapshot =
//           await expertCollection.orderBy('reviews', descending: true).get();
//       return querySnapshot.docs
//           .map((doc) => ExpertModel.fromFirestore(doc))
//           .toList();
//     } catch (e) {
//       print("❌ Error fetching experts: $e");
//       return [];
//     }
//   }
// }
// // final CollectionReference expertCollection =
// //       FirebaseFirestore.instance.collection('experts');

// class ExpertProfileService {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   /// ✅ Firestore에서 특정 전문가 프로필 가져오기
//   Future<ExpertModel?> getExpertProfile(String? expertId) async {
//     // Future<ExpertProfileModel?> getExpertProfile(String? expertId) async {
//     try {
//       if (expertId == null) {
//         QuerySnapshot querySnapshot = await expertCollection.get();
//         return querySnapshot.docs
//             .map((doc) => ExpertModel.fromJson(doc.data() as dynamic))
//             // .map((doc) => ExpertProfileModel.fromFirestore(doc))
//             .firstOrNull;
//       } else {
//         DocumentSnapshot doc = await expertCollection.doc(expertId).get();
//         return ExpertModel.fromJson(doc.data() as dynamic);
//         // return ExpertProfileModel.fromFirestore(doc);
//       }
//       // DocumentSnapshot doc = expertId == null?await _expertCollection.get(): await _expertCollection.doc(expertId).get();
//       // return doc.exists ? ExpertProfileModel.fromFirestore(doc) : null;
//     } catch (e) {
//       print("❌ Error fetching expert profile: $e");
//       return null;
//     }
//   }
// }
