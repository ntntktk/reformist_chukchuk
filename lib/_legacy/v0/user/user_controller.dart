// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lms_app/_data/base/controller.dart';
// import 'package:lms_app/_providers/user_providers.dart';
// // import 'base_controller.dart';
// import 'user_service.dart';

// // User 상태 정의
// abstract class UserState {}

// class UserLoading extends UserState {}

// class UserLoaded extends UserState {
//   final List<dynamic> users;

//   UserLoaded(this.users);
// }

// class UserError extends UserState {
//   final String message;

//   UserError(this.message);
// }

// // User Controller
// final userControllerProvider =
//     StateNotifierProvider<UserController, UserState>((ref) {
//   final userService = ref.watch(userServiceProvider);
//   return UserController(userService);
// });

// class UserController extends BaseController<UserState> {
//   final UserService _userService;

//   UserController(this._userService) : super(UserLoading());

//   Future<void> loadUsers() async {
//     setState(UserLoading());
//     try {
//       final users = await _userService.getAllUsers();
//       setState(UserLoaded(users));
//     } catch (e) {
//       handleError(e);
//       setState(UserError('Failed to load users'));
//     }
//   }

//   Future<void> addUser(Map<String, dynamic> userData) async {
//     try {
//       await _userService.addUser(userData);
//       await loadUsers(); // 사용자 목록 새로고침
//     } catch (e) {
//       handleError(e);
//       setState(UserError('Failed to add user'));
//     }
//   }
// }
