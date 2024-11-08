import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../Constants/myColors.dart';

class SearchBar_Widget extends StatelessWidget {
  final double? length;
  final Color? iconColor;
  final String? label;
  final Color? textColor;
   const SearchBar_Widget({super.key,
    this.length,
    this.iconColor, this.label, this.textColor,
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
          hintText: label,
          hintStyle: GoogleFonts.poppins(
              textStyle:TextStyle(
                  fontSize: font14,
                  fontWeight: wt400,
                  color: textColor??grey5454 ),

              ),

          prefixIcon: Icon(Icons.search,color: iconColor??black0000,),
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
