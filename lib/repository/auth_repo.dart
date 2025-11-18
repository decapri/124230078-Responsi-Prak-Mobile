import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart'; // WAJIB agar listenable() muncul
import 'package:responsi_078/models/user.dart';

class UserRepository {
  final Box<User> _userBox = Hive.box<User>('users');

  ValueListenable<Box<User>> getBoxListenable() {
    return _userBox.listenable();
  }

  // REGISTER
  Future<void> addUser(String username, String password) async {
    final newUser = User(username: username, password: password);
    await _userBox.add(newUser);
  }

  // UPDATE PASSWORD
  Future<void> updateUserPassword(User user, String newPassword) async {
    user.password = newPassword;
    await user.save();
  }

  // GET USER BY USERNAME
  User? getUserByUsername(String username) {
    try {
      return _userBox.values.firstWhere((u) => u.username == username);
    } catch (e) {
      return null;
    }
  }
}
