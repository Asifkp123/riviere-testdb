import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Constants/fontSize.dart';
import '../Constants/myColors.dart';

class LocationTextfield_Widget extends StatelessWidget {
  final TextEditingController? controller;
  final VoidCallback? onPressed;
  final bool? readOnly;
  final String? Function(String?) validator;
  final FocusNode? focusNode;

  LocationTextfield_Widget({
    super.key,
    this.controller,
    this.onPressed,
    this.readOnly = false,
    required this.validator,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      onTap:onPressed,
      readOnly: readOnly!,
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(),
      style: GoogleFonts.poppins(textStyle:  TextStyle(
        fontSize: font14,
        color:black0000,
      ),),
      decoration: InputDecoration(
        filled: true,
        fillColor: whiteFFFF,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: whiteFFFF),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: whiteFFFF),
        ),
        // errorBorder:InputBorder.none,
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: whiteFFFF),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: whiteFFFF),
        ),
        suffixIcon: IconButton(
          icon: Image.asset('assets/mapButton.png',scale: 3.5,),
          onPressed: onPressed,
        ),
      ),
      validator: validator,
    );
  }
}
