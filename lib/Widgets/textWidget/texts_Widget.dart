import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';

class Text_Widget extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? fontweight;
  final double fontSize;
  final int? maxLine;
  final TextAlign? textAlign;
  final TextOverflow? textOverflow;

  const Text_Widget({
    super.key,
    required this.text,
    this.color,
    this.fontweight,
    required this.fontSize,
    this.maxLine,
    this.textAlign,
    this.textOverflow,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: (maxLine == null || maxLine == 0) ? null : maxLine,
      overflow: textOverflow, // ✅ CORRECT PLACE
      textAlign: textAlign,
      style: GoogleFonts.poppins(
        textStyle: TextStyle(
          decoration: TextDecoration.none,
          fontFamily: 'Poppins',
          color: color ?? black0000,
          fontWeight: fontweight ?? wt400,
          fontSize: fontSize,
        ),
      ),
    );
  }
}
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;

  const GradientText({
    required this.text,
    required this.style,
    required this.gradient,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(
        text,
        style: style.copyWith(color: whiteFFFF), // Set a dummy color
      ),
    );
  }
}

