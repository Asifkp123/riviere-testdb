import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Constants/fontSize.dart';
import '../Constants/fontWeights.dart';
import '../Constants/myColors.dart';

class TextFormField2_Widget extends StatelessWidget {
  final TextEditingController? controller;
  // final String hintText;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final double? length;
  final String title;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final Color? titleColor;
  final bool readOnly;

  const TextFormField2_Widget(
      {super.key,
      this.controller,
      // required this.hintText,
      required this.validator,
      this.keyboardType,
      this.length,
      required this.title,
      this.inputFormatters,
      this.onChanged,
      this.titleColor,
      this.readOnly=false});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Row(
          children: [
            const SizedBox(
              width: 15,
            ),
            Text(
              title,
              style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                      color: titleColor ?? grey9B9B,
                      fontSize: font12,
                      fontWeight: wt400)),
            ),
          ],
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
          padding: EdgeInsets.only(bottom: 10),
          height: height / 18.7,
          width: length ?? width / 2.3,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType ?? TextInputType.name,
            decoration: InputDecoration(
              // hintText: hintText,
              labelStyle: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: font14,
                  color: black0000,
                ),
              ),
              floatingLabelBehavior: FloatingLabelBehavior.always,

              border: const OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
            ),
            inputFormatters: inputFormatters,
            validator: validator,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
