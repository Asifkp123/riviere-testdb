import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CreateNotificationScreen extends StatelessWidget {
  const CreateNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1), // Shadow color
                spreadRadius: 2, // Spread radius
                blurRadius: 5, // Blur radius
                offset: Offset(0, 1), // Changes the position of the shadow
              ),
            ],
          ),
          width: 580,
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Appbar_Widget(
                title: 'Create Notification',
                fontSize: 16,
                fontWeight: wt600,
              ),
              CategoryDropDown(),
              sizedBoxHT10,
              buildTextField('Title', 'Demo Title', null, null, null),
              sizedBoxHT10,
              buildTextField('Description', 'Demo description', null, 73, 3),
              sizedBoxHT20,
              PrimaryButton_Widget(
                text: 'Save',
                onPressed: () {},
                width: 580,
              )
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildTextFieldGroup(String location) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text_Widget(
        text: location,
        fontSize: 16,
        fontweight: wt400,
      ),
      SizedBox(height: 10),
      buildTextField('Off %', '5', null, null, null),
      SizedBox(height: 10),
      buildTextField('MRP Price', '10 AED', null, null, null),
      SizedBox(height: 10),
      buildTextField('Selling Price', '9 AED', null, null, null),
    ],
  );
}

Widget buildTextField(
    String label, String hint, double? width, double? height, int? maxline) {
  return Container(
    width: width ?? double.infinity,
    margin: EdgeInsets.symmetric(horizontal: 4),
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 1,
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        SizedBox(
          height: height ?? 30,
          child: TextField(
            maxLines: maxline ?? 1,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: hint,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: (text) {
              // Handle the text input
              print('Input: $text');
            },
          ),
        )
      ],
    ),
  );
}

class CategoryDropDown extends StatelessWidget {
  CategoryDropDown({super.key});
  final List<String> Employees = [
    'Sales Executive',
    'Driver',
    'Store Operator',
    'CC Agent',
    'Cashier',
    'Head Cashier',
    'Finance Manager',
    'Service Technician',
    'Sales Manager',
    'CC Manager',
    'Store Manager',
    'Branch Manager'
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: greyEBEB,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Text(
              'Notification To',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ),
          CustomAutocomplete(
              height: 30,
              backgroundColor: greyEBEB,
              title: '',
              showTitle: false,
              hintText: 'Select Employee',
              options: Employees,
              onSelected: (String selection) {})
        ],
      ),
    );
  }
}
