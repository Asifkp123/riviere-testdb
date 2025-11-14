import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';

class CustomAutocomplete extends StatelessWidget {
  final String title;
  final String hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final FontWeight? hintTextWeight;
  final List<String> options;
  final void Function(String) onSelected;
  final void Function(String)? onChanged;
  final TextStyle? titleStyle;
  final TextStyle? optionStyle;
  final double borderRadius;
  final double? width;
  final double? height;
  final Color? borderColor;
  final bool showTitle;
  final bool showShadow;
  final Color? backgroundColor;
  final TextEditingController? controller;  // Added controller parameter

  const CustomAutocomplete({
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
    this.controller,     this. onChanged,  // Added this.controller
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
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
                    textStyle: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
            ),
          ),
        if (showTitle) const SizedBox(height: 1),
        Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.white,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor ?? Colors.grey[300]!),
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
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              return options
                  .where((String option) => option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (
                BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted,
                ) {
              // Use the provided controller if available
              final effectiveController = controller ?? fieldTextEditingController;

              return TextField(
                controller: effectiveController,
                focusNode: fieldFocusNode,
                onChanged: onChanged,
                decoration: InputDecoration(
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  // border: const OutlineInputBorder(
                  //   borderRadius: BorderRadius.all(Radius.circular(8)),
                  //   borderSide:
                  //   BorderSide(width: 0.5, color: Colors.transparent),
                  // ),
                  border: UnderlineInputBorder(borderSide: BorderSide.none),
                  hintText: hintText,
                  hintStyle: TextStyle(
                    color: hintTextColor ?? const Color(0xFF545454),
                    fontSize: hintTextSize ?? 14,
                    fontWeight: hintTextWeight ?? FontWeight.w400,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      fieldFocusNode.requestFocus();
                    },
                    child: const Icon(Icons.keyboard_arrow_down,
                        color: Color(0xFF545454)),
                  ),
                ),
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF545454),
                ),
              );
            },
            onSelected: onSelected,
            optionsViewBuilder: (
                BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options,
                ) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    width: MediaQuery.of(context).size.width - 30,
                    height: 200,
                    color: Colors.white,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: MediaQuery.of(context).size.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(option,
                                    style: optionStyle ??
                                        const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF545454),
                                        )),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class CustomAutocompleteForRoute extends StatelessWidget {
  final String title;
  final String hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final FontWeight? hintTextWeight;
  final List<String> options;
  final void Function(String) onSelected;
  final void Function(String)? onChanged;
  final TextStyle? titleStyle;
  final TextStyle? optionStyle;
  final double borderRadius;
  final double? width;
  final double? height;
  final Color? borderColor;
  final bool showTitle;
  final bool showShadow;
  final Color? backgroundColor;
  final TextEditingController? controller;

  const CustomAutocompleteForRoute({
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
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;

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
                    textStyle: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
            ),
          ),
        if (showTitle) const SizedBox(height: 1),

        /// Input Container
        Container(
          height: height,
          width: screenWidth,
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.white,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor ?? Colors.grey[300]!),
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

          /// Autocomplete widget
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              return options
                  .where((String option) => option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,

            /// FIELD VIEW BUILDER
            fieldViewBuilder: (
                BuildContext context,
                TextEditingController internalController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted,
                ) {
              /// --- FIX: SYNC EXTERNAL & INTERNAL CONTROLLERS ---
              if (controller != null) {
                // Set initial text when building
                internalController.text = controller!.text;

                // Sync internal → external controller
                internalController.addListener(() {
                  if (controller!.text != internalController.text) {
                    controller!.text = internalController.text;
                    controller!.selection = internalController.selection;
                  }
                });
              }

              return TextField(
                controller: internalController, // Use internal controller!
                focusNode: fieldFocusNode,
                onChanged: onChanged,
                decoration: InputDecoration(
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                  border: UnderlineInputBorder(borderSide: BorderSide.none),
                  hintText: hintText,
                  hintStyle: TextStyle(
                    color: hintTextColor ?? const Color(0xFF545454),
                    fontSize: hintTextSize ?? 14,
                    fontWeight: hintTextWeight ?? FontWeight.w400,
                  ),
                  suffixIcon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Color(0xFF545454),
                  ),
                ),
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF545454),
                ),
              );
            },

            /// ON SELECTED
            onSelected: onSelected,

            /// OPTIONS DROPDOWN VIEW
            optionsViewBuilder: (
                BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options,
                ) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    width: MediaQuery.of(context).size.width - 30,
                    height: 200,
                    color: Colors.white,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () => onSelected(option),
                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: MediaQuery.of(context).size.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  option,
                                  style: optionStyle ??
                                      const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF545454),
                                      ),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}


