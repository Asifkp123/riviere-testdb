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
   LocationTextfield_Widget({super.key,this.controller,this.onPressed,  this.readOnly = false,required this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap:onPressed,
      readOnly: readOnly!,
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(),
      style: GoogleFonts.poppins(textStyle:  TextStyle(
        fontSize: font14,
        color:black0000,
      ),),
      decoration: InputDecoration(
        focusedBorder: InputBorder.none,
        enabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        suffixIcon: IconButton(
          icon: Image.asset('assets/mapButton.png'),
          onPressed: onPressed,
        ),
      ),
      validator: validator,
    );
  }
}
