import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/ComplaintsCategory/complaintsCategoryScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/FOC%20RequestScreen/FOC%20RequestScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addBuildingScreen/addBuildingScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addCustomerTypeScreen/addCustomerType.dart';
import 'package:riviere/Modules/Admin(web)/views/addJobRollScreen/addjobRollScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addLocationScreen/addLocationScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addRegionScreen/addRegionScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addRoutesScreen/addRoutesScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/couponsScreen/addCouponScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/couponsScreen/couponsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/customerDetailScreenForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/new_enquiry_details_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/offersScreen/offersScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/phone_orders_home_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/addProductScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/productsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/refferalScreen/refferalScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/reportsDashboardScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/building_settings_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/missing_adjustments_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/route_home_screen_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/views_serviceAgreements/ServiceAgreementScreen_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/subscriptionPrizeScreen/subscriptionPrizeScreen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBar.dart';
import 'package:riviere/Modules/Sales%20Executive/widgets/InActiveCustomerDetails_Screen.dart';

import 'package:riviere/Providers/storeManagerProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/js.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';


import '../../controllers/admin_web_controller.dart';
import '../DSRclearanceForAdmin.dart';
import '../LoginScreen/loginScreen.dart';
import '../addStaffScreen/StaffListScreen.dart';
import '../addSupplierScreen/addSupplierScreen.dart';
import '../addZoneScreen.dart';
import '../bulk_change/bulk_change_screen.dart';
import '../bulk_change/change_screen.dart';
import '../companyAdjustmentScreen/companyAdjustmentScreen.dart';
import '../customersScreen/customerScreen.dart';
import '../dispenserQRcode/dispenserQRcodeScreen.dart';
import '../manageNotificationScreen/manageNotificationsScreee.dart';
import '../new enquiry/new_enquires_for_admin.dart';
import '../routes/routeDetailScreen_for_admin.dart';

