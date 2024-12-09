import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';

class Text_Widget extends StatelessWidget {

  final String text;
  final Color? color;
  final FontWeight? fontweight;
  final double fontSize;
  final TextAlign? textAlign;
  final TextOverflow? textOverflow;

  const Text_Widget( {super.key,
  required this.text,
    this.color,
    this.fontweight,
    required this.fontSize,
    this.textAlign,
    this.textOverflow
  }
  );

  @override
  Widget build(BuildContext context) {
    return Text(
      text,style: GoogleFonts.poppins(
        textStyle: TextStyle(
          color: color??black0000,
          fontWeight:fontweight??wt400,
          fontSize: fontSize,
          overflow: textOverflow
        ),
    ),textAlign: textAlign,
    );
  }
}
