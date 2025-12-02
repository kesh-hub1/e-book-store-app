import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class TrackOrderPage extends StatefulWidget {
  @override
  _TrackOrderPageState createState() => _TrackOrderPageState();
}

class _TrackOrderPageState extends State<TrackOrderPage> {
  List<Map<String, dynamic>> orders = [];

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? ordersJson = prefs.getStringList('orders');
    if (ordersJson != null) {
      setState(() {
        orders = ordersJson.map((order) => jsonDecode(order) as Map<String, dynamic>).toList();
        print("Loaded Orders: $orders"); // Debug print statement
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Track Orders', style: GoogleFonts.poppins(
          color: Colors.deepPurpleAccent,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        )),
      ),
      body: orders.isEmpty
          ? Center(
        child: Text('You have no current orders', style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        )),
      )
          : ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return ExpansionTile(
            title: Text('Order ${index + 1}', style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            )),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Placed on: ${DateTime.parse(order['orderDate']).toLocal().toString()}', style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    )),
                    Text('Order ID: ${order['orderId']}', style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    )),
                    Text('Number of items: ${order['items'].length}', style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    )),
                    Text('Total amount: \$${order['totalPrice'].toStringAsFixed(2)}', style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    )),
                    SizedBox(height: 10),
                    Text('Ordered Books:', style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    )),
                    ...order['items'].map<Widget>((item) {
                      return ListTile(
                        leading: Image.asset(item['imageUrl'], width: 50, height: 50),
                        title: Text(item['title'], style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        )),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Genre: ${item['genre']}', style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey,
                            )),
                            Text('Quantity: ${item['quantity']}', style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey,
                            )),
                          ],
                        ),
                      );
                    }).toList(),
                    SizedBox(height: 10),
                    Text('Order Status:', style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    )),
                    Text('Order Processed: Successful', style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.green,
                    )),
                    Text('On the Way: Pending', style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.orange,
                    )),
                    Text('Delivery Date: ${DateTime.parse(order['deliveryDate']).toLocal().toString()}', style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    )),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}