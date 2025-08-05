import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  // Mock user for development
  Map<String, dynamic>? _user;
  bool _isLoading = false;
  String? _errorMessage;
  
  Map<String, dynamic>? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;
  
  AuthProvider() {
    // Mock authentication state listener
    _checkSavedUser();
  }
  
  Future<void> _checkSavedUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedEmail = prefs.getString('user_email');
      if (savedEmail != null) {
        _user = {
          'email': savedEmail,
          'name': prefs.getString('user_name') ?? 'User',
          'uid': 'mock_user_id',
        };
        notifyListeners();
      }
    } catch (e) {
      print('Error checking saved user: $e');
    }
  }
  
  Future<bool> signIn(String email, String password) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      // Mock authentication - accept any email/password for demo
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      
      _user = {
        'email': email,
        'name': 'Demo User',
        'uid': 'mock_user_id',
      };
      
      // Save user preferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_email', email);
      await prefs.setString('user_name', 'Demo User');
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'An unexpected error occurred';
      notifyListeners();
      return false;
    }
  }
  
  Future<bool> signUp(String email, String password, String name, String phone) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      // Mock user creation
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      
      _user = {
        'email': email,
        'name': name,
        'phone': phone,
        'uid': 'mock_user_id',
      };
      
      // Save user preferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_email', email);
      await prefs.setString('user_name', name);
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'An unexpected error occurred';
      notifyListeners();
      return false;
    }
  }
  
  Future<void> signOut() async {
    try {
      _user = null;
      
      // Clear user preferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user_email');
      await prefs.remove('user_name');
      
      notifyListeners();
    } catch (e) {
      print('Error signing out: $e');
    }
  }
  
  Future<void> resetPassword(String email) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      // Mock password reset
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'An unexpected error occurred';
      notifyListeners();
    }
  }
  
  Future<void> updateProfile({String? name, String? phone}) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      if (_user != null) {
        final Map<String, dynamic> updates = {};
        
        if (name != null) {
          _user!['name'] = name;
          updates['name'] = name;
        }
        
        if (phone != null) {
          _user!['phone'] = phone;
          updates['phone'] = phone;
        }
        
        if (updates.isNotEmpty) {
          // Mock update in Firestore
          await Future.delayed(const Duration(seconds: 1));
        }
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Error updating profile';
      notifyListeners();
    }
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
  
  String _getErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found with this email';
      case 'wrong-password':
        return 'Wrong password';
      case 'email-already-in-use':
        return 'Email is already registered';
      case 'weak-password':
        return 'Password is too weak';
      case 'invalid-email':
        return 'Invalid email address';
      case 'user-disabled':
        return 'User account is disabled';
      case 'too-many-requests':
        return 'Too many failed attempts. Try again later';
      default:
        return 'Authentication failed';
    }
  }
} 