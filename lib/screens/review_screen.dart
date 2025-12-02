import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../pages/library_page.dart';
import '../database/books.dart';

class ReviewScreen extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String company;
  final String street;
  final String city;
  final String postcode;
  final String country;
  final String paymentMethod;
  final String cardNumber;
  final String expirationDate;
  final String securityCode;
  final List<Book> orderedBooks;
  final List<Book> cartItems;

  const ReviewScreen({
    required this.firstName,
    required this.lastName,
    required this.company,
    required this.street,
    required this.city,
    required this.postcode,
    required this.country,
    required this.paymentMethod,
    required this.cardNumber,
    required this.expirationDate,
    required this.securityCode,
    required this.orderedBooks,
    required this.cartItems,
    super.key,
  });

  Future<void> saveOrderedBooks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> orderedBooksJson = orderedBooks.map((book) => jsonEncode(book.toJson())).toList();
    prefs.setStringList('orderedBooks', orderedBooksJson);
  }

  @override
  Widget build(BuildContext context) {
    final randomShippingPrice =
    (5 + (5 * (DateTime.now().millisecond / 1000))).toStringAsFixed(2);
    final randomPrintPrice =
    (5 + (5 * (DateTime.now().millisecond / 1000))).toStringAsFixed(2);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text('Checkout',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            )),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Shipping',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        )),
                    SizedBox(width: 16),
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Payment',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        )),
                    SizedBox(width: 16),
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.black,
                      child: Text('3', style: TextStyle(color: Colors.white)),
                    ),
                    SizedBox(width: 8),
                    Text('Review',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Please confirm and submit your order',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'By clicking submit order, you agree to BookNest Terms of use and privacy policy',
              style: GoogleFonts.poppins(
                color: Colors.grey,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                title: Text('Payment',
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    )),
                subtitle: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Icon(Icons.credit_card, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Card Number: ....${cardNumber.substring(cardNumber.length - 4)}'),
                      SizedBox(width: 30),
                      Text('Expiration date: $expirationDate'),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                title: Text('Shipping address',
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    )),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Name: $firstName $lastName'),
                    Text('Company: $company'),
                    Text('Street: $street'),
                    Text('City/Town: $city'),
                    Text('Postcode: $postcode'),
                    Text('Country/Region: $country'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                title: Text('Order Summary'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Subtotal: \$44.97'),
                    Text('Shipping and print: \$${randomShippingPrice}'),
                    Text('Total: \$${randomPrintPrice}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () async {
                  await saveOrderedBooks();
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Success'),
                      content: Text('Order Submitted Successfully!'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Get.back();
                            Get.to(() => LibraryPage(
                              cartItems: cartItems,
                              orderedBooks: orderedBooks,
                            ));
                          },
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                child: Text('Submit Order'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
