import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lms_app/_legacy/_ideation/ui/service/firebase.dart';
import '../model/ReviewModel.dart';

class ReviewFirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// ✅ Firestore에서 특정 전문가의 리뷰 가져오기
  Future<List<ReviewModel>> getReviews(String expertId) async {
    try {
      QuerySnapshot querySnapshot = await reviewCollection
          .where('expertId', isEqualTo: expertId)
          .orderBy('createdAt', descending: true)
          .get();
      return querySnapshot.docs
          .map((doc) => ReviewModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      print("❌ Error fetching reviews: $e");
      return [];
    }
  }
}
