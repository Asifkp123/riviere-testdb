import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../../Constants/myColors.dart';

class SecondaryButton_Widget extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;


  double? width;
  double? height;
  double? fontSize;


  SecondaryButton_Widget({super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.width,
    this.height,
    this.fontSize,

  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed:
      onPressed,

      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        side:const BorderSide(width: 1,
          color:blue3F9D,),
        shape:  RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25), // Rounded corners
        ),
        fixedSize: Size(width??177,height??41),
      ),
      child:
      Text(text,style: GoogleFonts.poppins(
        textStyle: TextStyle(
            color:blue3F9D,
            fontWeight: wt600,
            fontSize: fontSize??14),)
      ),
    );
  }
}
