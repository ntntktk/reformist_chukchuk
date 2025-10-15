// // import 'base_service.dart';
// import 'package:lms_app/_data/base/service.dart';

// import 'user_repository.dart';

// class UserService extends BaseService<UserRepository> {
//   UserService(super.repository);

//   Future<List<dynamic>> getAllUsers() async {
//     try {
//       return await repository.fetchUsers();
//     } catch (e) {
//       throw Exception('Failed to fetch users: $e');
//     }
//   }

//   Future<dynamic> addUser(Map<String, dynamic> userData) async {
//     try {
//       return await repository.createUser(userData);
//     } catch (e) {
//       throw Exception('Failed to add user: $e');
//     }
//   }
// }
