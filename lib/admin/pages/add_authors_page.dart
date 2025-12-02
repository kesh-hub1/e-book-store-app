import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../database/author.dart';

class AddAuthorPage extends StatefulWidget {
  AddAuthorPage({super.key});

  @override
  _AddAuthorPageState createState() => _AddAuthorPageState();
}

class _AddAuthorPageState extends State<AddAuthorPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _popularBookController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _ratingController = TextEditingController();
  String _selectedGenre = "Select Genre"; // Initialize with default value

  void _addAuthor() {
    final name = _nameController.text;
    final description = _descriptionController.text;
    final popularBook = _popularBookController.text;
    final imageUrl = _imageUrlController.text;
    final rating = double.tryParse(_ratingController.text) ?? 0.0;

    if (name.isNotEmpty && description.isNotEmpty && popularBook.isNotEmpty && imageUrl.isNotEmpty && rating > 0.0 && _selectedGenre != "Select Genre") {
      final newAuthor = Author(
        name: name,
        genre: _selectedGenre,
        mostPopularBook: popularBook,
        rating: rating,
        imageAuthorUrl: imageUrl,
        description: description,
      );
      setState(() {
        authors.add(newAuthor);
      });
      Navigator.pop(context); // Go back to the previous page
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Please fill in all fields and select a valid genre.'),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Author Page", style: GoogleFonts.poppins(
          color: Colors.black,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        )),
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Container(
            margin: EdgeInsets.all(10),
            child: Column(
              children: [
                Center(
                  child: Text(
                    'Add Author',
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 18,
                    ),
                  ),
                ),
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    label: Text("Author Name", style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                    )),
                    hintText: 'Enter the author name',
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    label: Text("Description", style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                    )),
                    hintText: 'Enter the description of the author',
                  ),
                  maxLines: 4,
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _popularBookController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    label: Text("Most Popular Book", style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                    )),
                    hintText: 'Enter the most popular book',
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _imageUrlController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    label: Text("Image URL", style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                    )),
                    hintText: 'Enter the image URL',
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _ratingController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    label: Text("Rating", style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                    )),
                    hintText: 'Enter the rating of the author',
                  ),
                ),
                SizedBox(height: 10),
                DropdownButton<String>(
                  value: _selectedGenre,
                  items: <String>[
                    "Fantasy", "Mystery & Thriller", "Science Fiction", "Non-Fiction",
                    "Young adult", "Spiritual & Religious", "Adventure", "Horror",
                    "Historical Fiction", "Graphic Novels & Comics", "Literary Fiction",
                    "Poetry", "Short Story"
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedGenre = newValue!;
                    });
                  },
                  hint: Text('Select Genre'),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _addAuthor,
                  child: Text('Add Author', style: GoogleFonts.poppins(
                    fontSize: 16,
                  )),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurpleAccent,
                      foregroundColor: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
