import '../core/network/api_service.dart';
import '../models/user_model.dart';
import 'base_repository.dart';

class UserRepository extends BaseRepository {
  final ApiService _apiService;

  const UserRepository(this._apiService);

  Future<List<UserModel>> getUsers() async {
    final response = await _apiService.get('/users');
    final List list = response['data'] as List? ?? [];
    return list.map((e) => UserModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<UserModel> getUserById(int id) async {
    final response = await _apiService.get('/users/$id');
    return UserModel.fromJson(response['data'] as Map<String, dynamic>);
  }
}
