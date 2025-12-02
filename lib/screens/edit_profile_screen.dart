import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io' if (dart.library.html) 'dart:html' as html;
import 'dart:html' as html;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart'; // For kIsWeb
import 'dart:convert';

class EditProfilePage extends StatefulWidget {
  final String fullName;
  final String email;
  final String phoneNumber;

  const EditProfilePage({
    super.key,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
  });

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _passwordController;

  File? _profileImage;
  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController(text: widget.fullName);
    _emailController = TextEditingController(text: widget.email);
    _phoneController = TextEditingController(text: widget.phoneNumber);
    _passwordController = TextEditingController();
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {
    final prefs = await SharedPreferences.getInstance();
    final String? imagePath = prefs.getString('profileImage');
    if (imagePath != null && imagePath.isNotEmpty) {
      setState(() {
        _profileImageUrl = imagePath;
        if (!kIsWeb && !imagePath.startsWith('http')) {
          _profileImage = File(imagePath);
        }
      });
    }
  }

  Future<void> _saveProfileImage(String path) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('profileImage', path);
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (kIsWeb) {
        // Web-specific code
        final bytes = await image.readAsBytes();
        final blob = html.Blob([bytes]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        setState(() {
          _profileImageUrl = url;
        });
      } else {
        // Mobile-specific code
        setState(() {
          _profileImage = File(image.path);
          _profileImageUrl = image.path;
        });
      }
      _saveProfileImage(_profileImageUrl!);
    }
  }

  Future<void> _saveProfileDetails() async {
    final prefs = await SharedPreferences.getInstance();
    final currentUserJson = prefs.getString('currentUser');
    String password = '';

    if (currentUserJson != null) {
      final currentUser = jsonDecode(currentUserJson);
      password = currentUser['password'];
    }

    final userDetails = {
      'name': _fullNameController.text,
      'email': _emailController.text,
      'phoneNumber': _phoneController.text,
      'password': _passwordController.text.isNotEmpty ? _passwordController.text : password,
      'profileImage': _profileImageUrl,
    };

    // Retrieve existing users
    final List<String>? usersJson = prefs.getStringList('users');
    List<Map<String, dynamic>> users = usersJson != null
        ? usersJson.map((user) => jsonDecode(user) as Map<String, dynamic>).toList()
        : [];

    // Find the current user index
    if (currentUserJson != null) {
      final currentUser = jsonDecode(currentUserJson);
      final int userIndex = users.indexWhere((user) => user['email'] == currentUser['email']);
      if (userIndex != -1) {
        users[userIndex] = userDetails;

        await prefs.setStringList('users', users.map((user) => jsonEncode(user)).toList());
        await prefs.setString('currentUser', jsonEncode(userDetails));

        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Profile updated successfully.'),
        ));
      }
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Profile', style: GoogleFonts.poppins()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 40,
                backgroundImage: _profileImage != null
                    ? FileImage(_profileImage!)
                    : (_profileImageUrl != null
                    ? NetworkImage(_profileImageUrl!)
                    : null),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Icon(
                    Icons.camera_alt,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: _fullNameController,
              decoration: InputDecoration(
                labelText: 'Full Name',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email Address',
                prefixIcon: Icon(Icons.email),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                  return 'Please enter a valid email address';
                }
                return null;
              },
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _phoneController,
              decoration: InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock),
              ),
              obscureText: true,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                await _saveProfileDetails();
                Navigator.pop(
                  context,
                  {
                    'fullName': _fullNameController.text,
                    'email': _emailController.text,
                    'phone': _phoneController.text,
                    'profileImage': _profileImageUrl,
                  },
                );
              },
              child: Text('Save Changes', style: GoogleFonts.poppins()),
            ),
          ],
        ),
      ),
    );
  }
}
