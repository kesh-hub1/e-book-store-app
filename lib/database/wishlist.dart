import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '';
import 'books.dart'; // Import the Book class

class Wishlist {
  static const String wishlistKey = 'wishlist';

  static Future<List<Book>> getWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? wishlistJson = prefs.getStringList(wishlistKey);
    if (wishlistJson != null) {
      return wishlistJson.map((json) => Book.fromJson(jsonDecode(json))).toList();
    }
    return [];
  }

  static Future<void> addToWishlist(Book book) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Book> wishlist = await getWishlist();
    wishlist.add(book);
    final List<String> wishlistJson = wishlist.map((book) => jsonEncode(book.toJson())).toList();
    prefs.setStringList(wishlistKey, wishlistJson);
  }

  static Future<void> removeFromWishlist(Book book) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Book> wishlist = await getWishlist();
    wishlist.removeWhere((item) => item.title == book.title); // Assuming title is unique
    final List<String> wishlistJson = wishlist.map((book) => jsonEncode(book.toJson())).toList();
    prefs.setStringList(wishlistKey, wishlistJson);
  }
}
