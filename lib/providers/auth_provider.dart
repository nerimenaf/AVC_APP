import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/database_service.dart';

class AuthProvider extends ChangeNotifier {
  User? currentUser;

  bool get isLoggedIn => currentUser != null;

  Future<bool> register(String name, String email, String password) async {
    final db = await DatabaseService.database;

    try {
      await db.insert(
        'users',
        User(name: name, email: email, password: password).toMap(),
      );
      return true;
    } catch (e) {
      return false; // email already exists
    }
  }

  Future<bool> login(String email, String password) async {
    final db = await DatabaseService.database;

    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      currentUser = User.fromMap(result.first);
      notifyListeners();
      return true;
    }

    return false;
  }

  void logout() {
    currentUser = null;
    notifyListeners();
  }
}
