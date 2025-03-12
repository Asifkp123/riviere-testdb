import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';

import '../../../../../Widgets/textWidget/texts_Widget.dart';
// Import the provider

class CustomTabBar extends StatelessWidget {
  final Function(String) onCategorySelected;
  final bool? showServiceTab;
  CustomTabBar(
      {super.key, required this.onCategorySelected, this.showServiceTab});

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<SalesmenHomescreenProvider>(context);
    String selectedCategory = categoryProvider.selectedCategory;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            BasicButton_Widget(
              text: "Pending",
              fontSize: font14,
              fontweight: FontWeight.w400,
              text1: '5',
              onPressed: () {
                categoryProvider.selectCategory("Pending");
                onCategorySelected("Pending");
              },
              backgroundColor: selectedCategory == "Pending"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Pending" ? Colors.white : Colors.black,
            ),
            sizedBoxWT10,
            if (showServiceTab == true)
              BasicButton_Widget(
                text: "Service Requests",
                text1: '1',
                onPressed: () {
                  categoryProvider.selectCategory("Service Requests");
                  onCategorySelected("Service Requests");
                },
                backgroundColor: selectedCategory == "Service Requests"
                    ? blue3F9D
                    : const Color.fromRGBO(243, 243, 243, 1),
                textColor: selectedCategory == "Service Requests"
                    ? Colors.white
                    : Colors.black,
              ),
            sizedBoxWT10,
            BasicButton_Widget(
              text: "Completed",
              text1: '3',
              onPressed: () {
                categoryProvider.selectCategory("Completed");
                onCategorySelected("Completed");
              },
              backgroundColor: selectedCategory == "Completed"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Completed" ? Colors.white : Colors.black,
            ),
            sizedBoxWT10,
            BasicButton_Widget(
              text: "Cancelled",
              text1: '',
              onPressed: () {
                categoryProvider.selectCategory("Cancelled");
                onCategorySelected("Cancelled");
              },
              backgroundColor: selectedCategory == "Cancelled"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Cancelled" ? Colors.white : Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}

// tab bar for PhoneOrder salseMen
class CustomTabBarPhoneOrder extends StatelessWidget {
  final Function(String) onCategorySelected;
  final bool? showServiceTab;
  CustomTabBarPhoneOrder(
      {super.key, required this.onCategorySelected, this.showServiceTab});

  @override
  Widget build(BuildContext context) {
    final phoneOrderValue = Provider.of<SalesmenHomescreenProvider>(context);
    String selectedCategory = phoneOrderValue.currentTabPhoneOrder;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            BasicButton_Widget_PhoneOrder(
              text: "Pending",
              fontSize: font14,
              fontweight: FontWeight.w400,
              text1: '5',
              onPressed: () {
                phoneOrderValue.selectCategoryPhoneOrder("Pending");
                onCategorySelected("Pending");
              },
              backgroundColor: selectedCategory == "Pending"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Pending" ? Colors.white : Colors.black,
            ),
            sizedBoxWT10,
            // if (showServiceTab == true)
            //   BasicButton_Widget_PhoneOrder(
            //     text: "Service Requests",
            //     text1: '1',
            //     onPressed: () {
            //       phoneOrderValue.selectCategoryPhoneOrder("Service Requests");
            //       onCategorySelected("Service Requests");
            //     },
            //     backgroundColor: selectedCategory == "Service Requests"
            //         ? blue3F9D
            //         : const Color.fromRGBO(243, 243, 243, 1),
            //     textColor: selectedCategory == "Service Requests"
            //         ? Colors.white
            //         : Colors.black,
            //   ),
            sizedBoxWT10,
            BasicButton_Widget_PhoneOrder(
              text: "Completed",
              text1: '3',
              onPressed: () {
                phoneOrderValue.selectCategoryPhoneOrder("Completed");
                onCategorySelected("Completed");
              },
              backgroundColor: selectedCategory == "Completed"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Completed" ? Colors.white : Colors.black,
            ),
            sizedBoxWT10,
            BasicButton_Widget_PhoneOrder(
              text: "Cancelled",
              text1: "4",
              onPressed: () {
                phoneOrderValue.selectCategoryPhoneOrder("Cancelled");
                onCategorySelected("Cancelled");
              },
              backgroundColor: selectedCategory == "Cancelled"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Cancelled" ? Colors.white : Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}

class BasicButton_Widget_PhoneOrder extends StatelessWidget {
  final String text;
  final String text1;
  final String? numberText;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  //final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;

  double? width;
  double? height;
  double? fontSize;
  double? radius;

  BasicButton_Widget_PhoneOrder({
    super.key,
    required this.text,
    required this.text1,
    this.numberText,
    required this.onPressed,
    this.backgroundColor,
    // this.shapeBorder,
    this.fontweight,
    this.textColor,
    this.width,
    this.height,
    this.fontSize,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8),
        height: height ?? 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
        ),
        child: Consumer<SalesmenHomescreenProvider>(
            builder: (context1, val, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              val.currentTabPhoneOrder == text
                  ? Row(
                      children: [
                        Text_Widget(
                          text: text,
                          fontSize: fontSize ?? font13,
                          fontweight: fontweight,
                          color: textColor,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(3),
                          child: CircleAvatar(
                            backgroundColor: white24,
                            radius: radius,
                            child: Text_Widget(
                              text: text1,
                              fontSize: fontSize ?? font13,
                              color: textColor,
                            ),
                          ),
                        )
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
