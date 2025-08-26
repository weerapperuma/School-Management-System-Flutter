import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _error;
  bool _isAuthenticated = false;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _isAuthenticated;

  AuthProvider() {
    // Always start with no authentication to force login screen
    _currentUser = null;
    _isAuthenticated = false;
    _isLoading = false;
    _error = null;

    // Clear any stored authentication data on startup
    _clearStoredDataOnStartup();
  }

  Future<void> _clearStoredDataOnStartup() async {
    try {
      await ApiService.clearStoredData();
      print('AuthProvider - Cleared stored authentication data on startup');
    } catch (e) {
      print('AuthProvider - Error clearing stored data: $e');
    }
  }

  Future<void> _checkAuthStatus() async {
    try {
      final isAuth = await ApiService.isAuthenticated();
      if (isAuth) {
        final userData = await ApiService.getStoredUserData();
        if (userData != null) {
          _currentUser = User.fromMap(userData);
          _isAuthenticated = true;
          notifyListeners();
        }
      }
    } catch (e) {
      // If there's an error, clear stored data and show login
      await ApiService.clearStoredData();
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final data = await ApiService.login(email, password);
      _currentUser = User.fromMap(data['user']);
      _isAuthenticated = true;

      notifyListeners();
      return true;
    } catch (e) {
      print('AuthProvider - Login error: $e');
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    _isAuthenticated = false;

    // Clear stored data
    await ApiService.clearStoredData();

    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  bool hasPermission(String permission) {
    if (_currentUser == null) return false;

    switch (permission) {
      case 'admin':
        return _currentUser!.role == 'admin';
      case 'teacher':
        return _currentUser!.role == 'admin' || _currentUser!.role == 'teacher';
      case 'student':
        return _currentUser!.role == 'admin' ||
            _currentUser!.role == 'teacher' ||
            _currentUser!.role == 'student';
      default:
        return false;
    }
  }
}
