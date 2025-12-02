import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../database/author.dart';
import '../../database/books.dart';
import '../database/user_signup_details.dart';
import 'admin_author_page.dart';
import 'admin_books_page.dart';
import 'admin_user_list_page.dart';
import '../../pages/profile_page.dart';

class AdminDashboardPage extends StatefulWidget {
  @override
  _AdminDashboardPageState createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int totalUsers = 0;
  int totalBooks = 0;
  int totalAuthors = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    // Load total users
    List<Map<String, dynamic>> users = await UserSignupDetails.loadAllUserDetails();
    setState(() {
      totalUsers = users.length;
    });

    // Load total books
    setState(() {
      totalBooks = all_books.length;
    });

    // Load total authors
    setState(() {
      totalAuthors = authors.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard', style: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        )),
        automaticallyImplyLeading: false, // Remove the back button
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: Text('Total Users', style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                )),
                trailing: Text('$totalUsers', style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: Colors.deepPurpleAccent,
                )),
              ),
            ),
            Card(
              child: ListTile(
                title: Text('Total Books', style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                )),
                trailing: Text('$totalBooks', style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: Colors.deepPurpleAccent,
                )),
              ),
            ),
            Card(
              child: ListTile(
                title: Text('Total Authors', style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                )),
                trailing: Text('$totalAuthors', style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: Colors.deepPurpleAccent,
                )),
              ),
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.person, color: Colors.deepPurpleAccent),
              title: Text('User Management', style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              )),
              trailing: Icon(Icons.arrow_forward, color: Colors.deepPurpleAccent),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AdminUserListPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.perm_contact_cal_sharp, color: Colors.deepPurpleAccent),
              title: Text('Author Management', style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              )),
              trailing: Icon(Icons.arrow_forward, color: Colors.deepPurpleAccent),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AdminAuthorPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.book, color: Colors.deepPurpleAccent),
              title: Text('Book Management', style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              )),
              trailing: Icon(Icons.arrow_forward, color: Colors.deepPurpleAccent),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AdminBooksPage()),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage()),
                );
              },
              child: Text('Go to Profile Page', style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              )),
            ),
          ],
        ),
      ),
    );
  }
}
