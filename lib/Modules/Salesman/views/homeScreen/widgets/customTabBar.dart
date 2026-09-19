import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Widgets/textWidget/texts_Widget.dart';
// Import the provider

class CustomTabBar extends StatelessWidget {
  final Function(String) onCategorySelected;
  final String listLength;
  final bool? showServiceTab;
  CustomTabBar({super.key, required this.onCategorySelected, required this.listLength,this.showServiceTab});

  @override
  Widget build(BuildContext context) {
    SalesManProvider salesmanPro=Provider.of<SalesManProvider>(context,listen: false);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          Consumer<SalesmenHomescreenProvider>(
              builder: (context3,homeProvider,child) {
              return Expanded(
                child: SalesManHomeButton(
                  currentItem: homeProvider.selectedStatusCategory,
                  text: "Pending",
                  fontSize: font12,
                  fontweight: FontWeight.w400,
                  text1: salesmanPro.pendingBuildingCustomersCount.toString(),
                  onPressed: ()=>runOnce(() async {
                    if(salesmanPro.isBuildingLoad) return;

                    salesmanPro.searchController.clear();
                    salesmanPro.searchCustomerOrBuildings('');
                    final prefs = await SharedPreferences.getInstance();
                    String route =  prefs.getString('route') ?? '';
                    String regionId =  prefs.getString('regionId') ?? '';
                    String section = prefs.getString('section') ?? '';
                    final routeIdList = prefs.getStringList('routeId');
                    String routeId = (routeIdList != null && routeIdList.isNotEmpty)
                        ? routeIdList.first
                        : '';
                    salesmanPro.buildingSearchClear();
                    homeProvider.selectCategory("Pending");
                    onCategorySelected("Pending");
                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    String formattedDate = DateFormat('E,dd MMM').format(firstDate);
                    if (homeProvider.selectedMode != "Expand") {
                      homeProvider.toggleModeBuildingList();
                      salesmanPro.fetchSaleBuildings("pending",firstDate, endDate, routeId,route,regionId, section);
                
                      // salesmanPro.expandAllBuildings();
                    } else {
                      salesmanPro.fetchSaleBuildings("pending",firstDate, endDate,routeId, route,regionId, section);
                      salesmanPro.expandAllBuildings();
                    }
                    // homeProvider.toggleModeBuildingList();
                
                    salesmanPro.updateHomeDate(formattedDate,day);
                    // salesmanPro.fetchPendingSaleBuildings(firstDate,endDate,route!,section!);
                  }),
                  backgroundColor: homeProvider.selectedStatusCategory == "Pending"
                      ? blue3F9D
                      : const Color.fromRGBO(243, 243, 243, 1),
                  textColor:
                  homeProvider.selectedStatusCategory == "Pending" ? Colors.white : Colors.black,
                ),
              );
            }
          ),
          sizedBoxWT8,
          Consumer<SalesmenHomescreenProvider>(
            builder: (context3,homeProvider,child) {
              return Expanded(
                child: SalesManHomeButton(
                  currentItem: homeProvider.selectedStatusCategory,
                  text: "Completed",
                  fontSize: font12,
                  text1: salesmanPro.completedBuildingCustomersCount.toString(),
                  onPressed: ()=>runOnce(() async {
                    if(salesmanPro.isBuildingLoad) return;

                    salesmanPro.searchController.clear();
                    salesmanPro.searchCustomerOrBuildings('');
                    final prefs = await SharedPreferences.getInstance();
                    String route =  prefs.getString('route') ?? '';
                    String section = prefs.getString('section') ?? '';
                    String regionId =  prefs.getString('regionId') ?? '';
                    final routeIdList = prefs.getStringList('routeId');
                    String routeId = (routeIdList != null && routeIdList.isNotEmpty)
                        ? routeIdList.first
                        : '';
                    salesmanPro.buildingSearchClear();
                    homeProvider.selectCategory("Completed");
                    onCategorySelected("Completed");
                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    String formattedDate = DateFormat('E,dd MMM').format(firstDate);
                    if (homeProvider.selectedMode != "Expand") {
                      homeProvider.toggleModeBuildingList();
                      salesmanPro.fetchSaleBuildings("completed",firstDate, endDate, routeId,route,regionId, section);
                      // salesmanPro.expandAllBuildings();
                    } else {
                      salesmanPro.fetchSaleBuildings("completed",firstDate, endDate, routeId,route,regionId, section);
                      salesmanPro.expandAllBuildings();
                    }
                    salesmanPro.updateHomeDate(formattedDate,day);
                    // salesmanPro.fetchCompletedSaleBuildings(firstDate,endDate,route!,section!);
                  }),
                  backgroundColor: homeProvider.selectedStatusCategory == "Completed"
                      ? blue3F9D
                      : const Color.fromRGBO(243, 243, 243, 1),
                  textColor:
                  homeProvider.selectedStatusCategory == "Completed" ? Colors.white : Colors.black,
                ),
              );
            }
          ),
          sizedBoxWT8,
          Consumer<SalesmenHomescreenProvider>(
              builder: (context3,homeProvider,child) {
              return Expanded(
                child: SalesManHomeButton(
                  currentItem: homeProvider.selectedStatusCategory,
                  text: "Cancelled",
                  fontSize: font12,
                  text1: salesmanPro.cancelledBuildingCustomersCount.toString(),
                  onPressed: ()=>runOnce(() async {
                    if(salesmanPro.isBuildingLoad) return;

                    salesmanPro.searchController.clear();
                    salesmanPro.searchCustomerOrBuildings('');
                    final prefs = await SharedPreferences.getInstance();
                    String route =  prefs.getString('route') ?? '';
                    String section = prefs.getString('section') ?? '';
                    String regionId =  prefs.getString('regionId') ?? '';
                    final routeIdList = prefs.getStringList('routeId');
                    String routeId = (routeIdList != null && routeIdList.isNotEmpty)
                        ? routeIdList.first
                        : '';
                    salesmanPro.buildingSearchClear();
                    homeProvider.selectCategory("Cancelled");
                    onCategorySelected("Cancelled");
                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    String formattedDate = DateFormat('E,dd MMM').format(firstDate);
                    if (homeProvider.selectedMode != "Expand") {
                      homeProvider.toggleModeBuildingList();
                      salesmanPro.fetchSaleBuildings("cancelled",firstDate, endDate,routeId, route,regionId, section);
                      // salesmanPro.expandAllBuildings();
                    } else {
                      salesmanPro.fetchSaleBuildings("cancelled",firstDate, endDate,routeId, route!,regionId!, section!);
                      salesmanPro.expandAllBuildings();
                    }
                    salesmanPro.updateHomeDate(formattedDate,day);
                    // await salesmanPro.fetchCancelledSaleBuilding(firstDate, endDate,route!,section!);
                
                  }),
                  backgroundColor: homeProvider.selectedStatusCategory == "Cancelled"
                      ? blue3F9D
                      : const Color.fromRGBO(243, 243, 243, 1),
                  textColor: homeProvider.selectedStatusCategory == "Cancelled" ? Colors.white : Colors.black,
                ),
              );
            }
          ),
        ],
      ),
    );
  }
}

