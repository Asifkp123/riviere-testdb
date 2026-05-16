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
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';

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
import '../SalesClearancePage.dart';
import '../addStaffScreen/StaffListScreen.dart';
import '../addSupplierScreen/addSupplierScreen.dart';
import '../addZoneScreen.dart';
import '../bulk_change/bulk_change_screen.dart';
import '../bulk_change/change_screen.dart';
import '../companyAdjustmentScreen/companyAdjustmentScreen.dart';
import '../composition_page.dart';
import '../customersScreen/customerScreen.dart';
import '../dispenserQRcode/dispenserQRcodeScreen.dart';
import '../manageNotificationScreen/manageNotificationsScreee.dart';
import '../new enquiry/new_enquires_for_admin.dart';
import '../routes/routeDetailScreen_for_admin.dart';
import '../same_customers/same_customers_screen.dart';
import '../service_request/service_request_screen.dart';
import '../priceRequestsScreen/priceRequestsListScreen.dart';


const int _adminCouponTabIndex = 6;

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
      SalesClearancePage(),
      CompositionPage(),
      PriceRequestListScreen(),
    ];


  }

  Widget getMainContent(
    DashboardScreenProviderForAdmin sidebarProvider,
    AdminProvider adminProvider,
    AdminWebProvider adminWebProvider,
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
          return RouteDetailScreenForBM(
            routeNumber: sidebarProvider.selectedRoute?.routeNo ?? '',
            regionName: sidebarProvider.selectedRoute?.regionName ?? '',
            routeId: sidebarProvider.selectedRoute?.routID ?? '',
            regionId: sidebarProvider.selectedRoute?.regionID ?? '',
            region: sidebarProvider.selectedRoute?.regionName ?? '',
          );
        }
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (adminProvider.enquiryPages.isNotEmpty) return;
        adminProvider.fetchSameCustomersPage(
          isInitial: true,
          enquiryByQuery: adminWebProvider.selectedEnquiryBy,
          executiveQuery: adminWebProvider.selectedExecutive,
          toDate: adminWebProvider.toEnquiryDate,
          statusQuery: adminProvider.selectedSameCustomerStatus,
          queryText: adminProvider.searchSameCustomerController.text,
          regionQuery: adminProvider.selectedCity,
          fromDate: adminWebProvider.fromEnquiryDate,
          routeQuery: adminProvider.selectedRouteNoForReport != "Route"
              ? adminProvider.selectedRouteNoForReport
              : null,
        );
        });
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
              return RouteDetailScreenForAdmin(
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

      case 6: // Coupons
        if (sidebarProvider.showAddCoupon == true) {
          return AddCouponScreen();
        }
        return sections[6];

      case 7: // Products
        if (adminProvider.showAddProduct == true) {
          return AddProductScreen(
            addedBy: widget.addedByName,
            addedById: widget.addedById,
            addedbyNum: widget.addedByPhone,
          );
        }
        return sections[7];

      case 9: // Customers
        if (adminProvider.showAddCustomer == true) {
          return ComingSoonScreen();
        }
        WidgetsBinding.instance.addPostFrameCallback((_)async {
          if(adminProvider.filterCustomersReportList.isNotEmpty)return;
          adminProvider.refreshCustomerReport;
          adminProvider.fetchInitialCustomersDetailsReport(
            status: adminProvider.selectedCustomerStatus.isNotEmpty
                ? adminProvider.selectedCustomerStatus
                : null,
            fromPetBottle:
            adminProvider.isPetBottleFilterClicked
                ? "Yes"
                : null,
            foc: adminProvider.selectedFocForReport,
            mFoc: adminProvider.selectedMFocForReport,
            queryText:
            adminProvider.searchCustomerController.text,
            regionQuery:
            adminProvider.selectedCity != "All"
                ? adminProvider.selectedCity
                : null,
            routeNumber:
            adminProvider.selectedRouteNoForReport != "Route"
                ? adminProvider.selectedRouteNoForReport
                : null,
            customerTypeQuery:
            adminProvider.selectedCustomerTypeForReport != "Customer Type"
                ? adminProvider.selectedCustomerTypeForReport
                : null,
          );
        });
        return sections[9];

      case 4: // ✅ Routes
        if (sidebarProvider.routeSubIndex == 1 &&
            sidebarProvider.selectedRoute != null) {
          return Builder(
            builder: (ctx) {
              // Clear date filters when route changes
              final salesManagerProvider =
                  Provider.of<SalesManagerMainProvider>(ctx, listen: false);
              salesManagerProvider.setRouteSelectedFromDate(null);
              salesManagerProvider.setRouteSelectedToDate(null);

              return RouteDetailScreenForAdmin(
                routeId: sidebarProvider.selectedRoute!.routID,
                regionId: sidebarProvider.selectedRoute!.regionID,
                region: sidebarProvider.selectedRoute!.regionName,
                routeNumber: sidebarProvider.selectedRoute!.routeNo,
                regionName: sidebarProvider.selectedRoute!.regionName,
              );
            },
          );
        }
        return sections[4];

      case 21:
        return sections[21];

      default:
        if (sidebarProvider.selectedIndex < 0 ||
            sidebarProvider.selectedIndex >= sections.length) {
          return sections[0];
        }
        return sections[sidebarProvider.selectedIndex];
    }
    if (sidebarProvider.selectedIndex >= 0 &&
        sidebarProvider.selectedIndex < sections.length) {
      return sections[sidebarProvider.selectedIndex];
    }
    return sections[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Consumer3<DashboardScreenProviderForAdmin, AdminProvider,AdminWebProvider>(
          builder: (context47, sidebarProvider, adminProvider,adminWeb, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sidebarProvider.selectedIndex == 9
                  ? IconSidebarForAdmin()
                  : SidebarForAdmin(adminName: widget.addedByName),
              sizedBoxWT10,
              Expanded(
                child: getMainContent(sidebarProvider, adminProvider,adminWeb),
              ),
            ],
          ),
        );
      }),
    );
  }
}
