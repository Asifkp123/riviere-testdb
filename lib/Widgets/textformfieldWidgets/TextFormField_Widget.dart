import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

class TextFormField_Widget extends StatelessWidget {
  final TextEditingController? controller;
  // final String hintText;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final double? length;
  final String? title;
  final String? hintText;
  final Color? titleColor;
  final double? fontSize;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final bool? showMandatoryIcon;
  final bool? readOnly;
  final bool? enabled;
  final VoidCallback? onPressed;
  final FocusNode? focusNode;
  final Widget? suffixIcon;

  const TextFormField_Widget({
    super.key,
    this.controller,
    // required this.hintText,
    required this.validator,
    this.keyboardType,
    this.length,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.titleColor,
    this.fontSize,
    this.hintText,
    this.showMandatoryIcon = false,
    this.readOnly = false,
    this.enabled = false,
    this.onPressed,
    this.focusNode,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.symmetric(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Row(
              children: [
                Text(
                  title!,
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: titleColor ?? grey5454,
                          fontSize: font12,
                          fontWeight: wt400)),
                ),
                showMandatoryIcon == true
                    ? Text(
                        ' *',
                        style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                                color:  red04700,
                                fontSize: font13,
                                fontWeight: wt400)),
                      )
                    : SizedBox(),
              ],
            ),
          ),
          const SizedBox(
            height: 2,
          ),
          Container(
            // height: height / 18.7,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
            ),
            child: TextFormField(
              focusNode: focusNode,
              readOnly: readOnly!,
              onTap: onPressed,
              controller: controller,
              maxLines: null,
              keyboardType: keyboardType ?? TextInputType.name,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(vertical: 1, horizontal: 10),
                hintText: hintText,
                hintStyle: TextStyle(
                    fontSize: font11, fontWeight: wt400, color: grey9B9B),
                // hintText: hintText,
                labelStyle: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: font12,
                    color: black0000,
                  ),
                ),
                floatingLabelBehavior: FloatingLabelBehavior.always,
                suffixIcon: suffixIcon,
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 30,
                  minHeight: 30,
                ),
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
      ),
    );
  }
}

/// Prevents entering a leading '0' while allowing the field to be cleared.
class NoLeadingZeroInputFormatter extends TextInputFormatter {
  const NoLeadingZeroInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }
    if (newValue.text.startsWith('0')) {
      return oldValue;
    }
    return newValue;
  }
}
