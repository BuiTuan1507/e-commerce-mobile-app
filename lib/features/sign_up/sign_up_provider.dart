import 'package:flutter/foundation.dart';

enum SignupState { initial, loading, success, error }

class SignupProvider extends ChangeNotifier {
  SignupState _state = SignupState.initial;
  String? _errorMessage;

  SignupState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == SignupState.loading;

  Future<void> signupWithEmail({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
    required bool agreedToTerms,
  }) async {
    _state = SignupState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Validation
      if (username.isEmpty) {
        throw Exception('Username is required');
      }
      if (email.isEmpty || !email.contains('@')) {
        throw Exception('Please enter a valid email');
      }
      if (password.isEmpty || password.length < 6) {
        throw Exception('Password must be at least 6 characters');
      }
      if (password != confirmPassword) {
        throw Exception('Passwords do not match');
      }
      if (!agreedToTerms) {
        throw Exception('Please agree to Terms & Conditions');
      }

      // TODO: Implement actual signup logic with Firebase/API
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call

      _state = SignupState.success;
      notifyListeners();
    } catch (e) {
      _state = SignupState.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
    }
  }

  Future<void> signupWithGoogle() async {
    _state = SignupState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implement Google Sign In
      await Future.delayed(const Duration(seconds: 2));

      _state = SignupState.success;
      notifyListeners();
    } catch (e) {
      _state = SignupState.error;
      _errorMessage = 'Google sign up failed: ${e.toString()}';
      notifyListeners();
    }
  }

  Future<void> signupWithApple() async {
    _state = SignupState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // TODO: Implement Apple Sign In
      await Future.delayed(const Duration(seconds: 2));

      _state = SignupState.success;
      notifyListeners();
    } catch (e) {
      _state = SignupState.error;
      _errorMessage = 'Apple sign up failed: ${e.toString()}';
      notifyListeners();
    }
  }

  void resetState() {
    _state = SignupState.initial;
    _errorMessage = null;
    notifyListeners();
  }
}