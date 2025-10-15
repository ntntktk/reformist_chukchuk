import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

/// 📌 유저 컬렉션 참조
final CollectionReference usersCollection =
    FirebaseFirestore.instance.collection('users');

/// 📌 관심사 컬렉션 참조
final CollectionReference interestsCollection =
    FirebaseFirestore.instance.collection('interests');

/// 📌 설정 컬렉션 참조
final CollectionReference settingsCollection =
    FirebaseFirestore.instance.collection('settings');

final CollectionReference questionCollection =
    FirebaseFirestore.instance.collection('questions');

final CollectionReference expertCollection =
    FirebaseFirestore.instance.collection('experts');

final CollectionReference commentsCollection =
    FirebaseFirestore.instance.collection('comments');

final CollectionReference reviewCollection =
    FirebaseFirestore.instance.collection('reviews');

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// ✅ [CREATE] 문서 추가 (일반적인 데이터 삽입)
  Future<void> addDocument(
      {required String collection, required Map<String, dynamic> data}) async {
    try {
      await _firestore.collection(collection).add(data);
      debugPrint("🔥 Document added to $collection successfully!");
    } catch (e) {
      debugPrint("❌ Error adding document: $e");
    }
  }

  /// ✅ [READ] 문서 읽기 (단일 문서)
  Future<DocumentSnapshot?> getDocumentById(
      {required String collection, required String docId}) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection(collection).doc(docId).get();
      return doc.exists ? doc : null;
    } catch (e) {
      debugPrint("❌ Error fetching document: $e");
      return null;
    }
  }

  /// ✅ [READ] 전체 문서 가져오기
  Future<List<Map<String, dynamic>>> getAllDocuments(
      {required String collection}) async {
    try {
      QuerySnapshot querySnapshot =
          await _firestore.collection(collection).get();
      return querySnapshot.docs
          .map((doc) => {'id': doc.id, ...doc.data() as Map<String, dynamic>})
          .toList();
    } catch (e) {
      debugPrint("❌ Error fetching all documents: $e");
      return [];
    }
  }

  /// ✅ [UPDATE] 문서 업데이트
  Future<void> updateDocument(
      {required String collection,
      required String docId,
      required Map<String, dynamic> data}) async {
    try {
      await _firestore.collection(collection).doc(docId).update(data);
      debugPrint("✅ Document $docId updated in $collection successfully!");
    } catch (e) {
      debugPrint("❌ Error updating document: $e");
    }
  }

  /// ✅ [DELETE] 문서 삭제
  Future<void> deleteDocument(
      {required String collection, required String docId}) async {
    try {
      await _firestore.collection(collection).doc(docId).delete();
      debugPrint("🗑️ Document $docId deleted from $collection successfully!");
    } catch (e) {
      debugPrint("❌ Error deleting document: $e");
    }
  }
}
