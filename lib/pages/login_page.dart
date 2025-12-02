import 'dart:convert';

import 'package:e_book_store_application/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:e_book_store_application/pages/signup_page.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../widgets/button_widget.dart';
import '../widgets/input_field_widget.dart'; // Ensure this import is correct
import '../widgets/social_login_button_widget.dart';
import 'book_catalog.dart';
import 'forgot_password_page.dart';
import 'package:e_book_store_application/admin/database/user_signup_details.dart'; // Import user_signup_details
import 'package:shared_preferences/shared_preferences.dart'; // Import SharedPreferences

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController(); // Define controller for password input
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<void> _authenticateUser(BuildContext context) async {
    final email = _emailController.text;
    final password = _passwordController.text;

    final user = await UserSignupDetails.loadUserByEmailAndPassword(email, password);
    if (user != null) {
      // Save the authenticated user's details locally
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('currentUser', jsonEncode(user));

      // User authenticated successfully
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => BookCatalog()),
      );
    } else {
      // Show error message if authentication fails
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('User details do not exist, please check details.'),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        automaticallyImplyLeading: false, // Remove the back button
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Log In!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Welcome, we are happy to have you back.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  // Regular expression to validate email suffixes
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              buildInputField('Password', Icons.lock, isPassword: true, controller: _passwordController), // Use the controller
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ForgotPasswordPage()),
                    );
                  },
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              ButtonWidget(
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    _authenticateUser(context); // Authenticate user
                  }
                },
                text: 'Login',
              ),
              SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpPage()),
                  );
                },
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                        children: [
                          TextSpan(
                            text: 'Sign Up',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
