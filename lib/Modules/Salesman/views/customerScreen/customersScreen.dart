import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/enquiryButtonTab_Screen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/customerAddEnquiryScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/customerScreenTabBar.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanEnqiriesList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanFollowUpList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanSalesList.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

// Import your CustomTabBar

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  _CustomersScreenState createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  String selectedCategory = "Customers"; // Store the selected category

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category; // Update selected category
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CustomerAddEnquiryScreen(),
              ));
        },
        child: Icon(
          Icons.add,
          color: whiteFFFF,
          size: 20,
        ),
        backgroundColor: blue3F9D,
        shape: CircleBorder(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            CustomerScreenTabBar(
              onCategorySelected: onCategorySelected,
              CustomerCount: 3,
              EnqiriesCount: 2,
              Follow_UpCount: 4,
              SalesCount: 5,
            ),
            sizedBoxHT10,
            SearchBar_Widget(),
            sizedBoxHT10,
            getContentForSelectedCategory(selectedCategory),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Customers":
        return Salesmancustomerslist(); // Replace with your actual widget for Pending orders
      case "Enqiries":
        return Salesmanenqirieslist(); // Replace with your actual widget for Completed orders
      case "Sales":
        return Salesmansaleslist();
      case "Follow-Up":
        return Salesmanfollowuplist(); // Replace with your actual widget for Cancelled orders
      default:
        return Salesmancustomerslist(); // Fallback content
    }
  }
}
