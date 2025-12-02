import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../database/books.dart';

class AddCardWidget extends StatefulWidget {
  final Book book;
  final List<Book> cartItems;

  const AddCardWidget({Key? key, required this.book, required this.cartItems}) : super(key: key);

  @override
  _AddCardWidgetState createState() => _AddCardWidgetState();
}

class _AddCardWidgetState extends State<AddCardWidget> {
  int _quantity = 1;

  void _incrementQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _decrementQuantity() {
    setState(() {
      if (_quantity > 1) {
        _quantity--;
      }
    });
  }

  void _showSuccessfullyAddedToCart() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added to cart successfully'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Future<void> _saveCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> cartItemsJson = widget.cartItems.map((book) => jsonEncode(book.toJson())).toList();
    prefs.setStringList('cartItems', cartItemsJson);
  }

  void _addToCart() {
    final existingBook = widget.cartItems.firstWhere(
          (b) => b.title == widget.book.title,
      orElse: () => Book(
        title: '',
        author: '',
        genre: '',
        rating: 0,
        reviews: 0,
        price: 0,
        discountPrice: 0,
        imageUrl: '',
        description: '',
        isBestSeller: true,
        isNewArrival: false,
      ),
    );

    if (existingBook.title.isNotEmpty) {
      existingBook.quantity += _quantity;
    } else {
      widget.book.quantity = _quantity;
      widget.cartItems.add(widget.book);
    }

    _saveCartItems(); // Save the updated cart items to SharedPreferences
    Navigator.pop(context); // Close the modal bottom sheet
    _showSuccessfullyAddedToCart(); // Show success message
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Select Quantity'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle),
                onPressed: _decrementQuantity,
              ),
              SizedBox(width: 10),
              Text('$_quantity', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(width: 10),
              IconButton(
                icon: const Icon(Icons.add_circle),
                onPressed: _incrementQuantity,
              ),
            ],
          ),
          TextButton(
            onPressed: _addToCart,
            child: Text('Add to Cart'),
          ),
        ],
      ),
    );
  }
}
