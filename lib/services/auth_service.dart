import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/user.dart';

class AuthService extends ChangeNotifier {
  final List<User> _users = [];
  User? _currentUser;
  final _uuid = const Uuid();

  User? get currentUser => _currentUser;

  bool register(String name, String email, String password) {
    if (_users.any((u) => u.email == email)) return false;
    final newUser = User(
      id: _uuid.v4(),
      name: name,
      email: email,
      password: password,
    );
    _users.add(newUser);
    notifyListeners();
    return true;
  }

  bool login(String email, String password) {
    final user = _users.firstWhere(
          (u) => u.email == email && u.password == password,
      orElse: () => User(id: '', name: '', email: '', password: ''),
    );
    if (user.id.isEmpty) return false;
    _currentUser = user;
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
