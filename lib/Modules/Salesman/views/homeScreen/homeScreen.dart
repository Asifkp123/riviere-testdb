import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrdersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/categorySection.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/compactModeDeliveryCardList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModeCancelDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModeCompletedDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModePendingDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/modeSection.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrdersList.dart';
import 'package:riviere/Widgets/PhoneOrdersHeaderSection_Widgets.dart';

import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';

import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';

import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "Pending";
  String selectedMode = "Expand";

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14.55),
        child: ListView(
          children: [
            Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(20)),
                child: const HorizontalCalendar()),
            sizedBoxHT10,
            Modesection(onModeSelected: onModeSelected),
            sizedBoxHT10,
            CustomTabBar(onCategorySelected: onCategorySelected),
            sizedBoxHT10,
            const SearchBar_Widget(),
            const PhoneordersheadersectionWidgets(),
            sizedBoxHT10,
            getContentForSelectedCategory(selectedCategory),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    if (selectedMode == "Compact") {
      return const CompactModeDeliveryCardList();
    }

    switch (category) {
      case "Pending":
        return const ExpandedModePendingDeliveryList();
      case "Completed":
        return const ExpandedModeCompletedDeliveryList();
      case "Cancelled":
        return const ExpandedModeCancelDeliveryList();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  void onModeSelected(String mode) {
    setState(() {
      selectedMode = mode;
    });
  }
}
