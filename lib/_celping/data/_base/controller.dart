import 'package:get/get.dart';
import 'package:lms_app/_celping/data/_base/repository.dart';
// import 'base_repository.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class BaseController<TState> extends StateNotifier<TState> {
  BaseController(TState initialState) : super(initialState);

  // 상태 업데이트 메서드
  void setState(TState newState) {
    state = newState;
  }

  // 공통으로 사용할 에러 처리
  void handleError(Object error) {
    print('Error: $error');
    // 에러 상태를 업데이트하거나 로깅 추가 가능
  }
}

// class BaseController extends GetxController {
//   final BaseRepository repository;

//   BaseController(this.repository);

//   final _isLoading = false.obs;
//   bool get isLoading => _isLoading.value;

//   Future<void> fetchData(String endpoint,
//       {Map<String, dynamic>? params}) async {
//     _isLoading.value = true;
//     try {
//       final data = await repository.fetchData(endpoint, params: params);
//       print('Fetched data: $data');
//     } catch (e) {
//       print('Error: $e');
//     } finally {
//       _isLoading.value = false;
//     }
//   }

//   Future<void> createData(String endpoint, dynamic data) async {
//     _isLoading.value = true;
//     try {
//       final result = await repository.createData(endpoint, data);
//       print('Created data: $result');
//     } catch (e) {
//       print('Error: $e');
//     } finally {
//       _isLoading.value = false;
//     }
//   }

//   // Similar methods for updateData and deleteData can be added.
// }
