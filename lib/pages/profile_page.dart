import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart'; // Add for kIsWeb
import '../admin/pages/admin_login_page.dart';
import '../admin/pages/admin_user_list_page.dart';
import '../database/books.dart';
import '../screens/edit_shipping_address.dart';
import '../screens/payment_method_screen.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import '../screens/edit_profile_screen.dart';
import '../pages/wishlist_page.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  List<Book> cartItems = [];
  String fullName = '';
  String email = '';
  String phoneNumber = '';
  File? _profileImage;
  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _loadUserDetails();
    _loadProfileImage();
  }

  Future<void> _loadUserDetails() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('currentUser');
    if (userJson != null) {
      final user = jsonDecode(userJson);
      setState(() {
        fullName = user['name'];
        email = user['email'];
        phoneNumber = user['phoneNumber'];
      });
    }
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Account",
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: _profileImage != null
                      ? FileImage(_profileImage!)
                      : (_profileImageUrl != null ? NetworkImage(_profileImageUrl!) : null),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello $fullName',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      email,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.edit),
              title: Text('Edit Profile', style: GoogleFonts.poppins()),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditProfilePage(
                      fullName: fullName,
                      email: email,
                      phoneNumber: phoneNumber,
                    ),
                  ),
                );
                if (result != null) {
                  setState(() {
                    fullName = result['fullName'];
                    email = result['email'];
                    phoneNumber = result['phone'];
                    _profileImageUrl = result['profileImage'];
                    if (!kIsWeb && _profileImageUrl != null && !_profileImageUrl!.startsWith('http')) {
                      _profileImage = File(_profileImageUrl!);
                    }
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Details edited successfully')),
                  );
                }
              },
            ),
            ListTile(
              leading: Icon(Icons.local_shipping),
              title: Text('Track Orders', style: GoogleFonts.poppins()),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AdminUserListPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.favorite),
              title: Text('Wish list', style: GoogleFonts.poppins()),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => WishlistPage(cartItems: cartItems)),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.location_on),
              title: Text('Edit Shipping address', style: GoogleFonts.poppins()),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => EditShippingAddressPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.payment),
              title: Text('Payment methods', style: GoogleFonts.poppins()),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PaymentMethodsPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Admin', style: GoogleFonts.poppins()),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AdminLoginPage()),
                );
              },
            ),
            Spacer(),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout', style: GoogleFonts.poppins()),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: 4,
        cartItems: cartItems,
        orderedBooks: [],
      ),
    );
  }
}
