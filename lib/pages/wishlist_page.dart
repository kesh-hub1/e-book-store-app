import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../database/books.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import 'add_to_cart_page.dart'; // Import the AddToCartPage
import '../database/wishlist.dart'; // Import the Wishlist class
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert'; // Import json encoding/decoding

class WishlistPage extends StatefulWidget {
  final List<Book> cartItems;

  const WishlistPage({Key? key, required this.cartItems}) : super(key: key);

  @override
  _WishlistPageState createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  List<Book> wishlistBooks = [];

  @override
  void initState() {
    super.initState();
    loadWishlistBooks();
  }

  Future<void> loadWishlistBooks() async {
    final books = await Wishlist.getWishlist();
    setState(() {
      wishlistBooks = books;
    });
  }

  Future<void> saveCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> cartItemsJson = widget.cartItems.map((book) => jsonEncode(book.toJson())).toList();
    prefs.setStringList('cartItems', cartItemsJson);
  }

  void addToCart(Book book) async {
    setState(() {
      widget.cartItems.add(book);
    });
    await Wishlist.removeFromWishlist(book);
    await saveCartItems();
    await loadWishlistBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Wishlist', style: GoogleFonts.poppins(
          color: Colors.deepPurpleAccent,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        )),
      ),
      body: wishlistBooks.isEmpty
          ? Center(
        child: Text(
          'Your wishlist is empty!',
          style: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : ListView.builder(
        itemCount: wishlistBooks.length,
        itemBuilder: (context, index) {
          final book = wishlistBooks[index];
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
            trailing: ElevatedButton(
              onPressed: () => addToCart(book),
              child: Text('Add to Cart'),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: -1, // Set currentIndex to a value outside the range of your navigation items
        cartItems: widget.cartItems,
        orderedBooks: [],
      ),
    );
  }
}
