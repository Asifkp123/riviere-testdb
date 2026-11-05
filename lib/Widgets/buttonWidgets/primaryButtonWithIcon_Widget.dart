
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';

class PrimaryButtonWithIcon_Widget extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
 // final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;
  final String? image;
  final Color? iconColor;



  double? width;
  double? height;
  double? fontSize;
  double? radius;



  PrimaryButtonWithIcon_Widget({super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
   // this.shapeBorder,
    this.fontweight,
    this.textColor,
    this.image,
    this.iconColor,
    this.width,
    this.height,
    this.fontSize,
    this.radius

  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(radius ?? 49),
        child: Ink(
          width: width ?? 118,
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
          decoration: BoxDecoration(
            color: backgroundColor ?? blue3F9D,
            borderRadius: BorderRadius.circular(radius ?? 49),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: textColor ?? whiteFFFF,
                    fontWeight: fontweight ?? wt600,
                    fontSize: fontSize ?? 14,
                  ),
                ),
              ),
              sizedBoxWT3,
              ImageIcon(
                AssetImage(image ?? 'assets/icons/reverceArrow.png'),
                color: iconColor ?? whiteFFFF,
                size: 13,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
