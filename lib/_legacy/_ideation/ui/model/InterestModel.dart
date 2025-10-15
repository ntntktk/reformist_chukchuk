class InterestModel {
  String id;
  String name;

  InterestModel({required this.id, required this.name});

  /// Firestore 문서를 `InterestModel` 객체로 변환
  factory InterestModel.fromFirestore(Map<String, dynamic> data, String id) {
    return InterestModel(
      id: id,
      name: data['name'] ?? '',
    );
  }

  /// `InterestModel` 객체를 Firestore에 저장할 수 있도록 변환
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
    };
  }
}
