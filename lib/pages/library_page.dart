import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert'; // Import json encoding/decoding
import '../database/books.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import 'books_page.dart'; // Import the BooksPage

class LibraryPage extends StatefulWidget {
  final List<Book> cartItems;
  final List<Book> orderedBooks; // Add this line

  const LibraryPage({Key? key, required this.cartItems, required this.orderedBooks}) : super(key: key); // Add this line

  @override
  _LibraryPageState createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  List<Book> orderedBooks = [];

  @override
  void initState() {
    super.initState();
    loadOrderedBooks();
  }

  Future<void> loadOrderedBooks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? orderedBooksJson = prefs.getStringList('orderedBooks');
    if (orderedBooksJson != null) {
      setState(() {
        orderedBooks = orderedBooksJson.map((json) => Book.fromJson(jsonDecode(json))).toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Library', style: GoogleFonts.poppins(
          color: Colors.deepPurpleAccent,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        )),
      ),
      body: orderedBooks.isEmpty
          ? Center(
        child: Text(
          'Try ordering some books!',
          style: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : ListView.builder(
        itemCount: orderedBooks.length,
        itemBuilder: (context, index) {
          final book = orderedBooks[index];
          return ListTile(
            leading: Image.asset(
              book.imageUrl,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(book.title, style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            )),
            subtitle: Text(book.author, style: GoogleFonts.poppins(
              color: Colors.grey,
              fontSize: 14,
            )),
            onTap: () {
              Get.to(() => BooksPage(book: book, cartItems: widget.cartItems));
            },
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: 2,
        cartItems: widget.cartItems,
        orderedBooks: widget.orderedBooks, // Ensure orderedBooks is passed here
      ),
    );
  }
}
