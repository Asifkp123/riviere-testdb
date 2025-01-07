import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

class Add_Operators_TextFormField_WidgetBranch extends StatefulWidget {
  final TextEditingController? controller;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final double? length;
  final String? title;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final Color? titleColor;
  final InputDecoration? decoration;
  final Color? borderColor;
  final double? fieldHeight;

  const Add_Operators_TextFormField_WidgetBranch({
    super.key,
    this.controller,
    required this.validator,
    this.keyboardType,
    this.length,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.decoration,
    this.titleColor,
    this.borderColor,
    this.fieldHeight
  });

  @override
  _Add_Operators_TextFormField_WidgetBranchState createState() => _Add_Operators_TextFormField_WidgetBranchState();
}

class _Add_Operators_TextFormField_WidgetBranchState extends State<Add_Operators_TextFormField_WidgetBranch> {
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: widget.titleColor ?? grey9B9B,
                  fontSize: font12,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        // Container for TextFormField
        Container(
          padding: EdgeInsets.only(bottom: 10),
          height: widget.fieldHeight??height / 17.7,
          width: widget.length ?? width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: TextFormField(

            controller: widget.controller,
            keyboardType: widget.keyboardType ?? TextInputType.name,
            decoration:  widget.decoration ?? InputDecoration(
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
              errorText: null, // This will remove the internal error message
            ),
            inputFormatters: widget.inputFormatters,
            validator: (value) {
              _errorMessage = widget.validator(value);
              return _errorMessage; // Display the error message from custom validator
            },
            onChanged: widget.onChanged,
          ),
        ),

        // Display the error message below the TextFormField container
        if (_errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              _errorMessage!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: font12,
                  color: Colors.red,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
