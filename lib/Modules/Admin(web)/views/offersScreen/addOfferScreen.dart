import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddOfferScreen extends StatelessWidget {
  const AddOfferScreen({super.key});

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
                title: 'Add Offer',
                fontSize: 16,
                fontWeight: wt600,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        height: 250,
                        width: 250,
                        decoration: BoxDecoration(
                            // image: DecorationImage(
                            //     image:
                            //         AssetImage('assets/adminImages/petbottle.png')),
                            color: whiteF4F4,
                            borderRadius: BorderRadius.circular(12)),
                        child: Image.asset(
                          'assets/adminImages/offercard1.png',
                          scale: 2,
                        ),
                      ),
                      sizedBoxHT10,
                      Text_Widget(
                        text: '  • Dimensions: 600px × 1200px ',
                        fontSize: 12,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                      Text_Widget(
                        text: '  • Maximum File Size: 2 MB',
                        fontSize: 12,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                  sizedBoxWT15,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 250,
                        child: Column(
                          children: [
                            buildTextField('Offer Name', 'Demo Offer Name', 270,
                                null, null),
                            sizedBoxHT10,
                            CategoryDropDown(),
                            sizedBoxHT10,
                            buildTextField('Description',
                                'Riviere 500ml Bottle', 270, 73, 3),
                          ],
                        ),
                      ),
                      sizedBoxHT10,
                      Text_Widget(
                        text: '  • Minimum Size: 400px × 800px ',
                        fontSize: 12,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                      Text_Widget(
                        text: '  • Format: JPG, PNG',
                        fontSize: 12,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  )
                ],
              ),
              sizedBoxHT20,
              Row(
                children: [
                  Expanded(
                      child:
                          PrimaryButton_Widget(text: 'Save', onPressed: () {}))
                ],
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
    padding: EdgeInsets.all(8),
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
  final List<String> categories = [
    'Dubai',
    'Abu Dhabi',
    'Al Ain',
    'Sharjah',
    'Ajman',
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 6,
        horizontal: 11,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Region',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          SizedBox(
            height: 30,
            width: 250,
            child: Consumer<AdminProvider>(
              builder: (context, categoryProvider, child) {
                return DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: categoryProvider.selectedRegion,
                    items: categories.map((category) {
                      return DropdownMenuItem<String>(
                        value: category,
                        child: Text(
                          category,
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      categoryProvider.updateRegion(value!,context);
                    },
                    icon: Icon(Icons.keyboard_arrow_down_outlined,
                        color: Colors.black),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
