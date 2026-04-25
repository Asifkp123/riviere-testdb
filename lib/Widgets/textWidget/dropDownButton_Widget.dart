import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';

// class DropDownButton_Widget extends StatefulWidget {
//   final List<String> items;
//   final double? fontSize;
//   final String? label;
//   final Color? textColor;
//   final String? title;
//
//   final FontWeight? fontWeight;
//
//   const DropDownButton_Widget({
//     super.key,
//     required this.items,
//     this.fontSize,
//     this.label,
//     this.title,
//     this.textColor,
//     this.fontWeight,
//   });
//
//   @override
//   State<DropDownButton_Widget> createState() => DropDownButton_WidgetState();
// }
//
// class DropDownButton_WidgetState extends State<DropDownButton_Widget> {
//   String? selectedBuilding;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Align(
//           alignment: const Alignment(-0.88, 0),
//           child: Text(
//             widget.title!,
//             style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                     color: grey9B9B, fontSize: font12, fontWeight: wt400)),
//           ),
//         ),
//         const SizedBox(
//           height: 2,
//         ),
//         DropdownButtonFormField<String>(
//           decoration: InputDecoration(
//             hintStyle: TextStyle(
//               color: grey9B9B,
//               fontSize: font14,
//               fontWeight: FontWeight.w400,
//             ),
//             filled: true,
//             fillColor: Colors.white,
//             contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
//             enabledBorder: OutlineInputBorder(
//               borderSide: const BorderSide(color: Colors.transparent),
//               borderRadius: BorderRadius.circular(15),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderSide: BorderSide.none,
//               borderRadius: BorderRadius.circular(15),
//             ),
//           ),
//           hint: Align(
//             alignment: Alignment.centerLeft,
//             child: Text(
//               widget.label ?? "",
//               style: TextStyle(
//                 color: widget.textColor ?? grey9B9B,
//                 fontSize: widget.fontSize ?? font14,
//                 fontWeight: widget.fontWeight ?? FontWeight.w400,
//               ),
//             ),
//           ),
//           value: selectedBuilding,
//           isExpanded: true,
//           icon: const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
//           iconSize: 24,
//           style: GoogleFonts.poppins(
//             textStyle: TextStyle(color: black0000, fontSize: font12),
//           ),
//           onChanged: (String? newValue) {
//             setState(() {
//               selectedBuilding = newValue!;
//             });
//           },
//           items: widget.items.map<DropdownMenuItem<String>>((String value) {
//             return DropdownMenuItem<String>(
//               value: value,
//               child: Text(value),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_fonts/google_fonts.dart';

class DropDownButton_Widget extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final Color? textColor;
  final String? title;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;
  final Function()? onTaped;

  const DropDownButton_Widget({
    super.key,
    required this.items,
    this.fontSize,
    this.label,
    this.title,
    this.textColor,
    this.fontWeight,
    this.initialValue,
    this.onChanged,
    this.titleAlignment,
    this.itemStyle,
    this.showPrefixIcon = false,
    this.width,
    this.borderColor,
    this.borderRadius,
    this.height,
    this.onTaped,
  });

  @override
  State<DropDownButton_Widget> createState() => _DropDownButton_WidgetState();
}

