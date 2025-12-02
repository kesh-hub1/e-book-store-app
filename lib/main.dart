import 'package:e_book_store_application/admin/pages/add_books_page.dart';
import 'package:e_book_store_application/admin/pages/admin_author_page.dart';
import 'package:e_book_store_application/admin/pages/admin_dashboard_page.dart';
import 'package:e_book_store_application/admin/pages/admin_login_page.dart';
import 'package:e_book_store_application/pages/authors_page.dart';
import 'package:e_book_store_application/pages/books_page.dart';
import 'package:e_book_store_application/pages/book_catalog.dart';
import 'package:e_book_store_application/pages/login_page.dart';
import 'package:e_book_store_application/pages/search_page.dart'; // Import the SearchPage
import 'package:e_book_store_application/screens/loading_screen.dart';
import 'package:e_book_store_application/widgets/filter_books_popup.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'admin/pages/add_authors_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // home:AdminDashboardPage(),
      // home: AdminAuthorPage(),
      // home: AddBookPage(),
      // home: AddAuthorPage(),
      //  home: BookCatalog(),
      // home: Admin`LoginPage(),
      // home: FilterPopup(),
      home: LoadingScreen(),
      title: 'E-Bookstore Application',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}