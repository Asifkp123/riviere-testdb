
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../../../../../../../../Constants/myColors.dart';
Widget SearchBarWidgetForCustomerApp(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return Container(
    height: height/16.10,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 8,
          offset: Offset(4, 4),
        ),
      ],
    ),
    child: TextField(
      decoration: InputDecoration(
        hintText: 'Search ',
        hintStyle: GoogleFonts.roboto(
            fontWeight: wt400,
            color: grey9B9B,
            fontSize: font14
        ),
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 24,
              width: 1,
              color: grey9B9B.withOpacity(0.45),
            ),
            Padding(
              padding: EdgeInsets.only(right: 10, left: 10),
              child: Image.asset('assets/SearchIcon.png', scale: 1),
            ),
          ],
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
      ),
    ),
  );
}