// class HomeScreenForAdmin extends StatefulWidget {
//   String addedById, addedByName, addedByPhone;
//
//   HomeScreenForAdmin({super.key,
//     required this.addedById,
//     required this.addedByName,
//     required this.addedByPhone,
//   });
//
//   @override
//   State<HomeScreenForAdmin> createState() => _HomeScreenForAdminState();
// }
//
// class _HomeScreenForAdminState extends State<HomeScreenForAdmin> {
//   late List<Widget> sections;
//   @override
//   void initState() {
//     super.initState();
//     sections = [
//       NewEnquiresForAdmin(),
//
//       PhoneOrdersHomeForAdmin(),
//       RouteHomeScreenForAdmin(addedBy: widget.addedByName),
//
//       StaffListPage(),
//
//       CouponsScreen(),
//       ProductScreen(addedBy: widget.addedByName,addedByid: widget.addedById,addedBynum: widget.addedByPhone,),
//       // CompanyAdjustmentsForAdmin(),
//       // FOCRequestScreen(addedBy: widget.addedByName,addedByid: widget.addedById,addedBynum: widget.addedByPhone,),
//       ManageNotificationsScreen(),
//       Consumer<AdminProvider>(builder: (context, offerValue, child) {
//         offerValue.getAllOffers();
//         return OffersScreen();
//       }),
//       SubscriptionPrizeScreen(),
//
//       CustomerScreen(
//           adminName: widget.addedByName, adminPhone: widget.addedByPhone),
//       ReportsDashboardScreen(),
//       Consumer<AdminProvider>(builder: (context, value, child) {
//         value.getComplaintCategory();
//         return ComplaintCategoryScreen();
//       }),
//       RefferalScreen(),
//       DispenserQRCodeScreen(),
//       AddRoutesScreen(addedBy: widget.addedByName,from: '',routeId: '',),
//       Consumer<AdminProvider>(builder: (context, regValue, child) {
//         regValue.getRegionsForAdmin();
//         return AddRegionScreen(addedBy: widget.addedByName,);
//       }),
//       Consumer<AdminProvider>(builder: (context, locValue, child) {
//         locValue.getLocationsForAdmin();
//         return AddLocationScreen(addedBy: widget.addedByName,);
//       }),
//       AddBuildingScreen(),
//       Consumer<AdminProvider>(builder: (context, custValue, child) {
//         custValue.getCustomerType();
//         return AddCustomerTypeScreen();
//       }),
//       Consumer<AdminProvider>(builder: (context, regValue, child) {
//         regValue.getJobRollForAdmin();
//         return AddJobRollScreen(addedByName:widget.addedByName
//           // from: 'NEW',
//           // oldId: '',
//
//         );
//       }),
//       Consumer<AdminProvider>(builder: (context, sValue, child) {
//         sValue.getSupplierForAdmin();
//         return addSupplierScreen();
//       }),
//       Consumer<AdminProvider>(builder: (context, sValue, child) {
//
//         // sValue.clearZonesForAdmin();
//         sValue.getZonesForAdmin();
//         sValue.getRegionsForAdmin();
//         return AddZoneScreen(addedBy: widget.addedByName,);
//       }),
//       Dsrclearanceforadmin(),
//       BulkChangeScreen(),
//
//
//     ];
//   }
//   @override
//   Widget build(BuildContext context) {
//     final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(
//         context);
//     final adminWebProvider = Provider.of<AdminWebProvider>(
//         context, listen: false);
//     final adminProvider = Provider.of<AdminProvider>(context, listen: false);
//
//     // ✅ Place this block here
//     if (sidebarProvider.selectedIndex == 1) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         print("Navigated to phonorderScreenForAdmin");
//
//         adminProvider.fetchAllPhoneOrdersForAdmin();
//         adminProvider.fetchAdminRoutes();
//         // Example function call:
//         // adminWebProvider.fetchRouteData();
//       });
//     }
//     if (sidebarProvider.selectedIndex == 2) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         print("Navigated to RouteHomeScreenForAdmin");
//
//         adminProvider.fetchAllRegions();
//         adminProvider.fetchAdminRoutes();
//         // Example function call:
//         // adminWebProvider.fetchRouteData();
//       });
//     }
//
//     if (sidebarProvider.selectedIndex == 16) {
//       WidgetsBinding.instance.addPostFrameCallback((_) async {
//         print("Navigated to add routes");
//
//         adminProvider.getRegionsForAddRoute();
//
//       });
//     }
//     if (sidebarProvider.selectedIndex == 22) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         print("Navigated to dsrclearance");
//
//         adminProvider.fetchDsrStatusCounts();
//         adminProvider.fetchAdminRoutes();
//         adminProvider.fetchAllRegions();
//         adminProvider.fetchDsrClearanceRequestsAdmin("PENDING",selectedRegion: "All");
//
//       });
//     }
//     // if (sidebarProvider.selectedIndex == 21) {
//     //   WidgetsBinding.instance.addPostFrameCallback((_) {
//     //     print("Navigated to");
//     //
//     //     adminProvider.clearZonesForAdmin();
//     //     adminProvider.getZonesForAdmin();
//     //     adminProvider.getRegionsForAdmin();
//     //
//     //   });
//     // }
//     if (sidebarProvider.selectedIndex == 3) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         print("Navigated to RouteHomeScreenForAdmin");
//         adminProvider.setSelectedIndex(0);
//         adminProvider.fetchAllRegions();
//         adminProvider.fetchStaffDetails();
//         adminProvider.setSelectedStaffRole("All");
//         //     adminProvider.setSelectedRegion("All");
//         // Example function call:
//         // adminWebProvider.fetchRouteData();
//       });
//     }
//
//
//     // Call fetchEnquiries when the NewEnquiriesForAdmin tab is selected
//     if (sidebarProvider.selectedIndex == 0 &&
//         !adminWebProvider.isenquiryListLoading) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         adminWebProvider.fetchEnquiries(
//           'SAVED',
//           DateTime.now().subtract(Duration(hours: DateTime.now().hour, minutes: DateTime.now().minute, seconds: DateTime.now().second)),
//           DateTime.now(),
//         );
//       });
//     }
//
//
//     Widget getMainContent() {
//       switch (sidebarProvider.selectedIndex) {
//         case 0:
//           if (sidebarProvider.showEnquiryDetail == true) {
//
//
//             return NewEnquiryDetailsForAdmin(enquiry:  sidebarProvider.selectedEnquirysss!,addedBy: widget.addedByName,);
//           }
//           return sections[0]; // NewEnquiriesForAdmin
//         case 2:
//           if (sidebarProvider.showServiceAgreement == true) {
//             return  ServiceAgreementScreenForAdmin();
//           }
//           if (sidebarProvider.showMissingAdjustment == true) {
//             return MissingAdjustmentsForAdmin();
//           }
//           if (sidebarProvider.showProductSalesReport == true) {
//             return ProductWiseSalesReportForAdmin();
//           }
//           if (sidebarProvider.showBuildSettings == true) {
//             return BuildingSettingsForAdmin();
//           }
//           if (sidebarProvider.showRouteDetail == true) {
//             adminProvider.getBuildingDetailsRoutes(sidebarProvider.selectedRoute!.routeNo);
//             adminProvider.fetchStaffData(sidebarProvider.selectedRoute!.regionID,sidebarProvider.selectedRoute!.routeNo);
//             return RouteDetailScreenForAdmin(
//               addedByName: widget.addedByName,
//               addedById: widget.addedById,
//               addedByPhone: widget.addedByPhone,
//               addedRegion: '',
//               route: sidebarProvider.selectedRoute!,
//             );
//           }
//           return sections[2]; // RouteHomeScreenForAdmin
//         case 4:
//           if (sidebarProvider.showAddCoupon == true) {
//             return AddCouponScreen();
//           }
//           return sections[4]; // CouponsScreen
//         case 5:
//           if (adminProvider.showAddProduct == true) {
//             return AddProductScreen(addedBy: widget.addedByName,addedbyNum: widget.addedByPhone,addedById: widget.addedById,);
//           }
//           return sections[5]; // ProductScreen
//         case 11:
//           if (sidebarProvider.showCustomerDetails == true) {
//             return CustomerDetailsForAdmin(
//               customer: adminProvider.filteredCustomers[sidebarProvider
//                   .showCustomerIndex],adminName:widget.addedByName ,adminPhone: widget.addedByPhone,
//             );
//           }
//           return sections[11]; // CustomerScreen
//         default:
//           return sections[sidebarProvider.selectedIndex];
//       }
//     }
//
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             sidebarProvider.selectedIndex == 10
//                 ? IconSidebarForAdmin()
//                 : SidebarForAdmin(adminName: widget.addedByName),
//             sizedBoxWT10,
//             Expanded(
//               child: getMainContent(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class HomeScreenForAdmin extends StatefulWidget {
  final String addedById, addedByName, addedByPhone;

  const HomeScreenForAdmin({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  });

  @override
  State<HomeScreenForAdmin> createState() => _HomeScreenForAdminState();
}

