import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_model.dart';
import '../services/auth_service.dart';

enum AuthStatus { initial, authenticated, unauthenticated, loading }

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  AuthStatus _status = AuthStatus.initial;
  UserModel? _user;
  String? _errorMessage;
  bool _isLoading = false;

  AuthStatus get status => _status;
  UserModel? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  AuthProvider() {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();

    try {
      final isAuth = await _authService.isAuthenticated();
      
      if (isAuth) {
        // Try to get stored user data first
        final prefs = await SharedPreferences.getInstance();
        final userData = prefs.getString('user_data');
        
        if (userData != null) {
          _user = UserModel.fromJson(json.decode(userData));
          _status = AuthStatus.authenticated;
        } else {
          // Fetch from server
          final user = await _authService.getUserDetails();
          if (user != null) {
            _user = user;
            _status = AuthStatus.authenticated;
            // Cache user data
            await prefs.setString('user_data', json.encode(user.toJson()));
          } else {
            _status = AuthStatus.unauthenticated;
          }
        }
      } else {
        _status = AuthStatus.unauthenticated;
      }
    } catch (e) {
      _status = AuthStatus.unauthenticated;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _authService.register(name, email, password);
      
      _isLoading = false;
      
      if (result['success'] == true) {
        notifyListeners();
        return true;
      } else {
        _errorMessage = result['message'];
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Registration failed. Please try again.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> verifyEmail({
    required String email,
    required String otp,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _authService.verifyEmail(email, otp);
      
      _isLoading = false;
      
      if (result['success'] == true) {
        notifyListeners();
        return true;
      } else {
        _errorMessage = result['message'];
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Verification failed. Please try again.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _authService.login(email, password);
      
      if (result['success'] == true) {
        // Fetch user details
        final user = await _authService.getUserDetails();
        
        if (user != null) {
          _user = user;
          _status = AuthStatus.authenticated;
          
          // Cache user data
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('user_data', json.encode(user.toJson()));
        }
        
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        _errorMessage = result['message'];
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Login failed. Please try again.';
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _authService.logout();
    } catch (e) {
      // Continue even if logout fails
    }

    // Clear local data
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_data');
    
    _user = null;
    _status = AuthStatus.unauthenticated;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshUser() async {
    try {
      final user = await _authService.getUserDetails();
      if (user != null) {
        _user = user;
        
        // Update cache
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_data', json.encode(user.toJson()));
        
        notifyListeners();
      }
    } catch (e) {
      // Silent fail
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

