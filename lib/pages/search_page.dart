import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/books.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import 'book_catalog.dart';
import 'books_page.dart';

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  int _currentIndex = 0;
  List<Book> cartItems = [];
  TextEditingController _searchController = TextEditingController();
  List<Book> searchResults = [];
  List<Book> allBooks = [
    ...fantasy_books,
    ...mystery_thriller_books,
    ...science_fiction_books,
    ...nonfiction_books,
    ...young_adult_books,
    ...spiritual_religious_books,
    ...adventure_books,
    ...horror_books,
    ...historical_fiction_books,
    ...graphic_novels_comics_books,
    ...literary_fiction_books,
    ...poetry_books,
    ...short_story_books,
  ];
  List<String> searchHistory = [];

  @override
  void initState() {
    super.initState();
    _loadSearchHistory();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      searchHistory = prefs.getStringList('searchHistory') ?? [];
    });
  }

  Future<void> _saveSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('searchHistory', searchHistory);
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase().trim();
    if (query.isNotEmpty) {
      setState(() {
        searchResults = allBooks.where((book) {
          return book.title.toLowerCase().contains(query) ||
              book.author.toLowerCase().contains(query) ||
              book.genre.toLowerCase().contains(query);
        }).toList();

        if (query.length > 2 && !searchHistory.contains(query)) {
          searchHistory.add(query);
          _saveSearchHistory();
        }
      });
    } else {
      setState(() {
        searchResults.clear();
      });
    }
  }

  void _onCancel() {
    Get.to(() => BookCatalog()); // Corrected navigation using GetX
  }

  void _clearSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('searchHistory');
    setState(() {
      searchHistory.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: "Search for books by title, author, or genre",
                    hintStyle: const TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: Colors.grey[200],
                    contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  ),
                ),
              ),
              TextButton(
                onPressed: _onCancel,
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: WillPopScope(
        onWillPop: () async {
          _searchController.clear(); // Clear the search text field
          setState(() {
            searchResults.clear(); // Clear search results
          });
          return true;
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_searchController.text.isEmpty) ...[
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Search History", style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),),
                    TextButton(
                      onPressed: _clearSearchHistory,
                      child: Text("Clear Search History", style: GoogleFonts.poppins(
                        color: Colors.redAccent,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: searchHistory.length,
                  itemBuilder: (context, index) {
                    final search = searchHistory[index];
                    return ListTile(
                      title: Text(search),
                      onTap: () {
                        _searchController.text = search;
                        _onSearchChanged();
                      },
                    );
                  },
                ),
              ),
            ] else ...[
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Search Results", style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: searchResults.length,
                  itemBuilder: (context, index) {
                    final book = searchResults[index];
                    return ListTile(
                      leading: Image.asset(book.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
                      title: Text(book.title),
                      subtitle: Text(book.author),
                      onTap: () {
                        _searchController.clear();
                        Get.to(() => BooksPage(book: book, cartItems: cartItems));
                      },
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(currentIndex: 1, cartItems: cartItems, orderedBooks: [],),
    );
  }
}
