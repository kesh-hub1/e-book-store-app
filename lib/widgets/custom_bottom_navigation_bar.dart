import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../database/books.dart';
import '../pages/book_catalog.dart';
import '../pages/search_page.dart';
import '../pages/add_to_cart_page.dart';
import '../pages/library_page.dart';
import '../pages/profile_page.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final List<Book> cartItems;
  final List<Book> orderedBooks;

  const CustomBottomNavigationBar({
    Key? key,
    required this.currentIndex,
    required this.cartItems,
    required this.orderedBooks,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int selectedIndex = (currentIndex >= 0 && currentIndex < 5) ? currentIndex : 0;

    return BottomNavigationBar(
      backgroundColor: Colors.indigo,
      currentIndex: selectedIndex,
      selectedItemColor: Colors.indigo, // Change selected icon color to indigo
      unselectedItemColor: Colors.indigo[100], // Change unselected icon color to a lighter shade of indigo
      onTap: (index) {
        if (index == 0 && currentIndex != 0) {
          Get.offAll(() => BookCatalog());
        } else if (index == 1 && currentIndex != 1) {
          Get.offAll(() => SearchPage());
        } else if (index == 2 && currentIndex != 2) {
          Get.to(() => LibraryPage(orderedBooks: orderedBooks, cartItems: cartItems));
        } else if (index == 3 && currentIndex != 3) {
          Get.to(() => AddToCartPage(cartItems: cartItems, orderedBooks: orderedBooks));
        } else if (index == 4 && currentIndex != 4) {
          Get.to(() => ProfilePage());
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.library_books),
          label: 'Book Catalog',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.library_add_outlined),
          label: 'Library',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