class _HomeScreenForAdminState extends State<HomeScreenForAdmin> {
  late List<Widget> sections;
  final Set<int> _initializedIndices = {}; // ✅ Tracks which indices have been initialized

  @override
  void initState() {
    super.initState();
    sections = [
      NewEnquiresForAdmin(),
      PhoneOrdersHomeForAdmin(),
      RouteHomeScreenForAdmin(addedBy: widget.addedByName),
      StaffListPage(),
      CouponsScreen(),
      ProductScreen(
        addedBy: widget.addedByName,
        addedByid: widget.addedById,
        addedBynum: widget.addedByPhone,
      ),
      ManageNotificationsScreen(),
      OffersScreen(),
      SubscriptionPrizeScreen(),
      CustomerScreen(
          adminName: widget.addedByName, adminPhone: widget.addedByPhone),
      ReportsDashboardScreen(),
      ComplaintCategoryScreen(), //11
      RefferalScreen(),
      DispenserQRCodeScreen(),
      AddRoutesScreen(addedBy: widget.addedByName, from: '', routeId: ''),
      AddRegionScreen(addedBy: widget.addedByName),
      AddLocationScreen(addedBy: widget.addedByName), //16
      AddBuildingScreen(),
      AddCustomerTypeScreen(),
      AddJobRollScreen(addedByName: widget.addedByName),
      addSupplierScreen(),
      AddZoneScreen(addedBy: widget.addedByName),
      Dsrclearanceforadmin(),
      BulkChangeScreen(),
    ];
  }

  Widget getMainContent(
      DashboardScreenProviderForAdmin sidebarProvider,
      AdminProvider adminProvider,
      ) {
    switch (sidebarProvider.selectedIndex) {
      case 0:
        if (sidebarProvider.showEnquiryDetail == true) {
          return NewEnquiryDetailsForAdmin(
            enquiry: sidebarProvider.selectedEnquirysss!,
            addedBy: widget.addedByName,
          );
        }
        return sections[0];

      case 2:
        if (sidebarProvider.showServiceAgreement == true) {
          return ServiceAgreementScreenForAdmin();
        }
        if (sidebarProvider.showMissingAdjustment == true) {
          return MissingAdjustmentsForAdmin();
        }
        if (sidebarProvider.showProductSalesReport == true) {
          return ProductWiseSalesReportForAdmin();
        }
        if (sidebarProvider.showBuildSettings == true) {
          return BuildingSettingsForAdmin();
        }
        if (sidebarProvider.showRouteDetail == true) {
          adminProvider.getBuildingDetailsRoutes(
              sidebarProvider.selectedRoute!.routeNo);
          adminProvider.fetchStaffData(
            sidebarProvider.selectedRoute!.regionID,
            sidebarProvider.selectedRoute!.routeNo,
          );
          return RouteDetailScreenForAdmin(
            addedByName: widget.addedByName,
            addedById: widget.addedById,
            addedByPhone: widget.addedByPhone,
            addedRegion: '',
            route: sidebarProvider.selectedRoute!,
          );
        }
        return sections[2];

      case 4:
        if (sidebarProvider.showAddCoupon == true) {
          return AddCouponScreen();
        }
        return sections[4];

      case 5:
        if (adminProvider.showAddProduct == true) {
          return AddProductScreen(
            addedBy: widget.addedByName,
            addedbyNum: widget.addedByPhone,
            addedById: widget.addedById,
          );
        }
        return sections[5];

      case 11:
        if (sidebarProvider.showCustomerDetails == true) {
          return CustomerDetailsForAdmin(
            customer: adminProvider.filteredCustomers[
            sidebarProvider.showCustomerIndex],
            adminName: widget.addedByName,
            adminPhone: widget.addedByPhone,
          );
        }
        return sections[11];

      default:
        return sections[sidebarProvider.selectedIndex];
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
    Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminWebProvider =
    Provider.of<AdminWebProvider>(context, listen: false);
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sidebarProvider.selectedIndex == 10
                ? IconSidebarForAdmin()
                : SidebarForAdmin(adminName: widget.addedByName),
            sizedBoxWT10,
            Expanded(
              child:
              getMainContent(sidebarProvider, adminProvider),
            ),
          ],
        ),
      ),
    );
  }
}