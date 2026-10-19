import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/ActiveDrivers.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/DriverView.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/inactiveDrivers.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/vacationDivers.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/widgets/driversTabbar.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../Customers/widgets/searchWidgetWithAutoComplete.dart';

class DriversMainScreen extends StatelessWidget {
  String addedById;
  final TextEditingController _searchController = TextEditingController();
  DriversMainScreen({super.key,required this.addedById});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: "Drivers"),
      body:
          SafeArea(
            child: Consumer<SalesManagerMainProvider>(builder: (context1, sale, child) {
                    return Consumer<SalesExecutiveScreenProvider>(
              builder: (context1, value, child) {
            String selected = value.driverScreenSelectedTab;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    DriverTabBar(
                      categories: const ["Active", "Vacation", "Inactive"],
                      selectedCategory: selected,
                      onCategorySelected: (category) {
                        value.driverScreenSelectTab(category);
                        if (_searchController.text.isNotEmpty) {
                          _searchController.clear();
                        }
                        sale.clearDriverSearch();
                        if ((category.trim() == "Inactive Staff" || category.trim() == "Inactive") &&
                            !sale.hasFetchedInactiveDriver &&
                            sale.inactiveDriverList.isEmpty &&
                            sale.driverRegion.isNotEmpty &&
                            !sale.inactiveDriverLoading) {
                          sale.getInactiveDriver(sale.driverRegion);
                        }
                      },
                      onTabIndexChanged: (index) {
                        value.driverScreenSelectedTab;
                      },
                    ),
                    sizedBoxHT10,
                    Consumer<SalesManagerMainProvider>(
                      builder: (context1,v,child) {
                        return SizedBox(
                          height:50,
                          width:  width,
                          child: TextField(
                            onChanged: (q){
                              v.searchDrivers(q,context);
                            },
                            controller:_searchController,
            
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.only(bottom: 11),
                              filled: true,
                              fillColor: whiteFFFF,
                              hintText:"Search Name EMP ID",
                              hintStyle: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  fontSize: font14,
                                  fontWeight: wt400,
                                  color:grey5454,
                                ),
                              ),
                              prefixIcon: Icon(
                                Icons.search,
                                color:  black0000,
                              ),
            
                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color:greyDEDEDE,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular( 12),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color:  greyDEDEDE,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular( 12),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color:   greyDEDEDE,
                                  width: 1,
                                ),
                              ),
                            ),
            
                          ),
                        );
                      }
                    ),
                    // DriverSearch(
                    //   controller: _searchController,
                    //   staffDetailPageListDriver: sale.driverList,
                    //   label: "Search Name EMP ID",
                    //   textColor: grey9B9B,
                    //   onCustomerSelected: (driver) {
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //         builder: (context) => Driverview(
                    //           staffPhoneNumber: driver.staffPhoneNumber ?? '',
                    //           staffImage: driver.staffImage ?? '',
                    //           staffName: driver.staffName ?? '',
                    //           staffEmpId: driver.staffEmployeeId ?? '',
                    //           staffEid: driver.staffEmiratesId ?? '',
                    //           staffRoute: driver.staffRoute.isNotEmpty
                    //               ? driver.staffRoute.join(",")
                    //               : "",
                    //           staffLatitude: driver.stafflatitude ?? '',
                    //           staffLongitude: driver.stafflongitude ?? '',
                    //           staffregion: driver.staffRegion ?? '',
                    //           staffJobRole: driver.staffJobRole ?? '',
                    //           staffRouteId:  driver.staffRoute != null ? driver.staffRoute.join(",") : "",
                    //           staffregionId: driver.staffRegionId,staffId: driver.staffId??"",
                    //         ),
                    //       ),
                    //     );
                    //   },
                    // ),
                    sizedBoxHT10,
                    _getContentForSelectedCategory(selected, addedById,context)
                  ],
                ),
              ),
            );
                    });
                  }),
          ),
    );
  }

  Widget _getContentForSelectedCategory(String category,String addedById, BuildContext context) {
    switch (category.trim()) {
      case "Active":
        return activeDrivers(context,addedById);
      case "Vacation":
        return VacationDrivers(context);
      case "Inactive Staff":
      case "Inactive":
        return inactiveDrivers(context, addedById);
      default:
        return activeDrivers(context,addedById);
    }
  }
}