class _DropDownButton_WidgetState extends State<DropDownButton_Widget> {


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height: widget.height ?? 45,
          width: widget.width ?? double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: TypeAheadField<String>(
            builder: (context, controller, focusNode) {
              // Initialize controller with initialValue
              controller.text = widget.initialValue != '' ? widget.initialValue ?? '' : '';
              return TextField(
                controller: controller,
                focusNode: focusNode,
                style: widget.itemStyle ??
                    GoogleFonts.poppins(
                      textStyle: TextStyle(color: black0000, fontSize: font12),
                    ),
                decoration: InputDecoration(
                  prefixIcon: widget.showPrefixIcon
                      ? Image.asset('assets/icons/coupan.png', scale: 4)
                      : null,
                  hintText: widget.label ?? "",
                  hintStyle: TextStyle(
                    color: grey9B9B,
                    fontSize: font14,
                    fontWeight: FontWeight.w400,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 12,
                  ),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.transparent),
                    borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.transparent),
                    borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
                  ),
                  suffixIcon: const Icon(
                    Icons.keyboard_arrow_down_outlined,
                    color: Colors.black,
                    size: 24,
                  ),
                ),
                onTap: () {
                  // Clear controller if the same value is selected
                  if (controller.text == widget.initialValue) {
                    controller.clear();
                  }
                  if (widget.onTaped != null) {
                    widget.onTaped!();
                  }
                },
              );
            },
            constraints: const BoxConstraints(maxHeight: 200),
            decorationBuilder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: child,
              );
            },
            suggestionsCallback: (pattern) async {
              return widget.items
                  .where((item) => item.toLowerCase().contains(pattern.toLowerCase()))
                  .toList();
            },
            itemBuilder: (context, String suggestion) {
              return ListTile(
                title: Text(
                  suggestion,
                  style: TextStyle(
                    fontSize: font12,
                    fontFamily: "Poppins",
                    color: black0000,
                  ),
                ),
                onTap: widget.onTaped,
              );
            },
            onSelected: (String suggestion) {
              if (widget.onChanged != null) {
                widget.onChanged!(suggestion);
              }
              // Close suggestions after selection
              FocusScope.of(context).unfocus();
            },
            emptyBuilder: (context) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'No items found',
                style: TextStyle(
                  fontSize: font12,
                  fontFamily: "Poppins",
                  color: grey9B9B,
                ),
              ),
            ),
            hideOnEmpty: true,
            hideOnError: true,
            hideOnLoading: true,
          ),
        ),
      ],
    );
  }
}
// class DropDownButton_Widget extends StatefulWidget {
//   final List<String> items;
//   final double? fontSize;
//   final String? label;
//   final Color? textColor;
//   final String? title;
//   final FontWeight? fontWeight;
//   final String? initialValue;
//   final Function(String?)? onChanged;
//   final Alignment? titleAlignment;
//   final TextStyle? itemStyle;
//   final bool showPrefixIcon;
//   final double? width;
//   final Color? borderColor;
//   final double? borderRadius;
//   final double? height;
//   final Function()? onTaped;
//
//
//   const DropDownButton_Widget(
//       {super.key,
//       required this.items,
//       this.fontSize,
//       this.label,
//       this.title,
//       this.textColor,
//       this.fontWeight,
//       this.initialValue,
//       this.onChanged,
//       this.titleAlignment,
//       this.itemStyle,
//       this.showPrefixIcon = false,
//       this.width,
//       this.borderColor,
//       this.borderRadius,
//       this.height,this.onTaped});
//
//   @override
//   State<DropDownButton_Widget> createState() => _DropDownButton_WidgetState();
// }
// class _DropDownButton_WidgetState extends State<DropDownButton_Widget> {
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         if (widget.title != null)
//           Align(
//             alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
//             child: Text(
//               widget.title!,
//               style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                   color: grey5454,
//                   fontSize: font13,
//                   fontWeight: wt400,
//                 ),
//               ),
//             ),
//           ),
//         if (widget.title != null) const SizedBox(height: 1),
//         Container(
//           height: widget.height ?? 45,
//           width: double.infinity,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
//             border: Border.all(color: widget.borderColor ?? Colors.transparent),
//           ),
//           child: DropdownButtonFormField<String>(
//             decoration: InputDecoration(
//               prefixIcon: widget.showPrefixIcon
//                   ? Image.asset('assets/icons/coupan.png', scale: 4)
//                   : null,
//               hintStyle: TextStyle(
//                 color: grey9B9B,
//                 fontSize: font14,
//                 fontWeight: FontWeight.w400,
//               ),
//               filled: true,
//               fillColor: Colors.white,
//               contentPadding: const EdgeInsets.symmetric(
//                 vertical: 5,
//                 horizontal: 12,
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderSide: const BorderSide(color: Colors.transparent),
//                 borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderSide: BorderSide.none,
//                 borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
//               ),
//             ),
//             hint: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 widget.label ?? "",
//                 style: TextStyle(
//                   color: widget.textColor ?? grey9B9B,
//                   fontSize: widget.fontSize ?? font14,
//                   fontWeight: widget.fontWeight ?? FontWeight.w400,
//                 ),
//               ),
//             ),
//             value: widget.initialValue != '' ? widget.initialValue : null,
//             isExpanded: true,
//             icon: const Icon(
//               Icons.keyboard_arrow_down_outlined,
//               color: Colors.black,
//             ),
//             iconSize: 24,
//             style: widget.itemStyle ??
//                 GoogleFonts.poppins(
//                   textStyle: TextStyle(color: black0000, fontSize: font12),
//                 ),
//             onChanged: (String? newValue) {
//               if (widget.onChanged != null) {
//                 widget.onChanged!(newValue);
//               }
//             },
//             items: widget.items.map<DropdownMenuItem<String>>((String value) {
//               return DropdownMenuItem<String>(
//                 onTap: widget.onTaped,
//                 value: value,
//                 child: Text(
//                   value,
//                   style: TextStyle(fontSize: font12),
//                 ),
//               );
//             }).toList(),
//             dropdownColor: whiteFFFF,
//           ),
//         ),
//       ],
//     );
//   }
// }


