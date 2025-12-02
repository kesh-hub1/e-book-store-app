import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../database/author.dart';
import 'add_authors_page.dart'; // Import AddAuthorPage

class AdminAuthorPage extends StatefulWidget {
  @override
  _AdminAuthorPageState createState() => _AdminAuthorPageState();
}

class _AdminAuthorPageState extends State<AdminAuthorPage> {
  List<Author> authorsList = authors; // Use the authors list from the authors.dart file

  void _editAuthor(int index) {
    final author = authorsList[index];
    final TextEditingController nameController = TextEditingController(text: author.name);
    final TextEditingController descriptionController = TextEditingController(text: author.description);
    final TextEditingController popularBookController = TextEditingController(text: author.mostPopularBook);
    final TextEditingController imageUrlController = TextEditingController(text: author.imageAuthorUrl);
    final TextEditingController ratingController = TextEditingController(text: author.rating.toString());

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit Author', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildInputField('Name', Icons.person, controller: nameController),
              buildInputField('Description', Icons.description, controller: descriptionController, maxLines: 4),
              buildInputField('Most Popular Book', Icons.book, controller: popularBookController),
              buildInputField('Image URL', Icons.image, controller: imageUrlController),
              buildInputField('Rating', Icons.star, controller: ratingController),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  editAuthor(index, Author(
                    name: nameController.text,
                    genre: author.genre,
                    mostPopularBook: popularBookController.text,
                    rating: double.parse(ratingController.text),
                    imageAuthorUrl: imageUrlController.text,
                    description: descriptionController.text,
                  ));
                });
                Navigator.of(context).pop();
              },
              child: Text('Save', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  void _deleteAuthor(int index) {
    setState(() {
      deleteAuthor(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Authors', style: GoogleFonts.poppins(
          color: Colors.deepPurpleAccent,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        )),
      ),
      body: authorsList.isEmpty
          ? Center(
        child: Text(
          'No authors added yet!',
          style: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : ListView.builder(
        itemCount: authorsList.length,
        itemBuilder: (context, index) {
          final author = authorsList[index];
          return ListTile(
            title: Text(author.name, style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            )),
            subtitle: Text('Genre: ${author.genre}\nMost Popular Book: ${author.mostPopularBook}', style: GoogleFonts.poppins(
              color: Colors.grey,
              fontSize: 14,
            )),
            onTap: () {}, // You can handle user click if needed
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.deepPurpleAccent),
                  onPressed: () => _editAuthor(index),
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.deepPurpleAccent),
                  onPressed: () => _deleteAuthor(index),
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
            MaterialPageRoute(builder: (context) => AddAuthorPage()),
          ).then((value) {
            setState(() {}); // Refresh the author list after adding a new author
          });
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.deepPurpleAccent,
      ),
    );
  }
}

Widget buildInputField(String hintText, IconData icon, {bool isPassword = false, required TextEditingController controller, int maxLines = 1}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: TextField(
      controller: controller,
      obscureText: isPassword,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
