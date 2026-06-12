import '../core/network/api_service.dart';
import '../models/user_model.dart';
import '../repositories/user_repository.dart';
import 'base_controller.dart';

class HomeController extends BaseController {
  final UserRepository _userRepository;

  HomeController({UserRepository? userRepository})
      : _userRepository = userRepository ?? UserRepository(ApiService());

  List<UserModel> _users = [];
  List<UserModel> get users => List.unmodifiable(_users);

  Future<void> fetchUsers() async {
    setLoading(true);
    clearError();
    try {
      _users = await _userRepository.getUsers();
      notifyListeners();
    } catch (e) {
      setError('Failed to load users: $e');
    } finally {
      setLoading(false);
    }
  }

  void refresh() => fetchUsers();
}
