import 'package:e_book_store_application/admin/pages/add_books_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:e_book_store_application/database/books.dart'; // Ensure this import path is correct

class AdminBooksPage extends StatefulWidget {
  @override
  _AdminBooksPageState createState() => _AdminBooksPageState();
}

class _AdminBooksPageState extends State<AdminBooksPage> {
  void _deleteBook(int index) {
    setState(() {
      all_books.removeAt(index);
    });
  }

  void _editBook(int index) {
    final book = all_books[index];
    TextEditingController titleController = TextEditingController(text: book.title);
    TextEditingController authorController = TextEditingController(text: book.author);
    TextEditingController genreController = TextEditingController(text: book.genre);
    TextEditingController priceController = TextEditingController(text: book.price.toString());
    TextEditingController ratingController = TextEditingController(text: book.rating.toString());

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Edit Book Details', style: GoogleFonts.poppins()),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(labelText: 'Title'),
                ),
                TextField(
                  controller: authorController,
                  decoration: InputDecoration(labelText: 'Author'),
                ),
                TextField(
                  controller: genreController,
                  decoration: InputDecoration(labelText: 'Genre'),
                ),
                TextField(
                  controller: priceController,
                  decoration: InputDecoration(labelText: 'Price'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: ratingController,
                  decoration: InputDecoration(labelText: 'Rating'),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel', style: GoogleFonts.poppins()),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  all_books[index] = Book(
                    title: titleController.text,
                    author: authorController.text,
                    genre: genreController.text,
                    rating: double.tryParse(ratingController.text) ?? book.rating,
                    reviews: book.reviews,
                    price: double.tryParse(priceController.text) ?? book.price,
                    discountPrice: book.discountPrice,
                    imageUrl: book.imageUrl,
                    description: book.description,
                    isBestSeller: book.isBestSeller,
                    isNewArrival: book.isNewArrival,
                  );
                });
                Navigator.of(context).pop();
              },
              child: Text('Save', style: GoogleFonts.poppins()),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Books Management',
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.only(bottom: kFloatingActionButtonMargin + 48), // Ensure space for the FAB
        itemCount: all_books.length,
        itemBuilder: (context, index) {
          final book = all_books[index];
          return ListTile(
            leading: Image.asset(
              book.imageUrl,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(
              book.title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              'Author: ${book.author}\nGenre: ${book.genre}\nPrice: \$${book.price}',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _editBook(index),
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteBook(index),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddBookPage()),
          );
        },
        child: Icon(Icons.add, color: Colors.white),
        backgroundColor: Colors.deepPurpleAccent,
      ),
    );
  }
}
