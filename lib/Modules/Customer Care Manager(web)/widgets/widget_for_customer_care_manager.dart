import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';

import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import 'calenderWidgetforCustomerCareManager.dart';

// Widget searchBarForWeb(String label, double width, double height, double fontSize, double iconSize) {
//   return Container(
//     width: width,
//     height: height,
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(30),
//       border: Border.all(color: grey9B9B),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.1),
//           blurRadius: 4,
//           offset: const Offset(0, 2),
//         ),
//         BoxShadow(
//           color: Colors.black.withOpacity(0.2),
//           blurRadius: 6,
//           spreadRadius: -0.25,
//           offset: const Offset(0, 4),
//         ),
//       ],
//     ),
//     child: TextField(
//       decoration: InputDecoration(
//         prefixIcon: Icon(Icons.search, color: grey9B9B, size: iconSize),
//         hintText: label,
//         hintStyle: TextStyle(color: grey9B9B, fontSize: fontSize),
//         filled: true,
//         fillColor: Colors.white,
//         contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
//         alignLabelWithHint: true,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(30),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     ),
//   );
// }
//
// Widget buildDateField(String label, bool isFromDate, double height, double fontSize, double iconSize) {
//   return IntrinsicWidth(
//     child: Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//        height: height,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(30),
//         color: whiteFFFF,
//         border: Border.all(color: grey9B9B),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 6,
//             spreadRadius: -0.25,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.calendar_month_outlined,
//             size: iconSize,
//             color: grey5454,
//           ),
//           const SizedBox(width: 2),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: fontSize,
//               color: grey5454,
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
//
//
// Widget buildDropdownField(
//     String label,
//     List<String> items,
//     ValueNotifier<String?> selectedValueNotifier,
//     Function(String?) onChanged,
//     double width,
//     double height,
//     double fontSize,
//     double iconSize,
//     ) {
//   return Container(
//     width: width,
//     height: height,
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(30),
//       color: Colors.white,
//       border: Border.all(color: const Color(0xFF9B9B9B)),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.1),
//           blurRadius: 4,
//           offset: const Offset(0, 2),
//         ),
//         BoxShadow(
//           color: Colors.black.withOpacity(0.2),
//           blurRadius: 6,
//           spreadRadius: -0.25,
//           offset: const Offset(0, 4),
//         ),
//       ],
//     ),
//     child: Row(
//       children: [
//         Expanded(
//           child: ValueListenableBuilder<String?>(
//             valueListenable: selectedValueNotifier,
//             builder: (context, selectedValue, child) {
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//                 child: DropdownButton<String>(
//                   hint: Text(
//                     label,
//                     style: TextStyle(
//                       fontSize: fontSize,
//                       color: Colors.black,
//                     ),
//                   ),
//                   value: selectedValue,
//                   isExpanded: true,
//                   underline: Container(),
//                   icon: Icon(Icons.arrow_drop_down, size: iconSize),
//                   onChanged: (value) {
//                     selectedValueNotifier.value = value;
//                     onChanged(value);
//                   },
//                   items: items.map((String item) {
//                     return DropdownMenuItem<String>(
//                       value: item,
//                       child: Text(
//                         item,
//                         style: TextStyle(
//                           fontSize: fontSize,
//                           color: Colors.black,
//                         ),
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     ),
//   );
// }
Widget searchBarForWeb(String label, double width, double height, double fontSize, double iconSize) {
Widget searchBarForWeb(String label,double width,double height){
  return Container(
    height: height,
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      border: Border.all(color: grey9B9B),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 6,
          spreadRadius: -0.25,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: TextField(
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search, color: grey9B9B, size: iconSize),
        hintText: label,
        hintStyle: TextStyle(color: grey9B9B, fontSize: fontSize),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
        alignLabelWithHint: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}

Widget buildDateField(String label, bool isFromDate,double width,double height) {
  return Container(
    height: height,
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: whiteFFFF,
      border: Border.all(color: grey9B9B),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 6,
          spreadRadius: -0.25,
          offset: const Offset(0, 4),
        ),
      ],

    ),
    child: Center(
      child: LeftCalendarTextfield_Widget(
        label: label,
        iconColor: grey5454,
        isFromDate: isFromDate,
Widget buildDateField(String label, bool isFromDate,double width, double height, double fontSize, double iconSize,) {
  return IntrinsicWidth(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: whiteFFFF,
        border: Border.all(color: grey9B9B),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_month_outlined,
            size: iconSize,
            color: grey5454,
          ),
          const SizedBox(width: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: fontSize,
              color: grey5454,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget buildDropdownField(
    String label,
    List<String> items,
    ValueNotifier<String?> selectedValueNotifier,
    Function(String?) onChanged,
    double width,
    double height,
    double fontSize,
    double iconSize,
    ) {
Widget buildDropdownField(String label, List<String> items, ValueNotifier<String?> selectedValueNotifier, Function(String?) onChanged,double width,double height) {
  return Container(
    height: height,
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: Colors.white,
      border: Border.all(color: const Color(0xFF9B9B9B)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 6,
          spreadRadius: -0.25,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: ValueListenableBuilder<String?>(
          valueListenable: selectedValueNotifier,
          builder: (context, selectedValue, child) {
            return DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: selectedValue == null ? label : null,
                labelStyle:TextStyle(color:black1111,fontSize: width/13,fontWeight: FontWeight.w400),
                border: InputBorder.none,
              ),
              value: selectedValue,style: TextStyle(color:black1111,fontSize: width/13,fontWeight: FontWeight.w400),
              onChanged: (value) {
                selectedValueNotifier.value = value;
                onChanged(value);
              },
              iconSize: width/7,
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item,style:TextStyle(color:black1111,fontSize: width/13,fontWeight: FontWeight.w400) ,),
                );
              }).toList(),
            );
          },
        ),
      ),
    child: Row(
      children: [
        Expanded(
          child: ValueListenableBuilder<String?>(
            valueListenable: selectedValueNotifier,
            builder: (context, selectedValue, child) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: DropdownButton<String>(
                  hint: Text(
                    label,
                    style: TextStyle(
                      fontSize: fontSize,
                      color: Colors.black,
                    ),
                  ),
                  value: selectedValue,
                  isExpanded: true,
                  underline: Container(),
                  icon: Icon(Icons.arrow_drop_down, size: iconSize),
                  onChanged: (value) {
                    selectedValueNotifier.value = value;
                    onChanged(value);
                  },
                  items: items.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: TextStyle(
                          fontSize: fontSize,
                          color: Colors.black,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}


