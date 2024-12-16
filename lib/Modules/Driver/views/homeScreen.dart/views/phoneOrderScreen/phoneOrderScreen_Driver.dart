import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/createPhoneOrderScreen_Driver.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/cancelledOrdersList_Driver.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/completedOrderList_Driver.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/pendingOrdersList_Driver.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../../Salesman/controllers/salesmanHomeScreenController.dart';

class PhoneOrderScreen_Driver extends StatefulWidget {
  const PhoneOrderScreen_Driver({super.key});

  @override
  _PhoneOrderScreen_DriverState createState() =>
      _PhoneOrderScreen_DriverState();
}

class _PhoneOrderScreen_DriverState extends State<PhoneOrderScreen_Driver> {
  String selectedCategory = "Pending";

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider =
        Provider.of<Salesmanhomescreencontroller>(context);
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: phoneOrderProvider.selectedCategory == "Pending"
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CreatePhoneOrderScreen_Driver(),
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
          : SizedBox.shrink(),
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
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
              CustomTabBar(
                showServiceTab: false,
                onCategorySelected: (category) {
                  phoneOrderProvider.selectCategory(category);
                },
              ),
              sizedBoxHT10,
              const SearchBar_Widget(
                label: "Search",
              ),
              sizedBoxHT10,
              getContentForSelectedCategory(
                phoneOrderProvider.selectedCategory,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return PendingOrdersList_Driver();
      case "Completed":
        return CompletedOrdersList_Driver();
      case "Cancelled":
        return CancelledOrdersList_Driver();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
