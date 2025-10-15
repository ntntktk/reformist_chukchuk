// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_legacy/_ideation/coffeechat/data/repo/question_repository.dart';
// // import 'question_repository.dart';

// class QuestionNotifier extends StateNotifier<List<String>> {
//   final QuestionRepository _repository;
//   int _page = 1;
//   bool _isLoading = false;

//   QuestionNotifier(this._repository) : super([]) {
//     fetchInitialQuestions();
//   }

//   // 초기 데이터 로딩
//   Future<void> fetchInitialQuestions() async {
//     _page = 1;
//     state = await _repository.fetchQuestions(page: _page);
//   }

//   // 추가 데이터 로딩 (무한 스크롤)
//   Future<void> fetchMoreQuestions() async {
//     if (_isLoading) return;
//     _isLoading = true;
//     _page++;

//     List<String> newQuestions = await _repository.fetchQuestions(page: _page);
//     state = [...state, ...newQuestions];

//     _isLoading = false;
//   }

//   // 새로고침 (Pull to Refresh)
//   Future<void> refreshQuestions() async {
//     _page = 1;
//     state = await _repository.fetchQuestions(page: _page);
//   }
// }

// // Riverpod Provider
// final questionProvider = StateNotifierProvider<QuestionNotifier, List<String>>(
//   (ref) => QuestionNotifier(QuestionRepository()),
// );
