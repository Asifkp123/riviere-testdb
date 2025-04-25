import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/resigned_screen_for_executive.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/sale_executive_screen_info.dart';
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
import '../Customers/widgets/searchWidgetWithAutoComplete.dart';
import '../SalesManScreen/Widgets/ActiveSalesman.dart';
import '../drivers/views/ActiveDrivers.dart';
import '../drivers/widgets/driversTabbar.dart';
import 'active_screen_for_executive.dart';

class SalesManagerSalesExecutiveScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedregion;
   SalesManagerSalesExecutiveScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedregion});

  @override
  Widget build(BuildContext context) {
    final admin = Provider.of<SalesManagerMainProvider>(context,listen: false);

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (admin.salesExecutiveListAcitve.isEmpty) {
    //     admin.getAllStaffActive("Ajman", "Sales Executive");
    //   }
    // });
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
    return Consumer<SalesManagerMainProvider>(
      builder: (context1,admin,child) {
        return Scaffold(
        backgroundColor:whiteF4F4,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 12),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CustomtabbarSalesexecutive(
                    onCategorySelected: (category) =>
                        mprovider.setSelectedCategoryExecutive(category,),
                  ),
                  sizedBoxHT15,
                  SalesExecutiveSearchBarForSalesManagerSalesExecutives(
                    customersListSalesExecutive: admin.salesExecutiveListAcitve,
                    label: "Search Name EMP ID",
                    textColor: grey9B9B,
                    onCustomerSelected: (salseExicutive) {
                      admin.getPhoneOrdersCount(addedById);
                      // Navigate to customer details page when selected
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SaleExecutiveScreenInfo(
                            staffEMPID: salseExicutive.staffEmployeeId ?? '',
                            staffEID: salseExicutive.staffEmiratesId??'',
                            staffPhoneNumber: salseExicutive.staffPhoneNumber??'',
                            staffImage: salseExicutive.staffImage??'',
                            staffName: salseExicutive.staffName??'',
                            staffRoutes: salseExicutive.staffRoute.join(",")??"",
                            staffId: salseExicutive.staffId??'',
                            status: salseExicutive.staffPhoneNumber??"",
                            staffLatitude: salseExicutive.stafflatitude??"",
                            staffLongitude: salseExicutive.stafflongitude??"",
                            staffRegion: salseExicutive.staffRegion??"",staffRegionId:salseExicutive.staffRegionId ,
                          ),
                        ),
                      );
                    },
                  ),
                  sizedBoxHT15,
                  _getContentForSelectedCategory(selectedCategory,context,addedById,addedByName,addedByPhone,addedregion),
                ],
              ),
            ),
          ),
        );
      }
    );
  }
  Widget _getContentForSelectedCategory(String category,BuildContext context,String addedId,String addedName,String addedPhone,String addedRegion) {
    switch (category) {
      case "Active":
        return activeExecutive(context,addedId,addedName,addedPhone,addedRegion);
      case "Vacation":
        return VacationExecutive(context,addedId,addedName,addedPhone,addedRegion);
      default:
        return const Center(child: Text("Not Available"));
    }
  }
}
