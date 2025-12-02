import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FilterPopup extends StatelessWidget {
  final Function(String) onSortSelected;
  final String currentSortCriteria;

  const FilterPopup({Key? key, required this.onSortSelected, required this.currentSortCriteria}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Sort By", style: GoogleFonts.poppins( // Apply Google Fonts here
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text("Popularity", style: GoogleFonts.poppins( // Apply Google Fonts here
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),),
            trailing: currentSortCriteria == "Popularity" ? Icon(Icons.check, color: Colors.green) : null,
            onTap: () {
              onSortSelected("Popularity");
              Navigator.of(context).pop();
            },
          ),
          ListTile(
            title: Text("Price (High to Low)", style: GoogleFonts.poppins( // Apply Google Fonts here
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),),
            trailing: currentSortCriteria == "Price (High to Low)" ? Icon(Icons.check, color: Colors.green) : null,
            onTap: () {
              onSortSelected("Price (High to Low)");
              Navigator.of(context).pop();
            },
          ),
          ListTile(
            title: Text("Price (Low to High)", style: GoogleFonts.poppins( // Apply Google Fonts here
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),),
            trailing: currentSortCriteria == "Price (Low to High)" ? Icon(Icons.check, color: Colors.green) : null,
            onTap: () {
              onSortSelected("Price (Low to High)");
              Navigator.of(context).pop();
            },
          ),
          ListTile(
            title: Text("Highest Rating", style: GoogleFonts.poppins( // Apply Google Fonts here
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),),
            trailing: currentSortCriteria == "Highest Rating" ? Icon(Icons.check, color: Colors.green) : null,
            onTap: () {
              onSortSelected("Highest Rating");
              Navigator.of(context).pop();
            },
          ),
          ListTile(
            title: Text("Lowest Rating", style: GoogleFonts.poppins( // Apply Google Fonts here
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),),
            trailing: currentSortCriteria == "Lowest Rating" ? Icon(Icons.check, color: Colors.green) : null,
            onTap: () {
              onSortSelected("Lowest Rating");
              Navigator.of(context).pop();
            },
          ),
          ListTile(
            title: Text("Alphabetical Order", style: GoogleFonts.poppins( // Apply Google Fonts here
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),),
            trailing: currentSortCriteria == "Alphabetical Order" ? Icon(Icons.check, color: Colors.green) : null,
            onTap: () {
              onSortSelected("Alphabetical Order");
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}