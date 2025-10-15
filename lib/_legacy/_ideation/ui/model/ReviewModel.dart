import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  final String id;
  final String reviewer;
  final int rating;
  final String content;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.reviewer,
    required this.rating,
    required this.content,
    required this.createdAt,
  });

  // Firestore 데이터를 ReviewModel 객체로 변환
  factory ReviewModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return ReviewModel(
      id: doc.id,
      reviewer: data['reviewer'] ?? '익명',
      rating: data['rating'] ?? 5,
      content: data['content'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // fromJson 메서드를 통해 ReviewModel 객체로 변환
  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'],
      reviewer: json['reviewer'],
      rating: json['rating'],
      content: json['content'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
