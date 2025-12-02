import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../database/books.dart';
import 'checkout_page.dart';
import '../widgets/custom_bottom_navigation_bar.dart';

class AddToCartPage extends StatefulWidget {
  final List<Book> cartItems;
  final List<Book> orderedBooks;

  const AddToCartPage({Key? key, required this.cartItems, required this.orderedBooks}) : super(key: key);

  @override
  _AddToCartPageState createState() => _AddToCartPageState();
}

class _AddToCartPageState extends State<AddToCartPage> {
  double total = 0.0;

  @override
  void initState() {
    super.initState();
    loadCartItems();
  }

  Future<void> loadCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? cartItemsJson = prefs.getStringList('cartItems');
    if (cartItemsJson != null) {
      setState(() {
        widget.cartItems.clear();
        widget.cartItems.addAll(cartItemsJson.map((json) => Book.fromJson(jsonDecode(json))).toList());
      });
      _calculateTotal();
    }
  }

  Future<void> saveCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> cartItemsJson = widget.cartItems.map((book) => jsonEncode(book.toJson())).toList();
    prefs.setStringList('cartItems', cartItemsJson);
  }

  void _calculateTotal() {
    double newTotal = widget.cartItems.fold(0.0, (sum, book) => sum + (book.price * book.quantity));
    setState(() {
      total = newTotal;
    });
  }

  void _deleteItem(int index) {
    setState(() {
      widget.cartItems.removeAt(index);
      _calculateTotal();
      saveCartItems();
    });
  }

  void _incrementQuantity(Book book) {
    setState(() {
      book.quantity++;
      _calculateTotal();
      saveCartItems();
    });
  }

  void _decrementQuantity(Book book) {
    setState(() {
      if (book.quantity > 1) {
        book.quantity--;
        _calculateTotal();
        saveCartItems();
      }
    });
  }

  void _addToCart(Book newBook) {
    setState(() {
      bool bookExists = false;
      for (var book in widget.cartItems) {
        if (book.title == newBook.title && book.author == newBook.author) {
          bookExists = true;
          book.quantity += newBook.quantity;
          break;
        }
      }
      if (!bookExists) {
        widget.cartItems.add(newBook);
      }
      _calculateTotal();
      saveCartItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add to Cart', style: GoogleFonts.poppins(
          color: Colors.deepPurpleAccent,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        )),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final book = widget.cartItems[index];
                return ListTile(
                  leading: Image.asset(
                    book.imageUrl,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                  title: Text(book.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(book.author),
                      Text('Genre: ${book.genre}'),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.remove_circle),
                            onPressed: () => _decrementQuantity(book),
                          ),
                          Text('Quantity: ${book.quantity}'),
                          IconButton(
                            icon: Icon(Icons.add_circle),
                            onPressed: () => _incrementQuantity(book),
                          ),
                        ],
                      ),
                      Text('Total Price: \$${(book.price * book.quantity).toStringAsFixed(2)}'),
                    ],
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => _deleteItem(index),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total: \$${total.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CheckoutPage(
                        orderedBooks: widget.cartItems,
                        cartItems: widget.cartItems,
                      )),
                    );
                    // Reload cart items after returning from CheckoutPage
                    await loadCartItems();
                  },
                  child: Text('Checkout', style: GoogleFonts.poppins(
                    color: Colors.deepPurpleAccent,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  )),
                ),
              ],
            ),
          ),
          CustomBottomNavigationBar(
            currentIndex: 3,
            cartItems: widget.cartItems,
            orderedBooks: widget.orderedBooks,
          ),
        ],
      ),
    );
  }
}
