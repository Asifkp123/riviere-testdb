import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/createPhoneOrderScreen_Driver.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/cancelledOrdersList_Driver.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/completedOrderList_Driver.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/pendingOrdersList_Driver.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class PhoneOrderScreen_Driver extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   PhoneOrderScreen_Driver({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    return Consumer<DriverProvider>(
      builder: (context, phoneOrderProvider, child) {
        return Scaffold(
          backgroundColor: whiteF7F7,
          floatingActionButton: phoneOrderProvider.currentTab == "Pending"
              ? FloatingActionButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                             CreatePhoneOrderScreen_Driver(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,),
                      ),
                    );
                  },
                  backgroundColor: blue3F9D,
                  shape: const CircleBorder(),
                  child: Icon(
                    Icons.add,
                    color: whiteFFFF,
                  ),
                )
              : const SizedBox.shrink(),
          appBar: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: whiteFFFF,
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
            ),
            title: const Text(
              "Phone Orders",
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(15.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CustomPhoneOrderTabBarForDriver(
                    onCategorySelected: phoneOrderProvider.selectCategory,
                  ),
                  sizedBoxHT10,
                  const SearchBar_Widget(
                    label: "Search",
                  ),
                  sizedBoxHT10,
                  _getContentForSelectedCategory(phoneOrderProvider.currentTab),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return PendingOrdersList_Driver(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
      case "Completed":
        return  CompletedOrdersList_Driver(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
      case "Cancelled":
        return  CancelledOrdersList_Driver(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}

class CustomPhoneOrderTabBarForDriver extends StatelessWidget {
  final Function(String) onCategorySelected;

  const CustomPhoneOrderTabBarForDriver({
    Key? key,
    required this.onCategorySelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<DriverProvider>(context);
    String selectedCategory = categoryProvider.currentTab;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              text1: '5', // Ensure this is a string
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
            BasicButton_Widget(
              text: "Completed",
              text1: '3', // Ensure this is a string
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
              text1: '3', // Ensure this is a string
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

class BasicButton_Widget extends StatelessWidget {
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

  BasicButton_Widget({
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
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: height ?? 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
        ),
        child: Consumer<DriverProvider>(builder: (context1, val, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              val.currentTab == text
                  ? Row(
                      children: [
                        Text_Widget(
                          text: text,
                          fontSize: fontSize ?? font13,
                          fontweight: fontweight,
                          color: textColor,
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 3, top: 3, bottom: 3),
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
