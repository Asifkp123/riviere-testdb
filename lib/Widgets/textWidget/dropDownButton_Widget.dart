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


  const DropDownButton_Widget(
      {super.key,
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
      this.height,this.onTaped});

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
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: widget.showPrefixIcon
                  ? Image.asset('assets/icons/coupan.png', scale: 4)
                  : null,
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
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
            ),
            hint: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.label ?? "",
                style: TextStyle(
                  color: widget.textColor ?? grey9B9B,
                  fontSize: widget.fontSize ?? font14,
                  fontWeight: widget.fontWeight ?? FontWeight.w400,
                ),
              ),
            ),
            value: widget.initialValue != '' ? widget.initialValue : null,
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Colors.black,
            ),
            iconSize: 24,
            style: widget.itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            onChanged: (String? newValue) {
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            },
            items: widget.items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                onTap: widget.onTaped,
                value: value,
                child: Text(
                  value,
                  style: TextStyle(fontSize: font12),
                ),
              );
            }).toList(),
            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}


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
          width: widget.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: widget.showPrefixIcon
                  ? Image.asset('assets/icons/coupan.png', scale: 4)
                  : null,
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
            ),
            hint: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.label ?? "",
                style: TextStyle(
                  color: widget.textColor ?? grey9B9B,
                  fontSize: widget.fontSize ?? font14,
                  fontWeight: widget.fontWeight ?? FontWeight.w400,
                ),
              ),
            ),
            value: selectedBuilding,
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Colors.black,
            ),
            iconSize: 24,
            style: widget.itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            onChanged: (String? newValue) {
              setState(() {
                selectedBuilding = newValue; // Update selectedBuilding
              });
              if (widget.onChanged != null) {
                widget.onChanged!(newValue); // Call onChanged callback
              }
            },
            items: widget.items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}
