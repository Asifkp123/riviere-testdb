import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/Route_Controllers.dart';
import 'package:riviere/Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

class SalesExecutiveListForAssignCancelDSRScreen extends StatelessWidget {
  final List<Map<String, String>> salesmen = [
    {
      'name': 'Rahman Ali',
      'empId': '1030',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Amir',
      'empId': '1030',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Rahman Ali',
      'empId': '1030',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Samad',
      'empId': '1032',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Rashied',
      'empId': '1520',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Rahman Ali',
      'empId': '1030',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
  ];

  SalesExecutiveListForAssignCancelDSRScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RouteProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Add Sales Executive',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: Column(
        children: [
          // Search Bar
          sizedBoxHT18,
          SearchBar_Widget(
            length: width / 1.08,
            label: "Search Name, EMP ID",
          ),
          // Salesman List
          Expanded(
            child: ListView.builder(
              itemCount: salesmen.length,
              itemBuilder: (context, index) {
                return Consumer<RouteProvider>(
                  builder: (context, provider, child) {
                    return GestureDetector(
                      onTap: () {
                        provider.setSelectedExecutiveIndex(index);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 15),
                        margin: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        decoration: BoxDecoration(
                          color: provider.selectedExecutiveIndex == index
                              ? Colors.blue.shade50
                              : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          // border: Border.all(
                          //   color: provider.selectedExecutiveIndex == index
                          //       ? Colors.blue
                          //       : Colors.transparent,
                          //   width: 2,
                          // ),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.1),
                              spreadRadius: 0.5,
                              blurRadius: 1,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/Rahman.png",
                                      scale: 4,
                                    ),
                                    sizedBoxWT10,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: salesmen[index]['name']!,
                                          fontSize: font14,
                                          fontweight: wt500,
                                          color: black1111,
                                        ),
                                        RichText(
                                          text: TextSpan(
                                            text: 'EMP ID ',
                                            style: TextStyle(
                                              color: grey5454,
                                              fontSize: font12,
                                              fontWeight: wt600,
                                            ),
                                            children: <TextSpan>[
                                              TextSpan(
                                                text: salesmen[index]['empId']!,
                                                style: TextStyle(
                                                  color: blue8ED0,
                                                  fontSize: font12,
                                                  fontWeight: wt600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text_Widget(
                                          text: salesmen[index]['phone']!,
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                        Text_Widget(
                                          text: salesmen[index]['eid']!,
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxHT12,
                                // Radio Button
                                Container(
                                  width: width / 15,
                                  height: height / 37,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color:
                                        provider.selectedExecutiveIndex == index
                                            ? greenC346
                                            : Colors.transparent,
                                    border: Border.all(
                                      color: provider.selectedExecutiveIndex ==
                                              index
                                          ? greenC346
                                          : Colors.grey,
                                      width: 2,
                                    ),
                                  ),
                                  child: provider.selectedExecutiveIndex ==
                                          index
                                      ? Icon(Icons.check,
                                          color: whiteFFFF, size: 18)
                                      : null, // Show green check when selected
                                ),
                                // Radio(
                                //   value: index,
                                //   groupValue: provider.selectedIndex,
                                //   onChanged: (value) {
                                //     provider.setSelectedIndex(value!);
                                //   },
                                //   activeColor: Colors.blue,

                                // ),
                              ],
                            ),
                            sizedBoxHT18,
                            Row(
                              children: [
                                Container(
                                  // width: width / 1.5,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 7),
                                  decoration: BoxDecoration(
                                    color:
                                        provider.selectedExecutiveIndex == index
                                            ? Colors.white
                                            : Colors.blue.shade50,
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(15),
                                        bottomRight: Radius.circular(15)),
                                  ),
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: "In charge Route",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: blue3F9D,
                                      ),
                                      sizedBoxWT8,
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 2.5, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: Colors.white,
                                        ),
                                        child: Text_Widget(
                                          text: "102",
                                          fontSize: font12,
                                          fontweight: wt400,
                                          color: black0000,
                                        ),
                                      ),
                                      sizedBoxWT8,
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 2.5, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: Colors.white,
                                        ),
                                        child: Text_Widget(
                                          text: "110",
                                          fontSize: font12,
                                          fontweight: wt400,
                                          color: black0000,
                                        ),
                                      ),
                                      sizedBoxWT8,
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 2.5, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: whiteFFFF,
                                        ),
                                        child: Text_Widget(
                                          text: "111",
                                          fontSize: font12,
                                          fontweight: wt400,
                                          color: black0000,
                                        ),
                                      ),
                                      sizedBoxWT8,
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 2.5, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: Colors.white,
                                        ),
                                        child: Text_Widget(
                                          text: "112",
                                          fontSize: font12,
                                          fontweight: wt400,
                                          color: black0000,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 10, right: 15, left: 15),
            child: TextFormField_Widget(
              hintText: "Type Here",
              title: "Remarks",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Route';
                }
                return null;
              },
            ),
          ),
        ],
      ),
      // Floating Action Button with Cancel and Send Request Buttons
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
        decoration: BoxDecoration(
          color: whiteF7F7,
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.black.withOpacity(0.2),
          //     blurRadius: 6,
          //     offset: const Offset(0, 3),
          //   ),
          // ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SecondaryButton_Widget(
                text: 'Cancel',
                onPressed: () {
                  // Action for Cancel button
                  back(context);
                },
              ),
            ),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                backgroundColor: blue3F9D,
                text: 'Assign',
                onPressed: () {
                  if (provider.selectedExecutive == true) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertBox_SuccessfullyAssigned(),
                    );
                    Future.delayed(const Duration(seconds: 3), () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop(); 
                    });
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
