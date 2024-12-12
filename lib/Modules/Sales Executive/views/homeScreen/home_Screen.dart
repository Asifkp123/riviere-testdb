import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Sales%20Executive/phoneOrder_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesHomeScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrder2_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/newHomeContainer.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/addButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/basicButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/calendarBox_Widget.dart';
import '../../../../Widgets/containerWidgets/homeContainer_Widget.dart';
//import '../../../Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen.dart';
import '../../salesDetails_Screen.dart';
import 'enquiryHomeScreen.dart';
import 'followUpHomeScreen.dart';

class HomeScreenForSalesExecutive extends StatelessWidget {
  const HomeScreenForSalesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    int phoneOrderCount = 10;
    bool showPhoneOrderCount = phoneOrderCount == 0 ? false : true;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: height / 16.86,
              width: width / 1.03,
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 13),
              decoration: BoxDecoration(
                border: Border.all(color: whiteE6E6, width: 0.5),
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Consumer<MainProvider>(builder: (context, value, child) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomButton(
                      height: 35,
                      text: 'Enquiries',
                      text1: '',
                      radius: 13,
                      backgroundColor: value.currentTabHome == 'Enquiries'
                          ? blue3F9D
                          : greyF3F3,
                      textColor: value.currentTabHome == 'Enquiries'
                          ? whiteFFFF
                          : black0000,
                      onPressed: () {
                        value.updateTabHome('Enquiries');

                      },
                    ),
                    sizedBoxWT10,
                    Flexible(
                      child: CustomButton(
                        text: 'Sales',
                        height: 35,
                        text1: '',
                        radius: 13,
                        backgroundColor: value.currentTabHome == 'Sales'
                            ? blue3F9D
                            : greyF3F3,
                        textColor: value.currentTabHome == 'Sales'
                            ? whiteFFFF
                            : black0000,
                        onPressed: () {
                          value.updateTabHome('Sales');
                        },
                      ),
                    ),
                    sizedBoxWT10,
                    CustomButton(
                      text: 'Follow-Up',
                      text1: '',
                      radius: 13,
                      height: 35,
                      backgroundColor: value.currentTabHome == 'Follow-Up'
                          ? blue3F9D
                          : greyF3F3,
                      textColor: value.currentTabHome == 'Follow-Up'
                          ? whiteFFFF
                          : black0000,
                      onPressed: () {
                        value.updateTabHome('Follow-Up');
                      },
                    ),
                  ],
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16, right: 5, left: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SearchBar_Widget(
                    label: "Search Building Name & Customer Name",
                    length: width / 1.3,
                  ),
                  const CalenderBox_Widget(
                    iconColor: blue3F9D,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: width / 1.09,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Consumer<MainProvider>(builder: (context, value, child) {
                    return value.currentTabHome == 'Enquiries'
                        ? Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 5, vertical: 3),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(18)),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.list,
                                  color: blue3F9D,
                                  size: 20,
                                ),
                                Text(
                                  "100",
                                  style: TextStyle(
                                      color: blue3F9D,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500),
                                )
                              ],
                            ),
                          )
                        :value.currentTabHome == 'Sales'
                            ? Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(18)),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.list,
                                      color: blue3F9D,
                                      size: 20,
                                    ),
                                    Text(
                                      "6",
                                      style: TextStyle(
                                          color: blue3F9D,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                ),
                              )
                            : Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(18)),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.list,
                                      color: blue3F9D,
                                      size: 20,
                                    ),
                                    Text(
                                      "7",
                                      style: TextStyle(
                                          color: blue3F9D,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                ),
                              );
                  }),
                  sizedBoxWT3,
                  SizedBox(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.corporate_fare_outlined,
                          size: 12,
                          color: black0000,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: 'Building',
                          fontSize: font12,
                          color: grey8181,
                        ),
                      ],
                    ),
                  ),
                  sizedBoxWT3,
                  SizedBox(
                    child: Row(
                      children: [
                        const Image(
                          image: AssetImage('assets/icons/stackIcon.png'),
                          width: 12,
                          color: black0000,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: 'floor',
                          fontSize: font12,
                          color: grey8181,
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(
                  //   child: Row(
                  //     children: [
                  //       const Icon(
                  //         Icons.circle,
                  //         size: 12,
                  //         color: greenCF08,
                  //       ),
                  //       sizedBoxWT3,
                  //       Text_Widget(
                  //         text: 'New',
                  //         fontSize: font12,
                  //         color: grey8181,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  sizedBoxWT3,
                  SizedBox(
                      child: Row(
                    children: [
                      const Icon(
                        Icons.remove_circle,
                        size: 12,
                        color: red30000,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: 'DND',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  )),
                  Spacer(),
                  Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.only(
                          top: 5,
                        ),
                        child: IconTextButton_Widget(
                            image: 'assets/icons/order.png',
                            label: 'Phone Orders',
                            height: height / 24.7,
                            width: width / 2.9,
                            backgroundColor: blue8ED0,
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          PhoneOrder2Screen()));
                            }),
                      ),
                      showPhoneOrderCount == true
                          ? Positioned(
                              right: 0,
                              top: 0,
                              child: CircleAvatar(
                                backgroundColor:
                                    const Color.fromARGB(255, 250, 78, 78),
                                radius: 8.5,
                                child: Text(
                                  phoneOrderCount.toString(),
                                  style: const TextStyle(
                                      color: whiteFFFF, fontSize: 10),
                                ),
                              ),
                            )
                          : SizedBox()
                    ],
                  )
                ],
              ),
            ),
            Consumer<MainProvider>(builder: (context, value, child) {
              return value.currentTabHome == 'Enquiries'
                  ? const EnquiryHomeScreen_salesExecutive()
                  : value.currentTabHome == 'Sales'
                      ? const SalesHomeScreen_salesExecutive()
                      : FollowUpHomeScreen_salesExecutive();
            }),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 10.0, right: 10),
        child: FloatingActionButton(
          shape: CircleBorder(),
          backgroundColor: blue3F9D,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => EnquiryButtonTabScreen()),
            );
          },
          child: Icon(
            Icons.add,
            color: whiteFFFF,
          ),
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final FontWeight? fontweight;
  final String text1;
  final double radius;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  double? width;
  double? height;
  double? fontSize;

  CustomButton({
    Key? key,
    required this.text,
    required this.text1,
    required this.radius,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    this.width,
    this.height,
    this.fontSize,
    this.fontweight,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: height ?? 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
        ),
        child: Consumer<MainProvider>(builder: (context1, val, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              val.currentTabHome == text
                  ? Row(
                      children: [
                        Text_Widget(
                          text: text,
                          fontSize: fontSize ?? font13,
                          fontweight: fontweight,
                          color: textColor,
                        ),
                        // Padding(
                        //   padding: const EdgeInsets.all(3),
                        //   child: CircleAvatar(
                        //     backgroundColor: white24,
                        //     radius: radius,
                        //     child: Text_Widget(
                        //       text: text1,
                        //       fontSize: fontSize ?? font13,
                        //       color: textColor,
                        //     ),
                        //   ),
                        // )
                      ],
                    )
                  : Text_Widget(
                      text: text,
                      fontSize: fontSize ?? font13,
                      fontweight: fontweight,
                      color: textColor,
                    ),
            ],
          );
        }),
      ),
    );
  }
}