class CustomDropdown extends StatelessWidget {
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

  const CustomDropdown({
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
    this.value, this.focusNode, this.nextFocusNode
  });

  @override
  Widget build(BuildContext context) {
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
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: const Offset(0, 4),
                blurRadius: 10,
                spreadRadius: -1,
              ),
            ]
                : [],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            hint: Text(
              hintText,
              style: TextStyle(
                color: hintTextColor ?? const Color(0xFF545454),
                fontSize: hintTextSize ?? 14,
                fontWeight: hintTextWeight ?? FontWeight.w400,
              ),
            ),
            // ✅ Prevent error by ensuring value exists in options
            value: options.contains(value) ? value : null,

            items: options.toSet().map((String option) {
              return DropdownMenuItem<String>(
                value: option,
                child: Text(
                  option,
                  style: optionStyle ??
                      const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF545454),
                      ),
                ),
              );
            }).toList(),

            onChanged: onSelected,
            focusNode: focusNode,
          ),

        ),
      ],
    );
  }
}


// class CustomDropdown extends StatelessWidget {
//   final String title;
//   final String hintText;
//   final double? hintTextSize;
//   final Color? hintTextColor;
//   final FontWeight? hintTextWeight;
//   final List<String> options;
//   final void Function(String?) onSelected;
//   final TextStyle? titleStyle;
//   final TextStyle? optionStyle;
//   final double borderRadius;
//   final double? width;
//   final double? height;
//   final Color? borderColor;
//   final bool showTitle;
//   final bool showShadow;
//   final Color? backgroundColor;
//   final String? defaultValue; // Added default value
//
//   const CustomDropdown({
//     super.key,
//     required this.title,
//     required this.hintText,
//     required this.options,
//     required this.onSelected,
//     this.titleStyle,
//     this.optionStyle,
//     this.borderRadius = 8.0,
//     this.height,
//     this.borderColor,
//     this.showTitle = true,
//     this.width,
//     this.showShadow = false,
//     this.backgroundColor,
//     this.hintTextSize,
//     this.hintTextColor,
//     this.hintTextWeight,
//     this.defaultValue, // Initialize default value
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     // Remove duplicate values
//     final uniqueOptions = options.toSet().toList();
//
//     // Debugging: Print the list of options
//     print("Dropdown Options: $uniqueOptions");
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (showTitle) const SizedBox(height: 10),
//         if (showTitle)
//           Align(
//             alignment: const Alignment(-0.88, 0),
//             child: Text(
//               title,
//               style: titleStyle ??
//                   GoogleFonts.poppins(
//                     textStyle: const TextStyle(
//                       color: Color(0xFF545454),
//                       fontSize: 13,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//             ),
//           ),
//         if (showTitle) const SizedBox(height: 5),
//         Container(
//           height: height,
//           width: width,
//           decoration: BoxDecoration(
//             color: backgroundColor ?? Colors.white,
//             borderRadius: BorderRadius.circular(borderRadius),
//             border: Border.all(color: borderColor ?? const Color(0xFFEBEBEB)),
//             boxShadow: showShadow
//                 ? [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.1),
//                 offset: const Offset(0, 4),
//                 blurRadius: 8,
//                 spreadRadius: -1,
//               ),
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.2),
//                 offset: const Offset(0, 4),
//                 blurRadius: 10,
//                 spreadRadius: -1,
//               ),
//             ]
//                 : [],
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           child: DropdownButtonFormField<String>(
//             value: uniqueOptions.contains(defaultValue) ? defaultValue : null, // Ensure valid value
//             decoration: const InputDecoration(
//               border: InputBorder.none,
//               contentPadding: EdgeInsets.zero,
//             ),
//             hint: Text(
//               hintText,
//               style: TextStyle(
//                 color: hintTextColor ?? const Color(0xFF545454),
//                 fontSize: hintTextSize ?? 14,
//                 fontWeight: hintTextWeight ?? FontWeight.w400,
//               ),
//             ),
//             items: uniqueOptions.map((String option) {
//               return DropdownMenuItem<String>(
//                 value: option,
//                 child: Text(
//                   option,
//                   style: optionStyle ??
//                       const TextStyle(
//                         fontWeight: FontWeight.w500,
//                         color: Color(0xFF545454),
//                       ),
//                 ),
//               );
//             }).toList(),
//             onChanged: onSelected,
//           ),
//         ),
//       ],
//     );
//   }
// }


