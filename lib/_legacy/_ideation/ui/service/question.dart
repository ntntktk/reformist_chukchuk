import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lms_app/_legacy/_ideation/ui/service/firebase.dart';
import '../model/QuestionModel.dart';

class QuestionFirebaseService {
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// ✅ Firestore에서 질문 리스트 가져오기
  Future<List<QuestionModel>> getQuestions() async {
    try {
      QuerySnapshot querySnapshot =
          await questionCollection.orderBy('createdAt', descending: true).get();
      return querySnapshot.docs
          .map((doc) => QuestionModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      print("❌ Error fetching questions: $e");
      return [];
    }
  }

  /// ✅ Firestore에 새로운 질문 추가
  Future<void> addQuestion(String title) async {
    try {
      await questionCollection.add({
        'title': title,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("❌ Error adding question: $e");
    }
  }
}
