import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../Constants/fontWeights.dart';

class IconTextButton_Widget extends StatelessWidget {
  final String image;
  final String label;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? labelColor;
  final Color? iconColor;
  final bool selected;

  double? width;
  double? height;
  double? fontSize;
  double? borderRadius;
  double? scale;

  bool? isSelected;

  final Color? borderColor;

  IconTextButton_Widget({super.key,
    required this.image,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.labelColor,
    this.iconColor,
    this.selected = false,
    this.width,
    this.height,
    this.fontSize,
    this.borderRadius,
    this.scale,
    this.isSelected,
    this.borderColor,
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
          decoration: BoxDecoration(
            color: backgroundColor,
            // color: isSelected! ? blue8ED0 : whiteFFFF ,
            borderRadius:BorderRadius.circular(borderRadius??16),
              border: Border.all(color: borderColor ?? Colors.transparent)

          ),

          child:
          Row(
            mainAxisAlignment: MainAxisAlignment.center,

                 children: [

                 Image.asset(image,
                   color:iconColor,
                  scale: scale??2,),

                  Padding(
                    padding: const EdgeInsets.only(left: 4 ),
                    child: Text( label,style: GoogleFonts.poppins(
                       textStyle: TextStyle(
                           color: labelColor??whiteFFFF ,
                           fontWeight: wt400,
                           fontSize: fontSize??font14),)
                     ),
                  ),
                 ],
          ),
        ),
      );
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(borderRadius ?? 16),
      child: Container(
        height: height ?? 41,
        width: width ?? 192,
        decoration: BoxDecoration(
          color: backgroundColor,
          // color: isSelected! ? blue8ED0 : whiteFFFF ,
          borderRadius: BorderRadius.circular(borderRadius ?? 16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              color: iconColor,
              scale: scale ?? 2,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 2),
              child: Text(label,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: labelColor ?? whiteFFFF,
                        fontWeight: wt400,
                        fontSize: fontSize ?? font14),
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
