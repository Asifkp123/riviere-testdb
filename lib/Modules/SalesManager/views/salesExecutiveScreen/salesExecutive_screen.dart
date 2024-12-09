import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/resigned_screen_for_executive.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/vacation_screen_for_executive.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/customtabbar_salesexecutive.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Providers/storeManagerProvider.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../Store Manager/views/Inventory/inventory_in.dart';
import '../../../Store Manager/views/Inventory/inventory_out.dart';
import '../../../Store Manager/views/Inventory/inventory_warehouse.dart';
import '../../../Store Manager/widgets/customtappbar_storeoperator.dart';
import '../SalesManScreen/Widgets/ActiveSalesman.dart';
import '../drivers/views/ActiveDrivers.dart';
import '../drivers/widgets/driversTabbar.dart';
import 'active_screen_for_executive.dart';

class SalesManagerSalesExecutiveScreen extends StatelessWidget {
  const SalesManagerSalesExecutiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mprovider = Provider.of<MainProvider>(context);
    final selectedCategory = mprovider.selectedCategoryExecutive;
    var width = MediaQuery
        .of(context)
        .size
        .width;
    var height = MediaQuery
        .of(context)
        .size
        .height;
    return Scaffold(
    backgroundColor:whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomtabbarSalesexecutive(
                onCategorySelected: (category) =>
                    mprovider.setSelectedCategoryExecutive(category),
              ),
              sizedBoxHT15,
              const SearchBar_Widget(
                label: "Search Name, EMP ID,",
                textColor: grey9B9B,
              ),
              sizedBoxHT15,
              _getContentForSelectedCategory(selectedCategory,context),
            ],
          ),
        ),
      ),
    );
  }
  Widget _getContentForSelectedCategory(String category,BuildContext context) {
    switch (category) {

      case "Active":
        return activeExecutive(context);
      case "Vacation":
        return VacationExecutive(context);
      case "Resigned":
        return ResignedExecutive(context);
      default:
        return const Center(child: Text("Not Available"));
    }
  }
}
