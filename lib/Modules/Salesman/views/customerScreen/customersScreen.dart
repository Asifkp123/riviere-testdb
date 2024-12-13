import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/customerAddEnquiryScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/customerScreenTabBar.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanEnqiriesList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanFollowUpList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanSalesList.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontWeights.dart';

// Import your CustomTabBar

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  _CustomersScreenState createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  String selectedCategory = "Customers";
  String selectedContainer = "Customer"; // New variable to track selected container
  TextEditingController searchController = TextEditingController(); // Search controller
  bool isSearching = false; // Flag to track search state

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
        child: Column(
          children: [
            CustomerScreenTabBar(
              onCategorySelected: onCategorySelected,
              CustomerCount: 3,
              EnqiriesCount: 2,
              Follow_UpCount: 4,
              SalesCount: 5,
            ),
            sizedBoxHT10,
            SearchBar_Widget(label: 'Search', controller: searchController,),
            sizedBoxHT10,
            Row(
              children: [
                Expanded(child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text_Widget(text: 'Customer', fontSize: font14,fontweight: wt400,color: blue3F9D,),
                )),
                sizedBoxWT10,
                Expanded(child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text_Widget(text: 'Building', fontSize: font14,fontweight: wt400,color: blue3F9D,),
                ))
              ],
            ),
            sizedBoxHT10,
            Expanded(child: getContentForSelectedCategory(selectedCategory)),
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