// tab bar for PhoneOrder salseMen
class CustomTabBarPhoneOrder extends StatelessWidget {
  final Function(String) onCategorySelected;
  final bool? showServiceTab;
  const CustomTabBarPhoneOrder(
      {super.key, required this.onCategorySelected, this.showServiceTab});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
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
            Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
              builder: (context33,salesmanPro,salesHomePro,child) {
                return BasicButton_Widget_PhoneOrder(
                  height: width * 0.064,
                  text: "Pending",
                  fontSize: font14,
                  fontweight: FontWeight.w400,
                  text1:salesmanPro.saleManPhoneOrdersList.length.toString(),
                  onPressed: () {
                    salesHomePro.selectCategoryPhoneOrder("Pending");
                    onCategorySelected("Pending");
                  },
                  backgroundColor:salesHomePro.currentTabPhoneOrder == "Pending"
                      ? blue3F9D
                      : const Color.fromRGBO(243, 243, 243, 1),
                  textColor: salesHomePro.currentTabPhoneOrder == "Pending" ? Colors.white : Colors.black,
                );
              }
            ),
            sizedBoxWT10,
            Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
                builder: (context33,salesmanPro,salesHomePro,child) {
                return BasicButton_Widget_PhoneOrder(
                  height: width * 0.064,
                  text: "Completed",
                  text1:salesmanPro.saleManPhoneOrdersList.length.toString(),
                  onPressed: () {
                    salesHomePro.selectCategoryPhoneOrder("Completed");
                    onCategorySelected("Completed");
                  },
                  backgroundColor: salesHomePro.currentTabPhoneOrder == "Completed"
                      ? blue3F9D
                      : const Color.fromRGBO(243, 243, 243, 1),
                  textColor: salesHomePro.currentTabPhoneOrder == "Completed" ? Colors.white : Colors.black,
                );
              }
            ),

            sizedBoxWT10,
            Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
                builder: (context33,salesmanPro,salesHomePro,child) {
                  return BasicButton_Widget_PhoneOrder(
                    height: width * 0.064,
                    text: "Rescheduled",
                    text1:salesmanPro.saleManPhoneOrdersList.length.toString(),
                    onPressed: () {
                      salesHomePro.selectCategoryPhoneOrder("Rescheduled");
                      onCategorySelected("Rescheduled");
                    },
                    backgroundColor:salesHomePro.currentTabPhoneOrder == "Rescheduled"
                        ? blue3F9D
                        : const Color.fromRGBO(243, 243, 243, 1),
                    textColor: salesHomePro.currentTabPhoneOrder == "Rescheduled" ? Colors.white : Colors.black,
                  );
                }
            ),
            sizedBoxWT10,
            Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
                builder: (context33,salesmanPro,salesHomePro,child) {
                return BasicButton_Widget_PhoneOrder(
                  height: width * 0.064,
                  text: "Cancelled",
                  text1:salesmanPro.saleManPhoneOrdersList.length.toString(),
                  onPressed: () {
                    salesHomePro.selectCategoryPhoneOrder("Cancelled");
                    onCategorySelected("Cancelled");
                  },
                  backgroundColor:salesHomePro.currentTabPhoneOrder == "Cancelled"
                      ? blue3F9D
                      : const Color.fromRGBO(243, 243, 243, 1),
                  textColor: salesHomePro.currentTabPhoneOrder == "Cancelled" ? Colors.white : Colors.black,
                );
              }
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
