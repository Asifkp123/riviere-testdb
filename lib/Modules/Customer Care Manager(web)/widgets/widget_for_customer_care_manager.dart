import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';

import '../../../Constants/myColors.dart';
import '../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';

Widget searchBarForWeb(String label,double width,double height){
  return Container(
    height: height,
    width: width,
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
        prefixIcon: const Icon(Icons.search, color: grey9B9B),
        hintText: label,
        hintStyle: const TextStyle(color: grey9B9B),
        filled: true,
        fillColor: Colors.white,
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
      ),
    ),
  );
}

Widget buildDropdownField(String label, List<String> items, ValueNotifier<String?> selectedValueNotifier, Function(String?) onChanged,double width,double height) {
  return Container(
    height: height,
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: Colors.white,
      border: Border.all(color: Color(0xFF9B9B9B)),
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
    ),
  );
}