import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../../../Constants/myColors.dart';

class SecondaryButtonGM extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;


  double? width;
  double? height;
  double? fontSize;


  SecondaryButtonGM({super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.width,
    this.height,
    this.fontSize,
    this.borderColor,
    this.textColor

  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,

      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor??whiteFFFF,
        side:BorderSide(width: 1,
          color:borderColor ?? blue3F9D,),
        shape:  RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25), // Rounded corners
        ),
        fixedSize: Size(width??177,height??41),
      ),
      child:
      Text(text,style: GoogleFonts.poppins(
        textStyle: TextStyle(
            color:textColor??blue3F9D,
            fontWeight: wt600,
            fontSize: fontSize??14),)
      ),
    );
  }
}


class PrimaryButtonGM extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;



  double? width;
  double? height;
  double? fontSize;



  PrimaryButtonGM({super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.shapeBorder,
    this.fontweight,
    this.textColor,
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
        backgroundColor: backgroundColor??blue3F9D,
        fixedSize: Size(width??177,height??41),
        shape:shapeBorder,
      ),
      child:
      Text(text,style: GoogleFonts.poppins(
        textStyle: TextStyle(
            color: textColor??whiteFFFF,
            fontWeight: fontweight??wt600,
            fontSize: fontSize??14),)
      ),
    );
  }
}

