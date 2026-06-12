import '../core/storage/local_storage.dart';
import '../core/constants/app_constants.dart';
import 'base_controller.dart';

class AuthController extends BaseController {
  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> login(String email, String password) async {
    setLoading(true);
    clearError();
    try {
      await Future.delayed(const Duration(seconds: 1)); // Replace with real API
      await LocalStorage.setString(AppConstants.tokenKey, 'mock_token');
      _isAuthenticated = true;
      notifyListeners();
    } catch (e) {
      setError('Login failed: $e');
    } finally {
      setLoading(false);
    }
  }

  Future<void> logout() async {
    await LocalStorage.remove(AppConstants.tokenKey);
    _isAuthenticated = false;
    notifyListeners();
  }

  Future<void> checkAuth() async {
    final token = LocalStorage.getString(AppConstants.tokenKey);
    _isAuthenticated = token != null && token.isNotEmpty;
    notifyListeners();
  }
}
