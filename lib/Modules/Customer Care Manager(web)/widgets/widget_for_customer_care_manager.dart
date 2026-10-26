import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';

import '../../../Constants/myColors.dart';
import '../../../Constants/navigator_key.dart';
import '../../../Models/ComplaintTypeModel.dart';
import '../../../Models/newProductModel.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import 'calenderWidgetforCustomerCareManager.dart';

Widget searchBarForWeb(String label, double width, double height, double fontSize, double iconSize) {
  return Container(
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
void showSearchDialog(
    String title,
    List<String> items,
    ValueNotifier<String?> selectedValueNotifier,
    Function(String?) onChanged,
    ) {
  TextEditingController searchController = TextEditingController();
  List<String> filteredList = List.from(items);

  showDialog(
    context: navigatorKey.currentContext!, // or pass context
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            contentPadding: const EdgeInsets.all(5),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
              side: BorderSide(
                width: 0.5,
                color: Colors.black,
              ),
            ),
            title: Text(title,style: const TextStyle(fontSize: 16),),
            content: SizedBox(
              width: 200,
              height: 400,
              child: Column(
                children: [
                  TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: "Search $title...",
                      hintStyle: const TextStyle(fontSize: 14),
                      prefixIcon: const Icon(Icons.search),
                      border: const OutlineInputBorder(),
                    ),

                    onChanged: (value) {
                      setState(() {
                        filteredList = items
                            .where((item) => item
                            .toLowerCase()
                            .contains(value.toLowerCase()))
                            .toList();
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: filteredList.isEmpty
                        ? const Center(child: Text("No results",style: TextStyle(fontSize: 16),))
                        : ListView.builder(
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) {
                        final item = filteredList[index];

                        return ListTile(
                          title: Text(item,style: TextStyle(fontSize: 14),),
                          onTap: () {
                            selectedValueNotifier.value = item;
                            onChanged(item);
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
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
    double iconSize, {
      bool isSearchable = false, // ✅ NEW FLAG
      Color? borderColor,
    }) {
  if (isSearchable) {
    return GestureDetector(
      onTap: () {
        showSearchDialog(
          label,
          items,
          selectedValueNotifier,
          onChanged,
        );
      },
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.white,
          border: Border.all(color: borderColor ?? const Color(0xFF9B9B9B), width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: ValueListenableBuilder<String?>(
                valueListenable: selectedValueNotifier,
                builder: (context, value, _) {
                  return Text(
                    overflow: TextOverflow.ellipsis,
                    value ?? label,
                    style: TextStyle(
                      fontSize: fontSize,
                      color: value == null
                          ? const Color(0xFF545454)
                          : Colors.black,
                    ),
                  );
                },
              ),
            ),
            Icon(Icons.keyboard_arrow_down, size: iconSize),
          ],
        ),
      ),
    );
  }


  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: Colors.white,
      border: Border.all(color: borderColor ?? const Color(0xFF9B9B9B), width: 1),
    ),
    child: Row(
      children: [
        Expanded(
          child: ValueListenableBuilder<String?>(
            valueListenable: selectedValueNotifier,
            builder: (context, selectedValue, child) {
              return Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: DropdownButton<String>(
                  dropdownColor: Colors.white,
                  hint: Text(
                    label,
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF545454),
                      fontWeight: FontWeight.w500,
                      fontSize: fontSize,
                    ),
                  ),
                  value: selectedValue,
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: fontSize,
                  ),
                  isExpanded: true,
                  underline: Container(),
                  icon: Icon(Icons.keyboard_arrow_down,
                      size: iconSize, color: const Color(0xFF545454)),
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
                          fontWeight: FontWeight.w500,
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
Widget buildProductDropdownField(
    String label,
    List<ProductSelection> items,
    ValueNotifier<ProductSelection?> selectedValueNotifier,
    Function(ProductSelection?) onChanged,
    double width,
    double height,
    double fontSize,
    double iconSize,
    ) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: Colors.white,
      border: Border.all(color: Color(0xfff9B9B9B)),      // boxShadow: [
      //   BoxShadow(
      //     color: Colors.black.withOpacity(0.1),
      //     blurRadius: 4,
      //     offset: const Offset(0, 2),
      //   ),
      //   BoxShadow(
      //     color: Colors.black.withOpacity(0.2),
      //     blurRadius: 6,
      //     spreadRadius: -0.25,
      //     offset: const Offset(0, 4),
      //   ),
      // ],
    ),
    child: Row(
      children: [
        Expanded(
          child: ValueListenableBuilder<ProductSelection?>(
            valueListenable: selectedValueNotifier,
            builder: (context, selectedValue, child) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: DropdownButton<ProductSelection>(
                  hint: Text(
                    label,
                    style: TextStyle(
                      fontSize: fontSize,
                      color: const Color(0xFF545454),
                        fontWeight: FontWeight.w400

                    ),
                  ),
                  value: selectedValue,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w400
                  ),
                  isExpanded: true,
                  underline: Container(),
                  icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
                  onChanged: (ProductSelection? value) {
                    selectedValueNotifier.value = value;
                    onChanged(value);
                  },
                  items: items.map((ProductSelection item) {
                    return DropdownMenuItem<ProductSelection>(
                      value: item,
                      child: Text(
                        item.productName,
                        style: TextStyle(
                          fontSize: fontSize,
                          color: Colors.black,
                          fontWeight: FontWeight.w400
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




Widget buildComplaintTypeDropdownField(
    String label,
    List<ComplaintType> items,
    ValueNotifier<ComplaintType?> selectedValueNotifier,
    Function(ComplaintType?) onChanged,
    double width,
    double height,
    double fontSize,
    double iconSize,
    ) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: Colors.white,
      border: Border.all(color: Color(0xfff9B9B9B)),
      // boxShadow: [
      //   BoxShadow(
      //     color: Colors.black.withOpacity(0.1),
      //     blurRadius: 4,
      //     offset: const Offset(0, 2),
      //   ),
      //   BoxShadow(
      //     color: Colors.black.withOpacity(0.2),
      //     blurRadius: 6,
      //     spreadRadius: -0.25,
      //     offset: const Offset(0, 4),
      //   ),
      // ],
    ),
    alignment: Alignment.center,
    child: Row(
      children: [
        Expanded(
          child: ValueListenableBuilder<ComplaintType?>(
            valueListenable: selectedValueNotifier,

            builder: (context, selectedValue, child) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: DropdownButton<ComplaintType>(
                  hint: Text(
                    label,
                    style: TextStyle(
                      color: grey9B9B,
                      fontWeight: FontWeight.w400,
                      fontSize: fontSize,
                    ),
                  ),
                  value: selectedValue,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontSize: fontSize,
                  ),
                  isExpanded: true,
                  underline: Container(),
                  icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
                  onChanged: (ComplaintType? value) {
                    selectedValueNotifier.value = value;
                    onChanged(value);
                  },
                  items: items.map((ComplaintType item) {
                    return DropdownMenuItem<ComplaintType>(
                      value: item,
                      child: Text(
                        item.name,
                        style: TextStyle(
                          fontSize: fontSize,
                          color: Colors.black,
                          fontWeight: FontWeight.w400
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
Widget buildDropdownFieldService({
  required String label,
  required List<String> items,
  required ValueNotifier<String?> selectedValueNotifier,
  required Function(String?) onChanged,
  required double width,
  required double height,
  required double fontSize,
  required double iconSize,
}) {
  // ✅ remove duplicate values
  final List<String> uniqueItems = items.toSet().toList();

  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: Colors.white,
      border: Border.all(color: const Color(0xFF9B9B9B)),
    ),
    alignment: Alignment.center,
    child: ValueListenableBuilder<String?>(
      valueListenable: selectedValueNotifier,
      builder: (context, selectedValue, child) {

        // ✅ prevent invalid dropdown value crash
        final String? safeValue =
        uniqueItems.contains(selectedValue) ? selectedValue : null;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: DropdownButton<String>(
            hint: Text(
              label,
              style: TextStyle(
                fontSize: fontSize,
                color: const Color(0xFF9B9B9B),
                fontWeight: FontWeight.w400,
              ),
            ),
            value: safeValue,
            isExpanded: true,
            underline: const SizedBox(),
            icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
            onChanged: uniqueItems.isNotEmpty ? onChanged : null,
            items: uniqueItems.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: TextStyle(
                    fontSize: fontSize,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    ),
  );
}

// Widget buildDropdownFieldService({
//   required String label,
//   required List<String> items,
//   required ValueNotifier<String?> selectedValueNotifier,
//   required Function(String?) onChanged,
//   required double width,
//   required double height,
//   required double fontSize,
//   required double iconSize,
// }) {
//   return Container(
//     width: width,
//     height: height,
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(30),
//       color: Colors.white,
//       border: Border.all(color: const Color(0xFF9B9B9B)),
//     ),
//     alignment: Alignment.center,
//     child: ValueListenableBuilder<String?>(
//       valueListenable: selectedValueNotifier,
//       builder: (context, selectedValue, child) {
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           child: DropdownButton<String>(
//             hint: Text(
//               label,
//               style: TextStyle(
//                 fontSize: fontSize,
//                 color: const Color(0xFF9B9B9B),
//                 fontWeight: FontWeight.w400,
//               ),
//             ),
//             value: selectedValue,
//             isExpanded: true,
//             underline: const SizedBox(),
//             icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
//             onChanged: items.isNotEmpty ? onChanged : null,
//             items: items.map((String item) {
//               return DropdownMenuItem<String>(
//                 value: item,
//                 child: Text(
//                   item,
//                   style: TextStyle(
//                     fontSize: fontSize,
//                     color: Colors.black,
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         );
//       },
//     ),
//   );
// }
