import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

class PrimaryButton_Widget extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;



  double? width;
  double? height;
  double? fontSize;



  PrimaryButton_Widget({super.key,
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
          elevation: 0,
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
