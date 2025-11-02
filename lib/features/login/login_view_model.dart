import 'package:flutter/foundation.dart';

enum LoginState { initial, loading, success, error }

class LoginProvider extends ChangeNotifier {
  LoginState _state = LoginState.initial;
  String? _errorMessage;

  LoginState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == LoginState.loading;

  Future<void> loginWithEmail(String email, String password) async {
    _state = LoginState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implement actual login logic with Firebase/API
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call

      // Mock validation
      if (email.isEmpty || password.isEmpty) {
        throw Exception('Email and password are required');
      }

      _state = LoginState.success;
      notifyListeners();
    } catch (e) {
      _state = LoginState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> loginWithGoogle() async {
    _state = LoginState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implement Google Sign In
      await Future.delayed(const Duration(seconds: 2));

      _state = LoginState.success;
      notifyListeners();
    } catch (e) {
      _state = LoginState.error;
      _errorMessage = 'Google sign in failed: ${e.toString()}';
      notifyListeners();
    }
  }

  Future<void> loginWithApple() async {
    _state = LoginState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implement Apple Sign In
      await Future.delayed(const Duration(seconds: 2));

      _state = LoginState.success;
      notifyListeners();
    } catch (e) {
      _state = LoginState.error;
      _errorMessage = 'Apple sign in failed: ${e.toString()}';
      notifyListeners();
    }
  }

  void resetState() {
    _state = LoginState.initial;
    _errorMessage = null;
    notifyListeners();
  }
}