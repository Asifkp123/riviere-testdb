import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomDropdownForAddCustomer extends StatelessWidget {
  final String title;
  final String hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final FontWeight? hintTextWeight;
  final List<String> options;
  final void Function(String?) onSelected;
  final TextStyle? titleStyle;
  final TextStyle? optionStyle;
  final double borderRadius;
  final double? width;
  final double? height;
  final Color? borderColor;
  final bool showTitle;
  final bool showShadow;
  final Color? backgroundColor;
  final String? value;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final String? initialValue;

  const CustomDropdownForAddCustomer({
    super.key,
    required this.title,
    required this.hintText,
    required this.options,
    required this.onSelected,
    this.titleStyle,
    this.optionStyle,
    this.borderRadius = 8.0,
    this.height,
    this.borderColor,
    this.showTitle = true,
    this.width,
    this.showShadow = false,
    this.backgroundColor,
    this.hintTextSize,
    this.hintTextColor,
    this.hintTextWeight,
    this.value,
    this.focusNode,
    this.nextFocusNode,
    this.initialValue
  });

  @override
  Widget build(BuildContext context) {
    final String? dropdownValue = value ??
        (initialValue != null && options.contains(initialValue)
            ? initialValue
            : null);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) const SizedBox(height: 10),
        if (showTitle)
          Align(
            alignment: const Alignment(-0.88, 0),
            child: Text(
              title,
              style: titleStyle ??
                  GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
            ),
          ),
        if (showTitle) const SizedBox(height: 5),
        Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
              color: backgroundColor ?? Colors.white,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor ?? const Color(0xFFEBEBEB)),
            boxShadow: showShadow
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, 4),
                      blurRadius: 8,
                      spreadRadius: -1,
                    ),
                  ]
                : [],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Focus(
            focusNode: focusNode,
            onKeyEvent: (node, event) {
              if (event is KeyDownEvent) {
                if (event.logicalKey == LogicalKeyboardKey.tab) {
                  if (nextFocusNode != null) {
                    nextFocusNode?.requestFocus();
                    return KeyEventResult.handled;
                  }
                }
              }
              return KeyEventResult.ignored;
            },
            child: DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: TextStyle(
                fontSize: 15,
                fontFamily: 'Google Poppins',
              ),
              hint: Text(
                hintText,
                style: TextStyle(
                  color: hintTextColor ?? const Color(0xFF545454),
                  fontSize: hintTextSize ?? 13,
                  fontWeight: hintTextWeight ?? FontWeight.w400,
                ),
              ),
              value: dropdownValue,
              items: options.map((String option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(
                    option,
                    style: optionStyle ??
                        const TextStyle(
                          fontSize: 15,
                          fontFamily: 'Google Poppins',
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF545454),
                        ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                onSelected(value);
                if (nextFocusNode != null) {
                  nextFocusNode?.requestFocus();
                }
              },
              iconEnabledColor: Colors.grey,
              menuMaxHeight: 300,
              isExpanded: true,
            ),
          ),
        ),
      ],
    );
  }
}
