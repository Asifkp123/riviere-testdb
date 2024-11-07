import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../Constants/myColors.dart';

class SearchBar_Widget extends StatelessWidget {
  final double? length;
  const SearchBar_Widget({super.key,
    this.length
  });

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
          height:height/18.7,
          width: length??width/1,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color:whiteFFFF,
          ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Search",
          hintStyle: GoogleFonts.poppins(
              textStyle:TextStyle(
                  fontSize: font14,
                  fontWeight: wt400,
                  color: grey5454 ),

              ),
          prefixIcon: const Icon(Icons.search,color: black0000,),
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
