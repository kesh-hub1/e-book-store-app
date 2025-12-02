import 'package:flutter/material.dart';
import 'package:e_book_store_application/admin/pages/admin_dashboard_page.dart';
import 'package:e_book_store_application/admin/database/admin_login_details.dart'; // Import admin_login_details
import '../../pages/signup_page.dart';
import '../../widgets/button_widget.dart';
import '../../widgets/input_field_widget.dart'; // Ensure this import is correct
import '../../pages/profile_page.dart'; // Import ProfilePage

class AdminLoginPage extends StatelessWidget {
  AdminLoginPage({super.key});

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController(); // Define controller for password input
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<void> _authenticateUser(BuildContext context) async {
    final email = _emailController.text;
    final password = _passwordController.text;

    final isValidAdmin = await AdminLoginDetails.isValidAdmin(email, password);
    if (isValidAdmin) {
      // Admin authenticated successfully
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AdminDashboardPage()),
      );
    } else {
      // Show error message if authentication fails
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Admin details do not exist, please check details.'),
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
                'Welcome admin, input your Login details',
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
              ButtonWidget(
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    _authenticateUser(context); // Authenticate user
                  }
                },
                text: 'Login',
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
