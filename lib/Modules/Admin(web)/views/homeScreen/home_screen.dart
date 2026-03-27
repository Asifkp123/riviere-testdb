import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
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
import 'package:riviere/Modules/Admin(web)/views/updateAgreement/update_agreement_screen.dart';
import 'package:riviere/Modules/Admin(web)/views/subscriptionPrizeScreen/subscriptionPrizeScreen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBar.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/routeDetailScreenForBM.dart';
import 'package:riviere/Modules/Sales%20Executive/widgets/InActiveCustomerDetails_Screen.dart';

import 'package:riviere/Providers/storeManagerProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/js.dart';

import '../../../../Constants/comingSoon_view.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

import '../../controllers/admin_web_controller.dart';
import '../Banners/listBannersScreen.dart';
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
import '../same_customers/same_customers_screen.dart';
import '../service_request/service_request_screen.dart';

const int _adminCouponTabIndex = 20;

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

  @override
  void initState() {
    super.initState();
    sections = [
      NewEnquiresForAdmin(),
      // ComingSoonScreen(),
      PhoneOrdersHomeForAdmin(),
      SameCustomersScreen(
          adminName: widget.addedByName, adminPhone: widget.addedByPhone),
      ServiceRequestScreen(
          adminName: widget.addedByName, adminPhone: widget.addedByPhone),
      RouteHomeScreenForAdmin(addedBy: widget.addedByName),
      StaffListPage(),
      CouponsScreen(),
      ProductScreen(
        addedBy: widget.addedByName,
        addedByid: widget.addedById,
        addedBynum: widget.addedByPhone,
      ),
      ManageNotificationsScreen(),
      // OffersScreen(),
      // SubscriptionPrizeScreen(),
      CustomerScreen(
          adminName: widget.addedByName, adminPhone: widget.addedByPhone),
      ReportsDashboardScreen(),
      ComplaintCategoryScreen(
        addedBy: widget.addedByName,
      ), //11

      // ComingSoonScreen(),
      // ComingSoonScreen(),
      // ComingSoonScreen(),
      ///commented for future
      // RefferalScreen(),
      // DispenserQRCodeScreen(),
      AddRoutesScreen(addedBy: widget.addedByName, from: '', routeId: ''),
      AddRegionScreen(addedBy: widget.addedByName),
      AddLocationScreen(addedBy: widget.addedByName), //16
      AddBuildingScreen(),

      ///commented for future

      // ComingSoonScreen(),

      AddCustomerTypeScreen(),
      AddJobRollScreen(addedByName: widget.addedByName),
      // ComingSoonScreen(),

      addSupplierScreen(),
      UpdateAgreementScreen(
          adminName: widget.addedByName, adminPhone: widget.addedByPhone),
      // ComingSoonScreen(),
      // ComingSoonScreen(),
      // BannersScreen(),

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
          print(' RFJIROFJROFRF ');
          // adminProvider.getBuildingDetailsRoutes(
          //     sidebarProvider.selectedRoute!.routeNo);
          // adminProvider.fetchStaffData(
          //   sidebarProvider.selectedRoute!.regionID,
          //   sidebarProvider.selectedRoute!.routeNo,
          // );
          print(widget.addedByName + "dahbjafhjbhjads");
          // return RouteDetailScreenForAdmin(
          //   addedByName: widget.addedByName,
          //   addedById: widget.addedById,
          //   addedByPhone: widget.addedByPhone,
          //   addedRegion: '',
          //   route: sidebarProvider.selectedRoute!,
          // );

          return RouteDetailScreenForBM(
            routeNumber: sidebarProvider.selectedRoute?.routeNo ?? '',
            regionName: sidebarProvider.selectedRoute?.regionName ?? '',
            routeId: sidebarProvider.selectedRoute?.routID ?? '',
            regionId: sidebarProvider.selectedRoute?.regionID ?? '',
            region: sidebarProvider.selectedRoute?.regionName ?? '',
          );
        }
        return sections[2];
      case 3:
        return Builder(
          builder: (ctx) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              final adminPro = Provider.of<AdminProvider>(
                ctx,
                listen: false,
              );

              if (adminPro.selectedServiceRequestStatus == null) {
                adminPro.clearServiceRequestFilters();
                adminPro.setSelectedServiceRequestStatus('Pending');
              }
            });

            if (sidebarProvider.showRouteDetail == true) {
              return RouteDetailScreenForBM(
                routeNumber: sidebarProvider.selectedRoute?.routeNo ?? '',
                regionName: sidebarProvider.selectedRoute?.regionName ?? '',
                routeId: sidebarProvider.selectedRoute?.routID ?? '',
                regionId: sidebarProvider.selectedRoute?.regionID ?? '',
                region: sidebarProvider.selectedRoute?.regionName ?? '',
              );
            }

            return sections[3];
          },
        );

      case 4:
        return sections[4];

      case 5:
        if (adminProvider.showAddProduct == true) {
          return ProductScreen(
            addedBy: widget.addedByName,
            addedByid: widget.addedById,
            addedBynum: widget.addedByPhone,
          );
        }
        return sections[6];

      case _adminCouponTabIndex:
        if (sidebarProvider.showAddCoupon == true) {
          return AddCouponScreen();
        }
        return sections[5];

      case 9:
        // if (sidebarProvider.showCustomerDetails == true) {
        //   return CustomerDetailsForAdmin(
        //     customer: adminProvider.filteredCustomers[
        //     sidebarProvider.showCustomerIndex],
        //     adminName: widget.addedByName,
        //     adminPhone: widget.addedByPhone,
        //   );
        // }else
        if (adminProvider.showAddCustomer == true) {
          print("333333333333333333333333333333333333333");
          return ComingSoonScreen();
        }
        return sections[9];


      case 21:
        return sections[21];

      default:
        final mappedIndex = sidebarProvider.selectedIndex >= 5
            ? sidebarProvider.selectedIndex + 1
            : sidebarProvider.selectedIndex;
        if (mappedIndex < 0 || mappedIndex >= sections.length) {
          return sections[0];
        }
        return sections[mappedIndex];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Consumer2<DashboardScreenProviderForAdmin, AdminProvider>(
          builder: (context47, sidebarProvider, adminProvider, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sidebarProvider.selectedIndex == 8
                  ? IconSidebarForAdmin()
                  : SidebarForAdmin(adminName: widget.addedByName),
              sizedBoxWT10,
              Expanded(
                child: getMainContent(sidebarProvider, adminProvider),
              ),
            ],
          ),
        );
      }),
    );
  }
}
