import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/PendingSalesmenList_Salesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/cancelledOrderList_salesmenSalesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/completedSalesmenList_salesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/CustomersTab.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/CustomerNotReachable.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/Customer_Refused.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/Customtabbarforexecutive.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

class Customers_salesexecutive extends StatelessWidget {
  const Customers_salesexecutive({super.key});

  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider =
        Provider.of<SalesmanController_SalesManager>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Customers",
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13),
          child: Column(
            children: [
              sizedBoxHT10,
              CustomtabBarExecutive(
                onCategorySelected: (category) {
                  phoneOrderProvider.selectCategory(category);
                },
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
    // Return different widgets based on selected category
    switch (category) {
      case "Customers":
        return CustomersTab();
      case "Customer Refused":
        return Customer_Refused();
      case "Customer Not Reachable":
        return CustomerNotReachable();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
