import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../controllers/customerDetailScreenController.dart';

class TextFormField_Widget_for_RegionDropDown extends StatefulWidget {
  final TextEditingController? controller;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final double? length;
  final String? title;
  final List<String> dropdownItems;
  final ValueChanged<String>? onChanged;
  final Color? titleColor;
  final Color? borderColor;
  final double? fieldHeight;

  const TextFormField_Widget_for_RegionDropDown({
    super.key,
    this.controller,
    required this.validator,
    this.keyboardType,
    this.length,
    this.title,
    required this.dropdownItems,
    this.onChanged,
    this.titleColor,
    this.borderColor,
    this.fieldHeight,
  });

  @override
  _TextFormField_Widget_for_RegionDropDownState createState() =>
      _TextFormField_Widget_for_RegionDropDownState();
}

class _TextFormField_Widget_for_RegionDropDownState
    extends State<TextFormField_Widget_for_RegionDropDown> {
  String? selectedValue;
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
              widget.title ?? "",
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: widget.titleColor ?? Colors.grey.shade600,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        Container(
          height: widget.fieldHeight ?? height / 18.7,
          width: widget.length ?? width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            // border: Border.all(color: widget.borderColor ?? Colors.grey),
            color: Colors.white,
          ),
          child: ButtonTheme(
            alignedDropdown: true,  // Adds padding to align with text field
            child: DropdownButtonFormField<String>(
              value: selectedValue,
              alignment: Alignment.centerLeft,
              icon: const Icon(Icons.arrow_drop_down),
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                // contentPadding: EdgeInsets.symmetric(horizontal: 10),
                border: InputBorder.none,
              ),
              dropdownColor: Colors.white,
              menuMaxHeight: 300,
              borderRadius: BorderRadius.circular(23),
              hint: Text(
                "Select Region",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              items: widget.dropdownItems.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
                    child: Text(
                      value,
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  selectedValue = newValue;
                });
                if (widget.onChanged != null) {
                  widget.onChanged!(newValue!);
                }
              },
              validator: widget.validator,
              isDense: true,  // Reduces the overall size of dropdown
              isExpanded: false,  // Allows dropdown to be smaller than field
            ),
          ),
        ),

        if (_errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              _errorMessage!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 12,
                  color: Colors.red,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
      ],
    );
  }
}



