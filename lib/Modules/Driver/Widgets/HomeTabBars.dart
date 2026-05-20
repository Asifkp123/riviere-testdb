import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';

import '../../../Widgets/textWidget/texts_Widget.dart';
// Import the provider

// class CustomTabBarHome extends StatelessWidget {
//   String userRouteNumber;
//   final Function(String) onCategorySelected;
//   final bool? showServiceTab;
//   CustomTabBarHome(
//       {super.key, required this.userRouteNumber,required this.onCategorySelected, this.showServiceTab});
//
//   @override
//   Widget build(BuildContext context) {
//     final categoryProvider = Provider.of<DriverProvider>(context);
//     String selectedCategory = categoryProvider.currentTabAssigned;
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 10),
//       decoration: BoxDecoration(
//         border: Border.all(color: whiteE6E6),
//         borderRadius: BorderRadius.circular(10.91),
//         color: whiteFFFF,
//       ),
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Consumer<DriverProvider>(
//           builder: (context32,driverPro,child) {
//             return Row(
//               children: [
//                 BasicButton_Widget_Home(
//                   text: "Pending",
//                   fontSize: font14,
//                   fontweight: FontWeight.w400,
//                   text1: driverPro.sharedBuildingCustomersCount.toString(),
//                   onPressed: () {
//                     categoryProvider.selectCategoryAssigned("Pending");
//                     onCategorySelected("Pending");
//                     DateTime day = DateTime.now();
//                     DateTime firstDate = DateTime(day.year, day.month, day.day);
//                     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
//
//                     driverPro.fetchSharedToDriverPendingBuilding(firstDate,endDate,userRouteNumber);
//                   },
//                   backgroundColor: selectedCategory == "Pending"
//                       ? blue3F9D
//                       : const Color.fromRGBO(243, 243, 243, 1),
//                   textColor:
//                   selectedCategory == "Pending" ? Colors.white : Colors.black,
//                 ),
//                 sizedBoxWT10,
//                 BasicButton_Widget_Home(
//                   text: "Completed",
//                   text1: driverPro.sharedBuildingCustomersCount.toString(),
//                   onPressed: () {
//                     categoryProvider.selectCategoryAssigned("Completed");
//                     onCategorySelected("Completed");
//                     DateTime day = DateTime.now();
//                     DateTime firstDate = DateTime(day.year, day.month, day.day);
//                     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
//                     driverPro.fetchSharedToDriverCompletedBuilding(firstDate,endDate,userRouteNumber);
//                   },
//                   backgroundColor: selectedCategory == "Completed"
//                       ? blue3F9D
//                       : const Color.fromRGBO(243, 243, 243, 1),
//                   textColor:
//                   selectedCategory == "Completed" ? Colors.white : Colors.black,
//                 ),
//                 sizedBoxWT10,
//                 BasicButton_Widget_Home(
//                   text: "Cancelled",
//                   text1: driverPro.sharedBuildingCustomersCount.toString(),
//                   onPressed: () {
//                     categoryProvider.selectCategoryAssigned("Cancelled");
//                     onCategorySelected("Cancelled");
//                     DateTime day = DateTime.now();
//                     DateTime firstDate = DateTime(day.year, day.month, day.day);
//                     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
//                     driverPro.fetchSharedToDriverCancelledBuilding(firstDate,endDate,userRouteNumber);
//                   },
//                   backgroundColor: selectedCategory == "Cancelled"
//                       ? blue3F9D
//                       : const Color.fromRGBO(243, 243, 243, 1),
//                   textColor:
//                   selectedCategory == "Cancelled" ? Colors.white : Colors.black,
//                 ),
//               ],
//             );
//           }
//         ),
//       ),
//     );
//   }
// }

class CustomTabBarHome extends StatelessWidget {
  String userRouteNumber;
  String userRegionId;
  final Function(String) onCategorySelected;
  final bool? showServiceTab;
  CustomTabBarHome(
      {super.key, required this.userRouteNumber, required this.userRegionId, required this.onCategorySelected, this.showServiceTab});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb=width>600;
    final categoryProvider = Provider.of<DriverProvider>(context);
    String selectedCategory = categoryProvider.currentTabAssigned;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Consumer<DriverProvider>(
            builder: (context32, driverPro, child) {
              return Column(
                children: [
                  Row(
                    children: [
                      BasicButton_Widget_Home(
                        height: isWeb?40:30,
                        text: "Pending",
                        fontSize: font14,
                        fontweight: FontWeight.w400,
                        text1: driverPro.sharedBuildingCustomersCount.toString(),
                        onPressed: () {
                          if (driverPro.isBuildingLoad) return;

                          categoryProvider.selectCategoryAssigned("Pending");
                          onCategorySelected("Pending");

                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

                          driverPro.fetchSharedToDriverPendingBuilding(firstDate, endDate, userRouteNumber,userRegionId);
                        },
                        backgroundColor: selectedCategory == "Pending"
                            ? blue3F9D
                            : const Color.fromRGBO(243, 243, 243, 1),
                        textColor:
                        selectedCategory == "Pending" ? Colors.white : Colors.black,
                      ),
                      sizedBoxWT10,
                      BasicButton_Widget_Home(
                        height: isWeb?40:30,
                        text: "Completed",
                        text1: driverPro.sharedBuildingCustomersCount.toString(),
                        onPressed: () {
                          if (driverPro.isBuildingLoad) return;

                          categoryProvider.selectCategoryAssigned("Completed");
                          onCategorySelected("Completed");

                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                          driverPro.fetchSharedToDriverCompletedBuilding(firstDate, endDate, userRouteNumber,userRegionId);
                        },
                        backgroundColor: selectedCategory == "Completed"
                            ? blue3F9D
                            : const Color.fromRGBO(243, 243, 243, 1),
                        textColor:
                        selectedCategory == "Completed" ? Colors.white : Colors.black,
                      ),
                      sizedBoxWT10,
                      BasicButton_Widget_Home(
                        height: isWeb?40:30,
                        text: "Cancelled",
                        text1: driverPro.sharedBuildingCustomersCount.toString(),
                        onPressed: () {
                          // Prevent multiple clicks while loading
                          if (driverPro.isBuildingLoad) return;

                          categoryProvider.selectCategoryAssigned("Cancelled");
                          onCategorySelected("Cancelled");

                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

                          driverPro.fetchSharedToDriverCancelledBuilding(firstDate, endDate, userRouteNumber,userRegionId);
                        },
                        backgroundColor: selectedCategory == "Cancelled"
                            ? blue3F9D
                            : const Color.fromRGBO(243, 243, 243, 1),
                        textColor:
                        selectedCategory == "Cancelled" ? Colors.white : Colors.black,
                      ),
                    ],
                  ),
                  if (driverPro.isBuildingLoad)
                    // Container(
                    //   margin: const EdgeInsets.only(top: 8),
                    //   child: const SizedBox(
                    //     width: 20,
                    //     height: 20,
                    //     child: CircularProgressIndicator(
                    //       strokeWidth: 2,
                    //       valueColor: AlwaysStoppedAnimation<Color>(blue3F9D),
                    //     ),
                    //   ),
                    // ),
                    SizedBox()
                ],
              );
            }
        ),
      ),
    );
  }
}






class BasicButton_Widget_Home extends StatelessWidget {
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

  BasicButton_Widget_Home({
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
              val.currentTabAssigned == text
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
