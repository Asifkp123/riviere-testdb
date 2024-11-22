import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/Pending%20tasks/pending_task_call_back.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/Pending%20tasks/pending_task_cancelledOrders.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/widgets/customTabsWithSpacesForAssignedtoCallCenter.dart';
import 'package:riviere/Providers/MainProvider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../widgets/CustomPendingTaskTabBar.dart';
import 'dart:math' as math;

import '../../widgets/widget_for_customer_care_manager.dart';

class PendingTaskHomeScreen extends StatelessWidget {
  const PendingTaskHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Use MediaQuery to get screen dimensions
    final size = MediaQuery.of(context);
    double screenWidth = size.size.width;
    double screenHeight = size.size.height;


    double baseFontSize = math.min(14, math.max(12, screenWidth / 120));
    double baseIconSize = math.min(24, math.max(16, screenWidth / 80));
    double basePadding = math.min(16, math.max(8, screenWidth / 120));


    double containerHeight = math.min(
        screenHeight * 0.08,
        math.max(48, screenHeight * 0.06)
    );

    double tabWidth = (screenWidth - 32 - 20) / 3;
    tabWidth = tabWidth.clamp(150.0, 288.0);

    final mProvider = Provider.of<MainProvider>(context);
    final selectedCategory = mProvider.selectedPTCategory;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: EdgeInsets.all(basePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sizedBoxHT10,
            LayoutBuilder(
              builder: (context, constraints) {
                return Container(
                  height: containerHeight,
                  padding: EdgeInsets.symmetric(
                    horizontal: basePadding,
                    vertical: basePadding / 2,
                  ),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(math.min(30, screenWidth / 64)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          color: grey4F4F,
                          size: baseIconSize,
                        ),
                      ),
                      SizedBox(width: basePadding),
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text_Widget(
                            text: "Pending Task",
                            fontSize: baseFontSize * 1.2,
                            fontweight: FontWeight.w600,
                            color: black1111,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            sizedBoxHT20,

            CustomPendingTaskTabs(
              onCategorySelected: (category) =>
                  mProvider.setSelectedCategory(category),
            ),
            sizedBoxHT20,
            if (selectedCategory == "Assigned to Call Center")
              CustomTabsForAssignedToCallCenter(),
            sizedBoxHT20,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Search Container
                Flexible(
                  flex: 5,
                  child: Container(
                    height: 45,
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
                        prefixIcon: Icon(Icons.search, color: grey9B9B, size: baseIconSize),
                        hintText: "Search Customer Name , Id",
                        hintStyle: TextStyle(color: grey9B9B, fontSize: baseFontSize),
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
                  ),
                ),
                sizedBoxWT5,

                // Date Fields
                Flexible(
                  flex: 3,
                  child: Consumer<MainProvider>(
                      builder: (context,value,child) {
                        return InkWell(
                          onTap: (){
                            value.selectCusFromDate(context);
                          },
                          child: Container(
                            height: 41,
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
                              children: [
                                Icon(Icons.calendar_month_outlined, size: baseIconSize, color: grey5454),
                                sizedBoxWT5,
                                Flexible(
                                  child: Consumer<MainProvider>(
                                      builder: (context,value,child) {
                                        return Text(
                                          value.formattedCusFromDate,
                                          style: TextStyle(fontSize: baseFontSize, color: grey5454),
                                          overflow: TextOverflow.ellipsis,
                                        );
                                      }
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                  ),
                ),
                sizedBoxWT5,

                // Follow Up Date
                Flexible(
                  flex: 3,
                  child: Consumer<MainProvider>(
                      builder: (context,val,child) {
                        return InkWell(
                          onTap: (){
                            val.selectCusToDate(context);
                          },
                          child: Container(
                            height: 41,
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
                              children: [
                                Icon(Icons.calendar_month_outlined, size: baseIconSize, color: grey5454),
                                sizedBoxWT5,
                                Flexible(
                                  child: Text(
                                    val.formattedCusToDate,
                                    style: TextStyle(fontSize: baseFontSize, color: grey5454),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                  ),
                ),
                sizedBoxWT5,
                Flexible(
                  flex: 3,
                  child: Consumer<MainProvider>(
                      builder: (context,value,child) {
                        return InkWell(
                          onTap: (){
                            value.selectCusWeekDate(context);
                          },
                          child: Container(
                            height: 41,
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
                              children: [
                                Icon(Icons.calendar_month_outlined, size: baseIconSize, color: grey5454),
                                sizedBoxWT5,
                                Flexible(
                                  child: Consumer<MainProvider>(
                                      builder: (context,value,child) {
                                        return Text(
                                          value.formattedCusWeek,
                                          style: TextStyle(fontSize: baseFontSize, color: grey5454),
                                          overflow: TextOverflow.ellipsis,
                                        );
                                      }
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                  ),
                ),
                sizedBoxWT5,
                Flexible(
                  flex: 3,
                  child: Consumer<MainProvider>(
                      builder: (context,value,child) {
                        return InkWell(
                          onTap: (){
                            value.selectCusMonthDate(context);
                          },
                          child: Container(
                            height: 41,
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
                              children: [
                                Icon(Icons.calendar_month_outlined, size: baseIconSize, color: grey5454),
                                sizedBoxWT5,
                                Flexible(
                                  child: Consumer<MainProvider>(
                                      builder: (context,value,child) {
                                        return Text(
                                          value.formattedCusMonth,
                                          style: TextStyle(fontSize: baseFontSize, color: grey5454),
                                          overflow: TextOverflow.ellipsis,
                                        );
                                      }
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                  ),
                ),
                sizedBoxWT5,
                // Dropdowns
                Consumer<MainProvider>(
                    builder: (context,value1,child) {
                      return Flexible(
                        flex: 2,
                        child: buildDropdownField(
                          'Select Region',
                          ['Region 1', 'Region 2', 'Region 3'],
                          value1.selectedRegionNotifier,
                              (value) {},
                          double.infinity,
                          41,
                          baseFontSize,
                          baseIconSize,
                        ),
                      );
                    }
                ),
                sizedBoxWT5,

                Consumer<MainProvider>(
                    builder: (context,value2,child) {
                      return Flexible(
                        flex: 2,
                        child: buildDropdownField(
                          'Select Route',
                          ['Route 1', 'Route 2', 'Route 3'],
                          value2.selectedRouteNotifier,
                              (value) {},
                          double.infinity,
                          41,
                          baseFontSize,
                          baseIconSize,
                        ),
                      );
                    }
                ),
                sizedBoxWT5,

                // Search Button
                Container(
                  height: 41,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(28),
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
                    children: [
                      Icon(Icons.search, color: whiteFFFF, size: baseIconSize),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Search",
                        fontSize: baseFontSize,
                        fontweight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
                sizedBoxWT5,

                // Replay Button
                Consumer<MainProvider>(
                    builder: (context,value,child) {
                      return InkWell(
                        onTap: (){
                          value.rePlayCus();
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: blue3F9D,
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
                          child: Icon(Icons.replay, color: whiteFFFF, size: baseIconSize),
                        ),
                      );
                    }
                ),
              ],
            ),
            sizedBoxHT20,
            _getContentForSelectedCategory(selectedCategory),

          ],
        ),
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category) {
    switch (category) {
      case "Call Back":
        return const PendingTaskCallBack();
      case "Assigned to Call Center":
        return const Text("assigned to call center contents");
      case "Cancelled Orders":
        return const PendingTaskCancelledOrders();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}

