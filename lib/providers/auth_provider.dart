import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  List<User> _registeredUsers = [];

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;
  List<User> get registeredUsers => _registeredUsers;

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Load registered users first
    await _loadRegisteredUsers();

    // Check admin credentials
    if (email == 'admin@gmail.com' && password == 'admin123') {
      _currentUser = User(
        id: 'admin_1',
        username: 'admin',
        email: 'admin@gmail.com',
        password: 'admin123',
        role: UserRole.admin,
        createdAt: DateTime(2024, 1, 1),
      );
    } else {
      // Check registered users
      final user = _registeredUsers.firstWhere(
        (user) => user.email == email && user.password == password,
        orElse: () => throw Exception('Invalid credentials'),
      );
      
      _currentUser = user;
    }

    // Save user to shared preferences
    await _saveUserToPrefs();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> register(String username, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Load existing users
    await _loadRegisteredUsers();

    // Check if email already exists
    if (_registeredUsers.any((user) => user.email == email)) {
      _isLoading = false;
      notifyListeners();
      throw Exception('Email already registered');
    }

    // Check if username already exists
    if (_registeredUsers.any((user) => user.username == username)) {
      _isLoading = false;
      notifyListeners();
      throw Exception('Username already taken');
    }

    // Create new user
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      email: email,
      password: password,
      role: UserRole.user,
      createdAt: DateTime.now(),
    );

    // Add to registered users
    _registeredUsers.add(newUser);
    await _saveRegisteredUsers();

    _isLoading = false;
    notifyListeners();
  }


  Future<void> logout() async {
    _currentUser = null;
    await _clearUserFromPrefs();
    notifyListeners();
  }

  Future<void> loadUserFromPrefs() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('current_user');
      
      if (userJson != null && userJson.isNotEmpty) {
        final userMap = json.decode(userJson);
        _currentUser = User.fromJson(userMap);
      } else {
        _currentUser = null;
      }
    } catch (e) {
      // Handle error silently and reset user
      _currentUser = null;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _loadRegisteredUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getString('registered_users');
      
      if (usersJson != null) {
        final List<dynamic> usersList = json.decode(usersJson);
        _registeredUsers = usersList.map((userMap) => User.fromJson(userMap)).toList();
      }
    } catch (e) {
      // Handle error silently
    }
  }

  Future<void> _saveRegisteredUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = json.encode(_registeredUsers.map((user) => user.toJson()).toList());
    await prefs.setString('registered_users', usersJson);
  }

  // User Management Methods
  Future<void> deleteUser(String userId) async {
    _registeredUsers.removeWhere((user) => user.id == userId);
    await _saveRegisteredUsers();
    notifyListeners();
  }

  Future<void> updateUserRole(String userId, UserRole newRole) async {
    final userIndex = _registeredUsers.indexWhere((user) => user.id == userId);
    if (userIndex != -1) {
      final user = _registeredUsers[userIndex];
      _registeredUsers[userIndex] = User(
        id: user.id,
        username: user.username,
        email: user.email,
        password: user.password,
        role: newRole,
        createdAt: user.createdAt,
      );
      await _saveRegisteredUsers();
      notifyListeners();
    }
  }

  User? getUserById(String userId) {
    try {
      return _registeredUsers.firstWhere((user) => user.id == userId);
    } catch (e) {
      return null;
    }
  }

  List<User> getUsersByRole(UserRole role) {
    return _registeredUsers.where((user) => user.role == role).toList();
  }

  int getTotalUsers() {
    return _registeredUsers.length;
  }

  int getUsersCountByRole(UserRole role) {
    return _registeredUsers.where((user) => user.role == role).length;
  }

  Future<void> _saveUserToPrefs() async {
    if (_currentUser != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user', json.encode(_currentUser!.toJson()));
    }
  }

  Future<void> _clearUserFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_user');
  }
}
