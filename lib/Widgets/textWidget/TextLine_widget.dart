import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';

class TextLine_Widget extends StatelessWidget {

  final String text;
  final Color? color;
  final FontWeight? fontweight;
  final double fontSize;
  final Color? lineColor;
  final double? lineThickness;


  const TextLine_Widget({super.key,
    required this.text,
    this.color,
    this.fontweight,
    required this.fontSize,
    this.lineColor,
    this.lineThickness


  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,style: GoogleFonts.poppins(
        textStyle: TextStyle(
          color: color??grey9B9B,
          fontWeight:fontweight??wt400,
          fontSize: fontSize,
          decoration: TextDecoration.lineThrough,
          decorationColor: lineColor??grey9B9B,
          decorationThickness: lineThickness??2,


        ),
    ),
    );
  }
}
