import 'package:cloud_firestore/cloud_firestore.dart';

class QuestionModel {
  final String id;
  final String title;
  final DateTime createdAt;
  final int likes; // ✅ 좋아요 필드 추가

  QuestionModel({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.likes, // ✅ 필드 추가
  });

  // Firestore 데이터를 QuestionModel 객체로 변환
  factory QuestionModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return QuestionModel(
      id: doc.id,
      title: data['title'] ?? '제목 없음',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      likes: data['likes'] ?? 0, // ✅ Firestore에서 likes 값 불러오기 (기본값 0)
    );
  }

  // fromJson 생성자 추가
  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'],
      title: json['title'],
      createdAt: DateTime.parse(json['createdAt']),
      likes: json['likes'],
    );
  }

  // Firestore에 저장할 데이터 변환
  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'createdAt': FieldValue.serverTimestamp(),
      'likes': likes, // ✅ Firestore에 likes 저장
    };
  }
}

// class QuestionModel {
//   final String id;
//   final String title;
//   final DateTime createdAt;

//   QuestionModel({
//     required this.id,
//     required this.title,
//     required this.createdAt,
//   });

//   // Firestore 데이터를 QuestionModel 객체로 변환
//   factory QuestionModel.fromFirestore(DocumentSnapshot doc) {
//     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//     return QuestionModel(
//       id: doc.id,
//       title: data['title'] ?? '제목 없음',
//       createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
//     );
//   }

//   // Firestore에 저장할 데이터 변환
//   Map<String, dynamic> toFirestore() {
//     return {
//       'title': title,
//       'createdAt': FieldValue.serverTimestamp(),
//     };
//   }
// }
