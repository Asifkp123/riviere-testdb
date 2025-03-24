
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';

class ContainerButton_Widget extends StatelessWidget {

  final String label;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? labelColor;
  final FontWeight? fontweight;




  double? width;
  double? height;
  double? fontSize;
  double?  borderRadius;




  ContainerButton_Widget({super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.labelColor,
    this.width,
    this.height,
    this.fontSize,
    this.borderRadius,
    this.fontweight


  });

  @override
  Widget build(BuildContext context) {
    return
      InkWell(
        onTap:onPressed ,

        borderRadius: BorderRadius.circular(borderRadius??16),
        child: Container(
          height: height??41,
          width: width??192,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: backgroundColor??redB0004,
            // color: isSelected! ? blue8ED0 : whiteFFFF ,
            borderRadius:BorderRadius.circular(borderRadius??50),

          ),

          child:
          Center(
            child: Text( label,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
              textStyle: TextStyle(
                  color: labelColor??whiteFFFF ,
                  fontWeight: fontweight??wt600,
                  fontSize: fontSize??font12),)
            ),
          ),
        ),
      );
  }
}
