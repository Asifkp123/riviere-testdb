import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/createPhoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrdersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrdersList.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

class PhoneOrderScreen extends StatelessWidget {
  const PhoneOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider =
        Provider.of<Salesmanhomescreencontroller>(context);

    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const CreatePhoneOrderScreen(),
            ),
          );
        },
        backgroundColor: blue3F9D,
        shape: const CircleBorder(),
        child: Icon(
          Icons.add,
          color: whiteFFFF,
        ),
      ),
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
                onCategorySelected: (category) {
                  phoneOrderProvider.selectCategory(category);
                },
              ),
              sizedBoxHT10,
              const SearchBar_Widget(),
              sizedBoxHT10,
              Center(
                child: getContentForSelectedCategory(
                  phoneOrderProvider.selectedCategory,
                ),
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
        return PendingOrdersList();
      case "Completed":
        return CompletedOrdersList();
      case "Cancelled":
        return CancelledOrdersList();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
