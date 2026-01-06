
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
Widget dynamicContainerSubApp({
  required String imagePath,
  required String text,
  required double width,
  required double height,
  required double scale,
  required VoidCallback onTap, // Add onTap parameter
}) {

  return GestureDetector(
    onTap: onTap, // Assign the onTap function here
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.withOpacity(0.15), width: 1),
        borderRadius: BorderRadius.circular(33),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.2), // Blue shadow
            offset: Offset(0, 4),
            blurRadius: 10,
            spreadRadius: -4,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // Center the content
        children: [
          Image.asset(
            imagePath,
            scale: scale,
          ),
          // SizedBox(height: 8), // Add some spacing between image and text
          SizedBox(height: 3), // Add some spacing between image and text
          Text(
            text,
            style: GoogleFonts.balooChettan2(
              fontSize: width/13.96,
              // fontSize: width/10.96,
              color: Color(0xFF3F9DFF),
              fontWeight: FontWeight.w900,
            ),
            overflow: TextOverflow.ellipsis, // Prevents overflow and keeps text in one line
            textAlign: TextAlign.center, // Centers the text
          ),
        ],
      ),
    ),
  );
}


Widget dynamicContainerSubApp2({
  required String imagePath,
  required String text,
  required double width,
  required double height,
  required double scale,
  required VoidCallback onTap, // Add onTap parameter
}) {
  return GestureDetector(
    onTap: onTap, // Assign the onTap function here
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.withOpacity(0.15), width: 1),
        borderRadius: BorderRadius.circular(33),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.2), // Blue shadow
            offset: Offset(0, 4),
            blurRadius: 10,
            spreadRadius: -4,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // Center the content
        children: [
          Image.asset(
            imagePath,
            scale: scale,
          ),
          SizedBox(height: 8), // Add some spacing between image and text
          Text(
            text,
            style: GoogleFonts.balooChettan2(
              fontSize: width/13.96,
              color: Color(0xFF3F9DFF),
              fontWeight: FontWeight.w900,
            ),
            overflow: TextOverflow.ellipsis, // Prevents overflow and keeps text in one line
            textAlign: TextAlign.center, // Centers the text
          ),
        ],
      ),
    ),
  );
}
