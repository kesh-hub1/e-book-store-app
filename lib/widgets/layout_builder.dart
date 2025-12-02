import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Layout_Builder_Class extends StatefulWidget {
  final Function(String) onGenreSelected; // Callback function to notify parent widget
  const Layout_Builder_Class({required this.onGenreSelected, super.key});

  @override
  State<Layout_Builder_Class> createState() => _Layout_Builder_ClassState();
}

class _Layout_Builder_ClassState extends State<Layout_Builder_Class> {
  String selectedGenre = "Fantasy"; // Tracks the currently selected genre
  final ScrollController _scrollController = ScrollController(); // Scroll controller for the SingleChildScrollView

  @override
  Widget build(BuildContext context) {
    return Container(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final List<Widget> genreWidgets = [];

          for (var genre in [
            "Fantasy",
            "Mystery & Thriller",
            "Science Fiction",
            "Non-Fiction",
            "Young adult",
            "Spiritual & Religious",
            "Adventure",
            "Horror",
            "Historical Fiction",
            "Graphic Novels & Comics",
            "Literary Fiction",
            "Poetry",
            "Short Story",
          ]) {
            genreWidgets.add(
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedGenre = genre;
                    widget.onGenreSelected(selectedGenre); // Notify parent widget
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        genre,
                        style: GoogleFonts.poppins( // Apply Google Fonts here
                          fontSize: 14,
                          fontWeight: selectedGenre == genre
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontStyle: FontStyle.italic,
                          color: selectedGenre == genre ? Colors.indigo : Colors.black,
                        ),
                      ),
                      if (selectedGenre == genre)
                        Container(
                          margin: const EdgeInsets.only(top: 5),
                          height: 2,
                          width: genre.length * 8.0,
                          color: Colors.deepPurpleAccent,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }

          return SingleChildScrollView(
            controller: _scrollController, // Attach the scroll controller
            scrollDirection: Axis.horizontal,
            child: Row(
              children: genreWidgets,
            ),
          );
        },
      ),
    );
  }
}
