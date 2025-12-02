class AdminLoginDetails {
  static const String _adminEmail = 'admin@gmail.com';
  static const String _adminPassword = 'admin';

  static Future<bool> isValidAdmin(String email, String password) async {
    return email == _adminEmail && password == _adminPassword;
  }
}
