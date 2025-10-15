import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lms_app/_legacy/_ideation/ui/service/firebase.dart';
import '../model/CommentModel.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/CommentModel.dart';

class CommentService {
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  // final CollectionReference _commentsCollection = FirebaseFirestore.instance.collection('comments');

  /// ✅ Firestore에서 댓글 가져오기
  Future<List<CommentModel>> getComments(String questionId) async {
    try {
      QuerySnapshot querySnapshot = await commentsCollection
          .where('questionId', isEqualTo: questionId)
          .orderBy('createdAt', descending: true)
          .get();
      return querySnapshot.docs
          .map((doc) => CommentModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      print("❌ Error fetching comments: $e");
      return [];
    }
  }

  /// ✅ Firestore에 댓글 추가
  Future<void> addComment(String questionId, String userName, String userRole,
      String content) async {
    try {
      await commentsCollection.add({
        'questionId': questionId,
        'userName': userName,
        'userRole': userRole,
        'content': content,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("❌ Error adding comment: $e");
    }
  }
}

// class CommentService {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final CollectionReference _commentsCollection =
//       FirebaseFirestore.instance.collection('comments');

//   /// ✅ Firestore에서 댓글 가져오기
//   Future<List<CommentModel>> getComments(String questionId) async {
//     try {
//       QuerySnapshot querySnapshot = await _commentsCollection
//           .where('questionId', isEqualTo: questionId)
//           .orderBy('createdAt', descending: true)
//           .get();
//       return querySnapshot.docs
//           .map((doc) => CommentModel.fromFirestore(doc))
//           .toList();
//     } catch (e) {
//       print("❌ Error fetching comments: $e");
//       return [];
//     }
//   }

//   /// ✅ Firestore에 새로운 댓글 추가
//   Future<void> addComment(
//       String questionId, String userName, String content) async {
//     try {
//       await _commentsCollection.add({
//         'questionId': questionId,
//         'userName': userName,
//         'content': content,
//         'createdAt': FieldValue.serverTimestamp(),
//       });
//     } catch (e) {
//       print("❌ Error adding comment: $e");
//     }
//   }
// }
