import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/createPhoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrdersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrdersList.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';



class PhoneOrderScreen extends StatefulWidget {
  const PhoneOrderScreen({super.key});

  @override
  _PhoneOrderScreenState createState() => _PhoneOrderScreenState();
}

class _PhoneOrderScreenState extends State<PhoneOrderScreen> {
  String selectedCategory = "Pending"; 

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const CreatePhoneOrderScreen(),
              ));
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
              color: Colors.black, fontSize: 15, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            CustomTabBar(onCategorySelected: onCategorySelected),
            sizedBoxHT10,
            const SearchBar_Widget(), 
            sizedBoxHT10,
            Expanded(
              child: Center(
                child: getContentForSelectedCategory(
                    selectedCategory), 
              ),
            ),
          ],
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
