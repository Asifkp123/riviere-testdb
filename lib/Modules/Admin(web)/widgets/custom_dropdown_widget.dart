import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../controllers/admin_controllers.dart';

class CustomDropdownWidget extends StatelessWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final String title;
  final Color? textColor;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final double? height;
  final Color? borderColor;
  final double borderRadius;
  final bool showShadow;
  final bool showTitle;
  final String? selectedValue;


  const CustomDropdownWidget({
    super.key,
    required this.items,
    this.fontSize,
    this.label,
    required this.title,
    this.textColor,
    this.fontWeight,
    this.initialValue,
    this.onChanged,
    this.titleAlignment,
    this.itemStyle,
    this.showPrefixIcon = false,
    this.width,
    this.height,
    this.borderColor,
    this.borderRadius = 8.0,
    this.showShadow = false,
    this.showTitle = true,
    this.selectedValue,
  });

  @override
  Widget build(BuildContext context) {
    final dropDownProvider = Provider.of<AdminProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) const SizedBox(height: 10),
        if (showTitle)
          Align(
            alignment: const Alignment(-0.88, 0),
            child: Container(
              child: Text(
                title,
                style: itemStyle ??
                    GoogleFonts.poppins(
                      textStyle: TextStyle(
                        color: grey5454,
                        fontSize: font13,
                        fontWeight: wt400,
                      ),
                    ),
              ),
            ),
          ),
        if (showTitle) const SizedBox(height: 1),
        Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(borderRadius!),
            border: Border.all(color: borderColor ?? greyEBEB),
            boxShadow: showShadow
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, 4),
                      blurRadius: 8,
                      spreadRadius: -1,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      offset: const Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -1,
                    ),
                  ]
                : [],
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              hintStyle: TextStyle(
                color: grey9B9B,
                fontSize: font14,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 15,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(borderRadius ?? 8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(borderRadius ?? 8),
              ),
            ),
            hint: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                child: Text(
                  label ?? "",
                  style: TextStyle(
                    color: textColor ?? grey9B9B,
                    fontSize: fontSize ?? font14,
                    fontWeight: fontWeight ?? FontWeight.w400,
                  ),
                ),
              ),
            ),

            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Colors.black,
            ),
            iconSize: 24,
            style: itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            value: selectedValue != null && items.contains(selectedValue) ? selectedValue : null,
            onChanged: (String? newValue) {
              if (onChanged != null) {
                onChanged!(newValue);
              }
            },
            items: items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Container(
                    child: Text(value,
                      style: itemStyle ??
                          GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: black0000,
                              fontSize: font12,
                              overflow: TextOverflow.ellipsis, // Prevent text breaking
                            ),
                          ),
                      maxLines: 1,),
                ),
                enabled: value != '',  // disable selection
              );
            }).toList(),

            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}
