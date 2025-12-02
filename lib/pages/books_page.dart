import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../database/books.dart';
import '../database/wishlist.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import '../widgets/add_card_widget.dart';

class BooksPage extends StatefulWidget {
  final Book book;
  final List<Book> cartItems; // Accept cartItems from SearchPage or HomePage

  const BooksPage({super.key, required this.book, required this.cartItems});

  @override
  State<BooksPage> createState() => _BooksPageState();
}

class _BooksPageState extends State<BooksPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book.title, style: GoogleFonts.poppins( // Apply Google Fonts here
            fontSize: 24,
            color: Colors.black,
            fontWeight: FontWeight.bold
        ),), // Accessing the book title
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Image.asset(widget.book.imageUrl),
              Text(
                widget.book.title,
                style: GoogleFonts.poppins( // Apply Google Fonts here
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "by ${widget.book.author}",
                style: GoogleFonts.poppins( // Apply Google Fonts here
                    fontSize: 18,
                    color: Colors.grey
                ),
              ),
              Text("Genre: ${widget.book.genre}", style: GoogleFonts.poppins( // Apply Google Fonts here
                  fontSize: 18,
                  color: Colors.black26
              ),),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.price_change, size: 50, color: Colors.deepOrange),
                    Flexible(
                      child: Text(
                        'Price \$${widget.book.price.toString()}',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(width: 20),
                    Flexible(
                      child: Text("5%D", style: TextStyle(fontSize: 16)),
                    ),
                    SizedBox(width: 20),
                    Flexible(
                      child: Text("Print price: ", style: TextStyle(fontSize: 16)),
                    ),
                    Flexible(
                      child: Text(
                        '\$${widget.book.discountPrice.toString()}',
                        style: TextStyle(
                          fontSize: 16,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                height: 60,
                width: 500,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFE46944),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => AddCardWidget(book: widget.book, cartItems: widget.cartItems),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_cart),
                      SizedBox(width: 16),
                      Text("Add to Cart", style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 13.57),
              SizedBox(
                height: 60,
                width: 500,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF291C62),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () async {
                    await Wishlist.addToWishlist(widget.book); // Use widget.book here
                    Get.snackbar('Success', '${widget.book.title} added to Wishlist'); // Use widget.book.title here
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite),
                      SizedBox(width: 16),
                      Text("Add to Wishlist", style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              Text("Description", style: GoogleFonts.poppins( // Apply Google Fonts here
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
              ),),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Container(
                  width: 561,
                  height: 200,
                  child: Text(widget.book.description, style: GoogleFonts.poppins( // Apply Google Fonts here
                      fontSize: 14,
                      color: Colors.black
                  ),),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(currentIndex: -1, cartItems: widget.cartItems, orderedBooks: [],),
    );
  }
}
