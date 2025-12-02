import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/drop_down_btn.dart';

class AddBookPage extends StatelessWidget {
  const AddBookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Books Page", style: GoogleFonts.poppins( // Apply Google Fonts here
          color: Colors.black,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.all(10),
          child: Column(
            children: [
              Center(
                child: Text(
                  'Add Books',
                  style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Books Name", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the title of the book',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Author", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the author of the book',
                ),
                maxLines: 4,
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Genre", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the genre of the book',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Image URL", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter your image url',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Rating", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the rating of the book',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Reviews", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the review of the book',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Price", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the price of the book',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Discount Price", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the discount price of the book',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Rating", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the rating of the book',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Description", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the description of the book',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  label: Text("Rating", style: GoogleFonts.poppins( // Apply Google Fonts here
                    color: Colors.black,
                    fontSize: 16,
                  ),),
                  hintText: 'Enter the rating of the book',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Flexible(
                      child: DropDownBtn(
                        item: ["Fantasy", "Mystery & Thriller",
                        "Science Fiction", "Non-Fiction", "Young adult",
                        "Spiritual & Religious", "Adventure", "Horror",
                        "Historical Fiction", "Graphic Novels & Comics",
                        "Literary Fiction","Poetry","Short Story"
                        ],
                        selectedItemText: 'Genre',
                        onSelected: (selectedValue) {
                          print(selectedValue);
                        },
                      )),
                  Flexible(
                      child: DropDownBtn(
                        item: ['true', 'false'],
                        selectedItemText: 'isBestSeller',
                        onSelected: (selectedValue) {
                          print(selectedValue);
                        },
                      )),
                  Flexible(
                      child: DropDownBtn(
                        item: ['true', 'false'],
                        selectedItemText: 'isNewArrival',
                        onSelected: (selectedValue) {
                          print(selectedValue);
                        },
                      )),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text('Add Products', style: GoogleFonts.poppins( // Apply Google Fonts here
                  // color: Colors.black,
                  fontSize: 16,
                ),),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white),
              )
            ],
          ),
        ),
      ),
    );
  }
}
