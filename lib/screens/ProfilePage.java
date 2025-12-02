import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../database/books.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import 'edit_profile_page.dart';
import 'track_order_page.dart'; // Import TrackOrderPage
import 'wishlist_page.dart'; // Import WishlistPage

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  List<Book> cartItems = [];
  String fullName = 'Mark Nwankwo';
  String email = 'marknwankwo@gmail.com';
  String phoneNumber = '090233890920';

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
                  backgroundImage: NetworkImage('https://example.com/profile.jpg'), // Replace with actual image URL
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
                  MaterialPageRoute(builder: (context) => TrackOrderPage()),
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
                // Navigate to Edit Shipping Address Page
              },
            ),
            ListTile(
              leading: Icon(Icons.payment),
              title: Text('Payment methods', style: GoogleFonts.poppins()),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Navigate to Payment Methods Page
              },
            ),
            Spacer(),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout', style: GoogleFonts.poppins()),
              onTap: () {
                // Handle logout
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