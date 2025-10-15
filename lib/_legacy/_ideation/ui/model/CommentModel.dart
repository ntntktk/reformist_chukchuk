import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  final String id;
  final String userName;
  final String userRole;
  final String content;
  final DateTime createdAt;

  CommentModel({
    required this.id,
    required this.userName,
    required this.userRole,
    required this.content,
    required this.createdAt,
  });

  // Firestore 데이터를 CommentModel 객체로 변환
  factory CommentModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return CommentModel(
      id: doc.id,
      userName: data['userName'] ?? '익명',
      userRole: data['userRole'] ?? '',
      content: data['content'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}

// class CommentModel {
//   final String id;
//   final String userName;
//   final String content;
//   final DateTime createdAt;

//   CommentModel({
//     required this.id,
//     required this.userName,
//     required this.content,
//     required this.createdAt,
//   });

//   // Firestore 데이터를 CommentModel 객체로 변환
//   factory CommentModel.fromFirestore(DocumentSnapshot doc) {
//     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//     return CommentModel(
//       id: doc.id,
//       userName: data['userName'] ?? '익명',
//       content: data['content'] ?? '',
//       createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
//     );
//   }
// }
