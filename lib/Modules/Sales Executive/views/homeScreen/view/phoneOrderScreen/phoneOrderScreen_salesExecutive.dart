import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/home_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/createPhoneOrderScreen_salesExecutive.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/cancelledOrderCard_salesExecutive.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/deliveredOrderList_selesExecutive.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/pendingOrderList_salesExecutive.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottumNavigation_Widget.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Salesman/views/homeScreen/widgets/customTabBar.dart';
import '../../../../../Salesman/views/homeScreen/widgets/pendingOrdersList.dart';

class phoneOrdersScreen_salesExecutive extends StatefulWidget {
  const phoneOrdersScreen_salesExecutive({super.key});

  @override
  State<phoneOrdersScreen_salesExecutive> createState() => _phoneOrdersScreen_salesExecutiveState();
}

class _phoneOrdersScreen_salesExecutiveState extends State<phoneOrdersScreen_salesExecutive> {
  String selectedCategory = "Pending";
  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }


  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const CreatePhoneOrderScreen_salesExecutive(),
              ));
        },
        backgroundColor: blue3F9D,
        shape: const CircleBorder(),
        child: Icon(
          Icons.add,
          color: whiteFFFF,
        ),
      ),
      appBar:
      Appbar_Widget(
        title: 'Phone Orders',
        onBackPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) =>BottomNavigation()),
          );
        },
        height: height/12.7,),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomTabBar(onCategorySelected: onCategorySelected),
              sizedBoxHT10,
              const SearchBar_Widget(),
              sizedBoxHT10,
                  getContentForSelectedCategory(
                      selectedCategory),

            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return PendingOrdersList_salesExecutive();
      case "Completed":
        return DeliveredOrdersList_salesExecutive();
      case "Cancelled":
        return CancelledOrderCard_salesExecutive();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}

