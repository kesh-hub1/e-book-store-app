import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../database/user_signup_details.dart'; // Ensure this import is correct

class AdminUserListPage extends StatefulWidget {
  @override
  _AdminUserListPageState createState() => _AdminUserListPageState();
}

class _AdminUserListPageState extends State<AdminUserListPage> {
  List<Map<String, dynamic>> userDetails = [];

  @override
  void initState() {
    super.initState();
    _loadUserDetails();
  }

  Future<void> _loadUserDetails() async {
    List<Map<String, dynamic>> users = await UserSignupDetails.loadAllUserDetails();
    setState(() {
      userDetails = users;
    });
  }

  void _editUser(int index) {
    final user = userDetails[index];
    final TextEditingController nameController = TextEditingController(text: user['name']);
    final TextEditingController emailController = TextEditingController(text: user['email']);
    final TextEditingController phoneController = TextEditingController(text: user['phoneNumber']);
    final TextEditingController passwordController = TextEditingController(text: user['password']);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit User', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildInputField('Name', Icons.person, controller: nameController),
              buildInputField('Email', Icons.email, controller: emailController),
              buildInputField('Phone Number', Icons.phone, controller: phoneController),
              buildInputField('Password', Icons.lock, isPassword: true, controller: passwordController),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () async {
                await UserSignupDetails.updateUserDetails(
                  index,
                  nameController.text,
                  emailController.text,
                  phoneController.text,
                  passwordController.text,
                );
                Navigator.of(context).pop();
                _loadUserDetails(); // Refresh the user list
              },
              child: Text('Save', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  void _deleteUser(int index) async {
    await UserSignupDetails.deleteUserDetails(index);
    _loadUserDetails(); // Refresh the user list
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User List', style: GoogleFonts.poppins(
          color: Colors.deepPurpleAccent,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        )),
      ),
      body: userDetails.isEmpty
          ? Center(
        child: Text(
          'No users signed up yet!',
          style: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : ListView.builder(
        itemCount: userDetails.length,
        itemBuilder: (context, index) {
          final user = userDetails[index];
          return ListTile(
            title: Text(user['name'], style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            )),
            subtitle: Text('Email: ${user['email']} \nPhone Number: ${user['phoneNumber']}', style: GoogleFonts.poppins(
              color: Colors.grey,
              fontSize: 14,
            )),
            onTap: () {}, // You can handle user click if needed
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Password: ${user['password']}', style: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontSize: 14,
                )),
                SizedBox(width: 30,),
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.deepPurpleAccent),
                  onPressed: () => _editUser(index),
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.deepPurpleAccent),
                  onPressed: () => _deleteUser(index),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

Widget buildInputField(String hintText, IconData icon, {bool isPassword = false, required TextEditingController controller}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
