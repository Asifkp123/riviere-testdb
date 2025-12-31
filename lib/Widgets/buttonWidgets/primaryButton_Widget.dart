import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
class PrimaryButton_Widget extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;
  final Color? borderColor;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final bool? showLoader;
  double? width;
  double? height;
  double? fontSize;
  final Widget? child;
  PrimaryButton_Widget({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.shapeBorder,
    this.fontweight,
    this.textColor,
    this.borderColor,
    this.width,
    this.height,
    this.fontSize,
    this.focusNode,
    this.nextFocusNode,
    this.showLoader=false,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      autofocus: true,
      focusNode: focusNode,

      onPressed: onPressed,
      style: ElevatedButton.styleFrom(

          elevation: 2,
          backgroundColor: backgroundColor ?? blue3F9D,
          fixedSize: Size(width ?? 177, height ?? 41),
          shape: shapeBorder,
          side: BorderSide(color: borderColor ?? Colors.transparent)),
      child: showLoader!?Center(child: CircularProgressIndicator(color: clFFFFFF,)):child?? Text(text,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
                color: textColor ?? whiteFFFF,
                fontWeight: fontweight ?? wt600,
                fontSize: fontSize ?? 14),
          )),
    );
  }
}

// for AddProduct
class PrimaryButton_Widget_AddProduct extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? fontSize;
  final Widget? child;

  PrimaryButton_Widget_AddProduct({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.shapeBorder,
    this.fontweight,
    this.textColor,
    this.width,
    this.height,
    this.fontSize,
    this.child, // ✅ Add this
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: backgroundColor ?? blue3F9D,
        fixedSize: Size(width ?? 177, height ?? 41),
        shape: shapeBorder,
      ),
      child: child ?? // ✅ Use child if provided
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
    );
  }
}
