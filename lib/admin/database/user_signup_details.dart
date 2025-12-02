import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class UserSignupDetails {
  static Future<void> saveUserDetails(String name, String email, String phoneNumber, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final userDetails = {
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'password': password,
    };

    final List<String>? usersJson = prefs.getStringList('users');
    List<Map<String, dynamic>> users = usersJson != null
        ? usersJson.map((user) => jsonDecode(user) as Map<String, dynamic>).toList()
        : [];

    users.add(userDetails);
    await prefs.setStringList('users', users.map((user) => jsonEncode(user)).toList());
  }

  static Future<List<Map<String, dynamic>>> loadAllUserDetails() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? usersJson = prefs.getStringList('users');
    if (usersJson != null) {
      return usersJson.map((user) => jsonDecode(user) as Map<String, dynamic>).toList();
    }
    return [];
  }

  static Future<Map<String, dynamic>?> loadUserByEmailAndPassword(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? usersJson = prefs.getStringList('users');
    if (usersJson != null) {
      List<Map<String, dynamic>> users = usersJson.map((user) => jsonDecode(user) as Map<String, dynamic>).toList();
      for (var user in users) {
        if (user['email'] == email && user['password'] == password) {
          return user;
        }
      }
    }
    return null;
  }

  static Future<Map<String, dynamic>?> loadUserByNameEmailPhone(String name, String email, String phoneNumber) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? usersJson = prefs.getStringList('users');
    if (usersJson != null) {
      List<Map<String, dynamic>> users = usersJson.map((user) => jsonDecode(user) as Map<String, dynamic>).toList();
      for (var user in users) {
        if (user['name'] == name && user['email'] == email && user['phoneNumber'] == phoneNumber) {
          return user;
        }
      }
    }
    return null;
  }

  static Future<void> updateUserDetails(int index, String name, String email, String phoneNumber, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? usersJson = prefs.getStringList('users');
    if (usersJson != null) {
      List<Map<String, dynamic>> users = usersJson.map((user) => jsonDecode(user) as Map<String, dynamic>).toList();
      users[index] = {
        'name': name,
        'email': email,
        'phoneNumber': phoneNumber,
        'password': password,
      };
      await prefs.setStringList('users', users.map((user) => jsonEncode(user)).toList());
    }
  }

  static Future<void> deleteUserDetails(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? usersJson = prefs.getStringList('users');
    if (usersJson != null) {
      List<Map<String, dynamic>> users = usersJson.map((user) => jsonDecode(user) as Map<String, dynamic>).toList();
      users.removeAt(index);
      await prefs.setStringList('users', users.map((user) => jsonEncode(user)).toList());
    }
  }
}
