import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/ActiveDrivers.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/DriverView.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/vacationDivers.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/widgets/driversTabbar.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../Widgets/searchBar_Widget.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../Customers/widgets/searchWidgetWithAutoComplete.dart';

class DriversMainScreen extends StatelessWidget {
  final TextEditingController _searchController = TextEditingController();
   DriversMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: "Drivers"),
      body: Consumer<SalesManagerMainProvider>(
        builder: (context1,sale,child) {
          return Consumer<SalesExecutiveScreenProvider>(
              builder: (context, value, child) {
            String selected = value.driverScreenSelectedTab;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    DriverTabBar(
                      categories: const ["Active", "Vacation"],
                      selectedCategory: selected,
                      onCategorySelected: (category) {
                        value.driverScreenSelectTab(category);
                        _searchController.clear();
                      },
                      onTabIndexChanged: (index) {
                        value.driverScreenSelectedTab;
                      },
                    ),
                    sizedBoxHT10,
                    DriverSearch(
                      controller: _searchController,
                      staffDetailPageListDriver: sale.driverList,
                      label: "Search Name EMP ID",
                      textColor: grey9B9B,
                      onCustomerSelected: (driver) {
                        // Navigate to customer details page when selected
                        sale.listenToUnseenNotificationCount(driver.staffRoute.first,driver.staffRegionId,driver.staffId);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Driverview(
                              staffPhoneNumber: driver.staffPhoneNumber??'',
                              staffImage: driver.staffImage??'',
                              staffName: driver.staffName??'',
                              staffEmpId: driver.staffEmployeeId??"",
                              staffEid:driver.staffEmiratesId??'',
                              staffRoute: driver.staffRoute != null ? driver.staffRoute.join(",") : "",
                              staffLatitude: driver.stafflatitude??"",
                              staffLongitude:driver.stafflongitude??"" ,
                              staffregion: driver.staffRegion??"",
                              staffJobRole: driver.staffJobRole??"",
                              staffRouteId:driver.staffRouteId.first,
                              staffregionId:driver.staffRegionId,
                              staffId: driver.staffId??"",

                            ),
                          ),
                        );
                      },
                    ),
                    sizedBoxHT10,
                    _getContentForSelectedCategory(selected, context)
                  ],
                ),
              ),
            );
          });
        }
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "Active ":
        return activeDrivers(context);
      case "Vacation":
        return VacationDrivers(context);
      default:
        return activeDrivers(context);
      // const Center(child: Text("No Data Available"));
    }
  }
}
