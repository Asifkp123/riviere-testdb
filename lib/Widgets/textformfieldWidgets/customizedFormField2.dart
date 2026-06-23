import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';

class TextFormField2_Widget extends StatelessWidget {
  final TextEditingController? controller;
  // final String hintText;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final  TextCapitalization? textCapitalization;

  final double? length;
  final String title;
  final bool? enabled;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final bool? showMandatoryIcon;
  final bool? readOnly;
  final VoidCallback? onPressed;
  final FocusNode? focusNode;

  const TextFormField2_Widget({
    super.key,
    this.controller,
    // required this.hintText,
    required this.validator,
    this.keyboardType,
    this.textCapitalization,
    this.length,
    required this.title,
    this.enabled,
    this.inputFormatters,
    this.onChanged,
    this.showMandatoryIcon = false,
    this.readOnly = false,
    this.onPressed,
    this.focusNode,
  });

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
              width: 14,
            ),
            Text(
              title,
              style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                      color: grey5454, fontSize: font13, fontWeight: wt400)),
            ),
            showMandatoryIcon == true
                ? Text(
                    ' *',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: red04700,
                            fontSize: font13,
                            fontWeight: wt400)),
                  )
                : SizedBox(),
          ],
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
          // height: height / 18.7,
          width: length ?? width / 2.25,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: TextFormField(
            focusNode: focusNode,
            onTap:onPressed,
            controller: controller,
            readOnly: readOnly??false,
            keyboardType: keyboardType ?? TextInputType.name,
            textCapitalization:textCapitalization?? TextCapitalization.none,
            decoration: InputDecoration(

              contentPadding: const EdgeInsets.only(bottom: 10, left: 10),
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
