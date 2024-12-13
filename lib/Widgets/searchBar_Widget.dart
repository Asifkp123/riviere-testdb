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
  final String? hintText;
  final Color? textColor;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final Widget? suffixIcon;

   const SearchBar_Widget({
    super.key,
    this.length,
    this.iconColor,
    this.label,
    this.textColor,
    this.hintText,
    this.suffixIcon, this.controller, this.onChanged,

  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: height / 15,
      width: length ?? width / 1,
      child: TextField(
        controller: controller, // Added controller
        onChanged: onChanged,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.only(bottom: 11),
          filled: true,
          fillColor: whiteFFFF,
          hintText: label,
          hintStyle: GoogleFonts.poppins(
            textStyle: TextStyle(
                fontSize: font14,
                fontWeight: wt400,
                color: textColor ?? grey5454),
          ),
          prefixIcon: Icon(
            Icons.search,
            color: iconColor ?? black0000,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