// class _DropDownButton_WidgetState extends State<DropDownButton_Widget> {
//   String? selectedBuilding;
//
//   @override
//   void initState() {
//     super.initState();
//     selectedBuilding = widget.initialValue;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         if (widget.title != null)
//           Align(
//             alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
//             child: Text(
//               widget.title!,
//               style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                   color: grey5454,
//                   fontSize: font13,
//                   fontWeight: wt400,
//                 ),
//               ),
//             ),
//           ),
//         if (widget.title != null) const SizedBox(height: 1),
//         Container(
//           height: widget.height ?? 45,
//           width: double.infinity,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
//             border: Border.all(color: widget.borderColor ?? Colors.transparent),
//           ),
//           child: DropdownButtonFormField<String>(
//             decoration: InputDecoration(
//               prefixIcon: widget.showPrefixIcon
//                   ? Image.asset('assets/icons/coupan.png', scale: 4)
//                   : null,
//               hintStyle: TextStyle(
//                 color: grey9B9B,
//                 fontSize: font14,
//                 fontWeight: FontWeight.w400,
//               ),
//               filled: true,
//               fillColor: Colors.white,
//               contentPadding: const EdgeInsets.symmetric(
//                 vertical: 5,
//                 horizontal: 12,
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderSide: const BorderSide(color: Colors.transparent),
//                 borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderSide: BorderSide.none,
//                 borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
//               ),
//             ),
//             hint: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 widget.label ?? "",
//                 style: TextStyle(
//                   color: widget.textColor ?? grey9B9B,
//                   fontSize: widget.fontSize ?? font14,
//                   fontWeight: widget.fontWeight ?? FontWeight.w400,
//                 ),
//               ),
//             ),
//             value: selectedBuilding,
//             isExpanded: true,
//             icon: const Icon(
//               Icons.keyboard_arrow_down_outlined,
//               color: Colors.black,
//             ),
//             iconSize: 24,
//             style: widget.itemStyle ??
//                 GoogleFonts.poppins(
//                   textStyle: TextStyle(color: black0000, fontSize: font12),
//                 ),
//             onChanged: (String? newValue) {
//               setState(() {
//                 selectedBuilding = newValue;
//               });
//               if (widget.onChanged != null) {
//                 widget.onChanged!(newValue);
//               }
//             },
//             items: widget.items.map<DropdownMenuItem<String>>((String value) {
//               return DropdownMenuItem<String>(
//                 onTap: widget.onTaped,
//                 value: value,
//                 child: Text(
//                   value,
//                   style: TextStyle(fontSize: font12),
//                 ),
//               );
//             }).toList(),
//             dropdownColor: whiteFFFF,
//           ),
//         ),
//       ],
//     );
//   }
// }

///custom

class CustomDropDownButton extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final String? title;
  final Color? textColor;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;
  final String? selectedItem; // Add selectedItem property

  const CustomDropDownButton({
    super.key,
    required this.items,
    this.fontSize,
    this.label,
    this.title,
    this.textColor,
    this.fontWeight,
    this.initialValue,
    this.onChanged,
    this.titleAlignment,
    this.itemStyle,
    this.showPrefixIcon = false,
    this.width,
    this.borderColor,
    this.borderRadius,
    this.height,
    this.selectedItem
  });

  @override
  State<CustomDropDownButton> createState() => _CustomDropDownButtonState();
}

class _CustomDropDownButtonState extends State<CustomDropDownButton> {
  String? selectedBuilding;

