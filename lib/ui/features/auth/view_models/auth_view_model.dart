import 'package:flutter/foundation.dart';

import '../../../../core/auth/rbac.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../data/models/user_model.dart';
import '../../../../data/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel({required this._authRepository});

  final AuthRepository _authRepository;

  UserModel? _user;
  UserModel? get user => _user;

  bool _isInitializing = true;
  bool get isInitializing => _isInitializing;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool get isAuthenticated => _user != null;

  RbacEvaluator get rbac => RbacEvaluator(
    roles: _user?.roles ?? const [],
    permissions: _user?.permissions ?? const [],
  );

  Future<void> restoreSession() async {
    _isInitializing = true;
    notifyListeners();

    try {
      _user = await _authRepository.restoreSession();
    } finally {
      _isInitializing = false;
      notifyListeners();
    }
  }

  Future<bool> login({
    required String login,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _authRepository.login(login: login, password: password);
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _authRepository.logout();
    } finally {
      _user = null;
      _errorMessage = null;
      _isLoading = false;
      notifyListeners();
    }
  }

  void handleUnauthorized() {
    if (_user == null) {
      return;
    }
    _user = null;
    _errorMessage = 'Sesi login telah berakhir. Silakan masuk kembali.';
    notifyListeners();
  }
}
