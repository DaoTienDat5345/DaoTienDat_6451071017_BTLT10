import 'dart:convert';
import '../models/user_model.dart';
import '../services/user_api_service.dart';

class UserRepository {
  final UserApiService apiService = UserApiService();

  Future<List<UserModel>> fetchUsers() async {
    final response = await apiService.getUsers();

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      if (decoded is! List) {
        throw Exception('Unexpected response format for users list.');
      }

      return decoded.map<UserModel>((item) {
        if (item is Map<String, dynamic>) {
          return UserModel.fromJson(item);
        }

        if (item is Map) {
          return UserModel.fromJson(Map<String, dynamic>.from(item));
        }

        throw Exception('Unexpected user item format.');
      }).toList();
    } else {
      throw Exception(
        'Failed to load users. Status code: ${response.statusCode}',
      );
    }
  }


  Future<void> addUser(UserModel user) async {
    await apiService.createUser(user.toJson());
  }

  Future<void> editUserPut(UserModel user) async {
    if (user.id == null) {
      throw Exception('User id is required for updating.');
    }

    await apiService.updateUserPut(user.id!, user.toJson());
  }

  Future<void> editUserPatch({
    required String id,
    required Map<String, dynamic> body,
  }) async {
    await apiService.patchUser(id, body);
  }

  Future<void> removeUser(String id) async {
    await apiService.deleteUser(id);
  }

}