  @override
  void initState() {
    super.initState();
    selectedBuilding = widget.selectedItem ??
        widget.initialValue; // Use selectedItem if available
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height: widget.height ?? 44,
          width: widget.width ?? double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              textSelectionTheme: const TextSelectionThemeData(
                cursorColor: Colors.black,
              ),
            ),
            child: Autocomplete<String>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return widget.items;
                }
                return widget.items.where((String option) {
                  return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                });
              },
              onSelected: (String? newValue) {
                setState(() => selectedBuilding = newValue);
                widget.onChanged?.call(newValue);
              },
              fieldViewBuilder: (BuildContext context, TextEditingController textEditingController, FocusNode focusNode, VoidCallback onFieldSubmitted) {
                return TextFormField(
                  controller: textEditingController,
                  focusNode: focusNode,
                  decoration: InputDecoration(
                    prefixIcon: widget.showPrefixIcon
                        ? Image.asset('assets/icons/coupan.png', scale: 4)
                        : null,
                    suffixIcon: const Icon(
                      Icons.keyboard_arrow_down_outlined,
                      color: Colors.black,
                      size: 24,
                    ), // Added down arrow as suffixIcon
                    hintStyle: TextStyle(
                      color: grey9B9B,
                      fontSize: font14,
                      fontWeight: FontWeight.w400,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 5,
                      horizontal: 15,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
                    ),
                    hintText: widget.label ?? "",
                  ),
                  style: widget.itemStyle ??
                      GoogleFonts.poppins(
                        textStyle: TextStyle(color: black0000, fontSize: font12),
                      ),
                );
              },
              optionsViewBuilder: (BuildContext context, AutocompleteOnSelected<String> onSelected, Iterable<String> options) {
                return Align(
                  alignment: Alignment.topLeft,
                  child: Material(
                    elevation: 4.0,
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: 200,
                        maxWidth: widget.width ?? double.infinity,
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(8.0),
                        itemCount: options.length,
                        itemBuilder: (BuildContext context, int index) {
                          final String option = options.elementAt(index);
                          return GestureDetector(
                            onTap: () => onSelected(option),
                            child: ListTile(
                              title: Text(
                                option,
                                style: widget.itemStyle ??
                                    GoogleFonts.poppins(
                                      textStyle: TextStyle(color: black0000, fontSize: font12),
                                    ),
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
        )
        // Container(
        //   height: widget.height ?? 44,
        //   width: widget.width,
        //   decoration: BoxDecoration(
        //     borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
        //     border: Border.all(color: widget.borderColor ?? Colors.transparent),
        //   ),
        //   child: Theme(
        //     data: Theme.of(context).copyWith(
        //       dropdownMenuTheme: const DropdownMenuThemeData(
        //         // menuItemHeight: 36,        // <-- smaller height per item
        //       ),
        //     ),
        //     child: DropdownButtonFormField<String>(
        //       decoration: InputDecoration(
        //         prefixIcon: widget.showPrefixIcon
        //             ? Image.asset('assets/icons/coupan.png', scale: 4)
        //             : null,
        //         hintStyle: TextStyle(
        //           color: grey9B9B,
        //           fontSize: font14,
        //           fontWeight: FontWeight.w400,
        //         ),
        //         filled: true,
        //         fillColor: Colors.white,
        //         contentPadding: const EdgeInsets.symmetric(
        //           vertical: 5,
        //           horizontal: 15,
        //         ),
        //         enabledBorder: OutlineInputBorder(
        //           borderSide: const BorderSide(color: Colors.transparent),
        //           borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
        //         ),
        //         focusedBorder: OutlineInputBorder(
        //           borderSide: BorderSide.none,
        //           borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
        //         ),
        //       ),
        //       hint: Align(
        //         alignment: Alignment.centerLeft,
        //         child: Text(
        //           widget.label ?? "",
        //           style: TextStyle(
        //             color: widget.textColor ?? grey9B9B,
        //             fontSize: widget.fontSize ?? font14,
        //             fontWeight: widget.fontWeight ?? FontWeight.w400,
        //           ),
        //         ),
        //       ),
        //       value: selectedBuilding,
        //       isExpanded: true,
        //       icon: const Icon(
        //         Icons.keyboard_arrow_down_outlined,
        //         color: Colors.black,
        //       ),
        //       iconSize: 24,
        //       style: widget.itemStyle ??
        //           GoogleFonts.poppins(
        //             textStyle: TextStyle(color: black0000, fontSize: font12),
        //           ),
        //       onChanged: (String? newValue) {
        //         setState(() => selectedBuilding = newValue);
        //         widget.onChanged?.call(newValue);
        //       },
        //       items: widget.items.map<DropdownMenuItem<String>>((String value) {
        //         return DropdownMenuItem<String>(
        //           value: value,
        //           child: Text(value),
        //         );
        //       }).toList(),
        //       dropdownColor: whiteFFFF,
        //     ),
        //   )
        // ),
      ],
    );
  }
}

/// Re-usable searchable dropdown (no external package)
class SearchableDropdown extends StatefulWidget {
  const SearchableDropdown({
    Key? key,
    required this.items,
    this.value,
    this.label,
    this.onChanged,
    this.borderRadius,
    this.showPrefixIcon = false,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.itemStyle,
  }) : super(key: key);

  final List<String> items;
  final String? value;
  final String? label;
  final ValueChanged<String?>? onChanged;
  final double? borderRadius;
  final bool showPrefixIcon;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextStyle? itemStyle;

  @override
  State<SearchableDropdown> createState() => _SearchableDropdownState();
}

class _SearchableDropdownState extends State<SearchableDropdown> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final grey9B9B = const Color(0xFF9B9B9B);
    final whiteFFFF = Colors.white;
    final black0000 = Colors.black;
    final font12 = 12.0;
    final font14 = 14.0;

    // filter list while typing
    List<String> filtered = widget.items
        .where((e) =>
        e.toLowerCase().contains(_controller.text.toLowerCase()))
        .toList();

    return GestureDetector(
      onTap: () {
        _focus.unfocus();
        _showMenu(context, filtered);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          prefixIcon: widget.showPrefixIcon
              ? Image.asset('assets/icons/coupan.png', scale: 4)
              : null,
          hintText: widget.label,
          hintStyle: TextStyle(
            color: widget.textColor ?? grey9B9B,
            fontSize: widget.fontSize ?? font14,
            fontWeight: widget.fontWeight ?? FontWeight.w400,
          ),
          filled: true,
          fillColor: whiteFFFF,
          contentPadding:
          const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                widget.value ?? widget.label ?? '',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: black0000,
                    fontSize: font12,
                  ),
                ),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
          ],
        ),
      ),
    );
  }

  void _showMenu(BuildContext context, List<String> filtered) {
    final RenderBox box = context.findRenderObject() as RenderBox;
    final position = box.localToGlobal(Offset.zero);

    final left = position.dx;
    final top = position.dy + box.size.height + 4;
    final width = box.size.width;
    const itemHeight = 36.0; // reduced height

    final maxVisible = (MediaQuery.of(context).size.height - top - 100) ~/
        itemHeight; // leave some margin
    final menuHeight =
        (filtered.length.clamp(1, maxVisible) * itemHeight) + 60; // + search

    // reset search when re-open
    _controller.text = '';
    filtered = widget.items; // initial full list

    showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(left, top, left + width, 0),
      constraints: BoxConstraints(
        minWidth: width,
        maxWidth: width,
        maxHeight: menuHeight,
      ),
      color: Colors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 15)),
      items: [
        PopupMenuItem<String>(
          padding: EdgeInsets.zero,
          child: StatefulBuilder(
            builder: (context, setStateSB) {
              // rebuild only the menu when typing
              final filteredSB = widget.items
                  .where((e) => e
                  .toLowerCase()
                  .contains(_controller.text.toLowerCase()))
                  .toList();

              return SizedBox(
                width: width,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                      child: TextField(
                        controller: _controller,
                        focusNode: _focus,
                        decoration: InputDecoration(
                          hintText: 'Search...',
                          isDense: true,
                          contentPadding:
                          const EdgeInsets.symmetric(horizontal: 8),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        onChanged: (_) => setStateSB(() {}),
                      ),
                    ),
                    const Divider(height: 8),
                    Expanded(
                      child: Scrollbar(
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: filteredSB.length,
                          itemExtent: itemHeight,
                          itemBuilder: (_, index) {
                            final value = filteredSB[index];
                            return InkWell(
                              onTap: () {
                                Navigator.pop(context, value);
                              },
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                                  child: Text(
                                    value,
                                    style: widget.itemStyle ??
                                        GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              color: Colors.black,
                                              fontSize: 12),
                                        ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ).then((selected) {
      if (selected != null) {
        setState(() {});
        widget.onChanged?.call(selected);
      }
    });
  }
}
