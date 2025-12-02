import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:math';
import '../database/books.dart';
import '../screens/payment_screen.dart';
import '../screens/review_screen.dart';
import '../screens/shipping_screen.dart';

class CheckoutPage extends StatefulWidget {
  final List<Book> orderedBooks;
  final List<Book> cartItems;

  const CheckoutPage({Key? key, required this.orderedBooks, required this.cartItems}) : super(key: key);

  @override
  _CheckoutPageState createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final PageController _pageController = PageController();

  // Variables to hold user data
  String firstName = '';
  String lastName = '';
  String company = '';
  String street = '';
  String city = '';
  String postcode = '';
  String country = '';
  String paymentMethod = '';
  String cardNumber = '';
  String expirationDate = '';
  String securityCode = '';

  void _nextPage() {
    _pageController.nextPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  // Functions to update user data
  void updateShippingData({
    required String firstName,
    required String lastName,
    required String company,
    required String street,
    required String city,
    required String postcode,
    required String country,
  }) {
    setState(() {
      this.firstName = firstName;
      this.lastName = lastName;
      this.company = company;
      this.street = street;
      this.city = city;
      this.postcode = postcode;
      this.country = country;
    });
    _nextPage();
  }

  void updatePaymentData({
    required String paymentMethod,
    String cardNumber = '',
    String expirationDate = '',
    String securityCode = '',
  }) {
    setState(() {
      this.paymentMethod = paymentMethod;
      this.cardNumber = cardNumber;
      this.expirationDate = expirationDate;
      this.securityCode = securityCode;
    });
    _nextPage();
  }

  @override
  Widget build(BuildContext context) {
    double total = widget.cartItems.fold(0.0, (sum, book) => sum + (book.price * book.quantity));

    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: NeverScrollableScrollPhysics(),
        children: [
          ShippingScreen(onNext: updateShippingData),
          PaymentScreen(onNext: updatePaymentData),
          ReviewScreen(
            firstName: firstName,
            lastName: lastName,
            company: company,
            street: street,
            city: city,
            postcode: postcode,
            country: country,
            paymentMethod: paymentMethod,
            cardNumber: cardNumber,
            expirationDate: expirationDate,
            securityCode: securityCode,
            orderedBooks: widget.orderedBooks,
            cartItems: widget.cartItems,
          ),
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: widget.cartItems.length,
                  itemBuilder: (context, index) {
                    final book = widget.cartItems[index];
                    return ListTile(
                      leading: Image.asset(book.imageUrl, width: 50, height: 50),
                      title: Text(book.title),
                      subtitle: Text('Quantity: ${book.quantity}'),
                      trailing: Text('\$${(book.price * book.quantity).toStringAsFixed(2)}'),
                    );
                  },
                ),
              ),
              Text('Total: \$${total.toStringAsFixed(2)}'),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  String orderId = _generateOrderId();
                  DateTime deliveryDate = _generateDeliveryDate();
                  DateTime orderDate = DateTime.now();
                  await _saveOrder(widget.cartItems, orderId, orderDate, deliveryDate);
                  await _clearCart();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Order placed successfully')),
                  );
                  Navigator.pop(context);
                },
                child: Text('Place Order'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _generateOrderId() {
    var rng = Random();
    return String.fromCharCodes(List.generate(10, (index) => rng.nextInt(33) + 89));
  }

  DateTime _generateDeliveryDate() {
    return DateTime.now().add(Duration(days: 7)); // 1 week ahead
  }

  Future<void> _saveOrder(List<Book> cartItems, String orderId, DateTime orderDate, DateTime deliveryDate) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? ordersJson = prefs.getStringList('orders');
    List<Map<String, dynamic>> orders = ordersJson != null
        ? ordersJson.map((order) => jsonDecode(order) as Map<String, dynamic>).toList()
        : [];

    orders.add({
      'orderId': orderId,
      'orderDate': orderDate.toIso8601String(),
      'deliveryDate': deliveryDate.toIso8601String(),
      'totalPrice': cartItems.fold(0.0, (sum, book) => sum + (book.price * book.quantity)),
      'items': cartItems.map((book) => book.toJson()).toList(),
    });

    await prefs.setStringList('orders', orders.map((order) => jsonEncode(order)).toList());
  }

  Future<void> _clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cartItems');
    setState(() {
      widget.cartItems.clear();
    });
  }
}