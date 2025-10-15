import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:lms_app/_legacy/_ideation/ui/model/InterestModel.dart';
import 'package:lms_app/_legacy/_ideation/ui/service/firebase.dart';
// import 'interest_model.dart'; // 모델 파일을 import 해야 합니다.

class InterestFirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// 📌 관심사 컬렉션 참조
  // final CollectionReference interestsCollection =
  //     FirebaseFirestore.instance.collection('interests');

  /// ✅ 관심사 불러오기 (READ)
  Future<List<InterestModel>> getInterests() async {
    try {
      QuerySnapshot querySnapshot = await interestsCollection.get();
      return querySnapshot.docs.map((doc) {
        return InterestModel.fromFirestore(
            doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      debugPrint("❌ 관심사 불러오기 실패: $e");
      return [];
    }
  }

  /// ✅ 선택한 관심사 저장 (CREATE)
  Future<void> saveUserInterests(String userId, List<String> interests) async {
    try {
      await _firestore.collection("userInterests").doc(userId).set({
        "userId": userId,
        "selectedInterests": interests,
        "updatedAt": FieldValue.serverTimestamp(),
      });
      debugPrint("🔥 관심사 저장 완료!");
    } catch (e) {
      debugPrint("❌ 관심사 저장 실패: $e");
    }
  }
}
