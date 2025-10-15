import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/_legacy/_ideation/ui/service/question.dart';
import '../model/QuestionModel.dart';
// import '../service/question_service.dart';

final questionProvider =
    StateNotifierProvider<QuestionNotifier, List<QuestionModel>>(
  (ref) => QuestionNotifier(),
);

class QuestionNotifier extends StateNotifier<List<QuestionModel>> {
  final QuestionFirebaseService _questionService = QuestionFirebaseService();

  QuestionNotifier() : super([]) {
    fetchQuestions();
  }

  /// ✅ Firestore에서 질문 리스트 가져오기
  Future<void> fetchQuestions() async {
    List<QuestionModel> questions = await _questionService.getQuestions();
    state = questions;
  }

  /// ✅ Firestore에 새로운 질문 추가
  Future<void> addQuestion(String title) async {
    await _questionService.addQuestion(title);
    fetchQuestions(); // 데이터 갱신
  }

  /// ✅ 새로고침 시 데이터 다시 불러오기
  Future<void> refreshQuestions() async {
    await fetchQuestions();
  }
}
