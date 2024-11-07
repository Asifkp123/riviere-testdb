import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/myColors.dart';

class DropDownButton_Widget extends StatefulWidget {

  final List<String> items;
  final double? fontSize;

  const DropDownButton_Widget({super.key,
    required this.items,
    this.fontSize,

  });

  @override
  State<DropDownButton_Widget> createState() => DropDownButton_WidgetState();
}
class DropDownButton_WidgetState extends State<DropDownButton_Widget> {

  String? selectedBuilding;

  @override
  Widget build(BuildContext context) {
    return  DropdownButtonFormField<String>(
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical:5, horizontal: 15),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide.none,

          borderRadius: BorderRadius.circular(15),
        ),
      ),
      value: selectedBuilding,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
      iconSize: 24,
      style: GoogleFonts.poppins(textStyle:
      TextStyle(color:black0000, fontSize: font12)),
      onChanged: (String? newValue) {
        setState(() {
          selectedBuilding = newValue!;
        });
      },
      items: widget.items.map<DropdownMenuItem<String>>((String value) {        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }
}

