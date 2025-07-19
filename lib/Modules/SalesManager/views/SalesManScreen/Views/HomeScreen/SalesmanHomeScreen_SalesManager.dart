import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/SalesmanWithThreeTab.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/ActiveSalesman.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/vacationedSalesMan.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/widgets/driversTabbar.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../Customers/widgets/searchWidgetWithAutoComplete.dart';

class SalesmanHomeScreen_SalesManager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
   SalesmanHomeScreen_SalesManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion});

  @override
  Widget build(BuildContext context) {
    final admin = Provider.of<SalesManagerMainProvider>(context, listen: false);

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   admin.getAllStaffActive("Abu Dhabi","Salesman");
    //   admin.getActiveAndVacationCount();
    // });

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<SalesManagerMainProvider>(
        builder: (context1,admin,child) {
          return Consumer<MainProvider>(builder: (context, value, child) {
            String selected = value.selectedSalesMenCategory;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SalesMenTabBar(
                      categories: const ["Active", "Vacation"],
                      selectedCategory: selected,
                      onCategorySelected: (category) {
                        value.setSalesMenCategory(category);
                      },
                      onTabIndexChanged: (index) {
                        value.setPageIndex;
                      },
                    ),
                    sizedBoxHT10,

                    Consumer<SalesManagerMainProvider>(
                        builder: (context, salesVal, child) {
                        return SalesMenSearchBarForSalesManager(
                          staffListSalesMen: admin.salesMenList,
                          label: "Search Name EMP ID",
                          textColor: grey9B9B,
                                  onSearchChanged: (query) {
                       print('Search Bar Input: $query'); // Debug
                           salesVal.searchSalesForSalesManagerCustomers(
                         query,
                             selected == "Active",
                        );
                      },
            onCustomerSelected: (salseMen) {
                            // Navigate to customer details page when selected
                            callNext(SalesmanDetailsWithThreeTab(
                              staffEMPID: salseMen.staffEmployeeId ?? '',
                              staffEID: salseMen.staffEmiratesId??'',
                              staffPhoneNumber: salseMen.staffPhoneNumber??'',
                              staffImage: salseMen.staffImage??'',
                              staffName: salseMen.staffName??'',
                              staffRoutes: salseMen.staffRoute.join(",")??"",
                              staffId: salseMen.staffId??'',
                              status: salseMen.staffPhoneNumber??"",
                              staffLatitude:salseMen.stafflatitude??"",
                              staffLongitude:salseMen.stafflongitude??"",
                              addedByPhone: addedByPhone,
                              addedByName: addedByName,
                              addedById: addedById,addedRegion: addedRegion, staffRegionId:salseMen.staffRegionId??"",routeId:salseMen.staffRouteId.first ,
                            ), context);
                          },
                        );
                      }
                    ),
                    sizedBoxHT10,
                    _getContentForSelectedCategory(selected, context,addedById,addedByName,addedByPhone),
                  ],
                ),
              ),
            );
          });
        }
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context, String addedById,String addedByName,String addedByPhone) {
    switch (category) {
      case "Active":
        return ActiveSalesman(context,addedById,addedByName,addedByPhone,addedRegion);
      case "Vacation":
        return VacationedSalesman(context,addedById,addedByName,addedByPhone,addedRegion);
      default:
        return ActiveSalesman(context,addedById,addedByName,addedByPhone,addedRegion);
      // const Center(child: Text("No Data Available"));
    }
  }
}
