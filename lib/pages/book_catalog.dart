import 'package:e_book_store_application/pages/books_page.dart';
import 'package:e_book_store_application/pages/search_page.dart';
import 'package:e_book_store_application/pages/wishlist_page.dart';
import 'package:e_book_store_application/widgets/add_card_widget.dart';
import 'package:e_book_store_application/widgets/custom_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../database/books.dart';
import '../database/author.dart'; // Import authors
import '../database/wishlist.dart';
import '../widgets/filter_books_popup.dart';
import '../widgets/layout_builder.dart';
import 'authors_page.dart';

class BookCatalog extends StatefulWidget {
  const BookCatalog({super.key});

  @override
  State<BookCatalog> createState() => _HomePageState();
}

class _HomePageState extends State<BookCatalog> {
  List<Book> cartItems = [];
  int _currentIndex = 0;
  String currentView = "Genre"; // Tracks the current view (Genre or Author)
  String currentGenre = "Fantasy";
  String currentSortCriteria = ""; //tracks the current sorting criteria

  // Method to get books based on selected genre
  List<Book> getBooksByGenre(String genre) {
    switch (genre) {
      case "Fantasy":
        return fantasy_books;
      case "Mystery & Thriller":
        return mystery_thriller_books;
      case "Science Fiction":
        return science_fiction_books;
      case "Non-Fiction":
        return nonfiction_books;
      case "Young adult":
        return young_adult_books;
      case "Spiritual & Religious":
        return spiritual_religious_books;
      case "Adventure":
        return adventure_books;
      case "Horror":
        return horror_books;
      case "Historical Fiction":
        return historical_fiction_books;
      case "Graphic Novels & Comics":
        return graphic_novels_comics_books;
      case "Literary Fiction":
        return literary_fiction_books;
      case "Poetry":
        return poetry_books;
      case "Short Story":
        return short_story_books;
      default:
        return [];
    }
  }

  void _showFilterPopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return FilterPopup(
          onSortSelected: (sortCriteria) {
            _sortBooks(sortCriteria);
          },
          currentSortCriteria: currentSortCriteria,
        );
      },
    );
  }

  void _sortBooks(String sortCriteria) {
    setState(() {
      final books = getBooksByGenre(currentGenre);
      currentSortCriteria = sortCriteria;
      if (sortCriteria == "Price (High to Low)") {
        books.sort((a, b) => b.price.compareTo(a.price));
      } else if (sortCriteria == "Popularity") {
        books.sort((a, b) => b.reviews.compareTo(a.reviews));
      } else if (sortCriteria == "Price (Low to High)") {
        books.sort((a, b) => a.price.compareTo(b.price));
      } else if (sortCriteria == "Highest Rating") {
        books.sort((a, b) => b.rating.compareTo(a.rating));
      } else if (sortCriteria == "Lowest Rating") {
        books.sort((a, b) => a.rating.compareTo(b.rating));
      } else if (sortCriteria == "Alphabetical Order") {
        books.sort((a, b) => a.title.compareTo(b.title));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final books =
        getBooksByGenre(currentGenre); // Get books based on selected genre

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Remove the back button
        backgroundColor: Colors.white,
        elevation: 1,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Bookpad",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Get.to(() => WishlistPage(cartItems: cartItems));
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Wishlist",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.favorite_border),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          // Genre and Author Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    currentView = "Genre";
                  });
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  "Genre",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    currentView = "Author";
                  });
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  "Authors",
                  style: GoogleFonts.poppins(
                    // Apply Google Fonts here
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10), // Space between first and second item

          if (currentView == "Genre") ...[
            Flexible(
              flex: 1,
              // Allocate 1 part of the remaining space to the second item
              child: Layout_Builder_Class(
                onGenreSelected: (selectedGenre) {
                  setState(() {
                    currentGenre = selectedGenre; // Update the current genre
                  });
                },
              ),
            ),
            const SizedBox(height: 10), // Space between second and third item
            Flexible(
              flex: 3,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 0.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${books.length} Books",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            _showFilterPopup();
                          },
                          child: Text(
                            "Filters",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: books.length,
                      itemBuilder: (context, index) {
                        final book = books[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BooksPage(
                                      book: book, cartItems: cartItems),
                                ),
                              );
                            },
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 100,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(book.imageUrl),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        book.title,
                                        style: GoogleFonts.poppins(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        "by ${book.author}",
                                        style: GoogleFonts.poppins(
                                          color: Colors.grey,
                                          fontSize: 12,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "Genre: ${book.genre}",
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Icon(Icons.star,
                                              color: Colors.orange),
                                          Text("${book.rating}"),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Text("\$${book.price} "),
                                          Text(
                                            "\$${book.discountPrice}",
                                            style: TextStyle(
                                              decoration:
                                                  TextDecoration.lineThrough,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      // Spacing between text and buttons
                                      Row(
                                        children: [
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  Color(0xFFE46944),
                                              foregroundColor: Colors.white,
                                            ),
                                            onPressed: () {
                                              showModalBottomSheet(
                                                context: context,
                                                builder: (context) =>
                                                    AddCardWidget(
                                                  book: book,
                                                  cartItems: cartItems,
                                                ),
                                              );
                                            },
                                            child: Text(
                                              "Add to Cart",
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  Color(0xFF949494),
                                              foregroundColor: Colors.white,
                                            ),
                                            onPressed: () async {
                                              await Wishlist.addToWishlist(
                                                  book);
                                              Get.snackbar(
                                                'Success',
                                                '${book.title} added to Wishlist',
                                              );
                                            },
                                            child: Text(
                                              "Wishlist",
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            )
          ] else ...[
            Flexible(
              flex: 3,
              // Allocate 3 parts of the remaining space to display authors
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 0.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${authors.length} Authors",
                          style: GoogleFonts.poppins(
                            // Apply Google Fonts here
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: authors.length,
                      itemBuilder: (context, index) {
                        final author = authors[index];
                        return ListTile(
                          leading: Container(
                            width: 80, // Adjust the width to prevent overflow
                            height: 80,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(author.imageAuthorUrl),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          title: Text(author.name,
                              style: GoogleFonts.poppins(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Genre: ${author.genre}",
                                  style: GoogleFonts.poppins(fontSize: 14)),
                              Text(
                                  "Most Popular Book: ${author.mostPopularBook}",
                                  style: GoogleFonts.poppins(fontSize: 14)),
                              Row(
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.star,
                                          color: Colors.deepOrangeAccent),
                                      Icon(Icons.star,
                                          color: Colors.deepOrangeAccent),
                                      Icon(Icons.star,
                                          color: Colors.deepOrangeAccent),
                                      Icon(Icons.star,
                                          color: Colors.deepOrangeAccent),
                                    ],
                                  ),
                                  Text("${author.rating}",
                                      style: GoogleFonts.poppins(fontSize: 14)),
                                ],
                              ),
                            ],
                          ),
                          onTap: () {
                            Get.to(() => AuthorPage(
                                  author: Author(
                                    name: author.name,
                                    genre: author.genre,
                                    mostPopularBook: author.mostPopularBook,
                                    rating: author.rating,
                                    description: author.description,
                                    imageAuthorUrl: author.imageAuthorUrl,
                                  ),
                                ));
                          },
                        );
                      },
                    ),
                  )
                ],
              ),
            )
          ]
        ],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: 0,
        cartItems: cartItems,
        orderedBooks: [],
      ),
    );
  }
}
