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


import '../DSRclearanceForAdmin.dart';
import '../LoginScreen/loginScreen.dart';
import '../addStaffScreen/StaffListScreen.dart';
import '../addSupplierScreen/addSupplierScreen.dart';
import '../companyAdjustmentScreen/companyAdjustmentScreen.dart';
import '../customersScreen/customerScreen.dart';
import '../dispenserQRcode/dispenserQRcodeScreen.dart';
import '../manageNotificationScreen/manageNotificationsScreee.dart';
import '../new enquiry/new_enquires_for_admin.dart';
import '../routes/routeDetailScreen_for_admin.dart';

class HomeScreenForAdmin extends StatelessWidget {
  String addedById, addedByName, addedByPhone;
  HomeScreenForAdmin({super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  } );

  final List<Widget> sections = [
    Consumer<AdminProvider>(builder: (context, value, child) {
      // value.fetchEnquiries();
      return     NewEnquiresForAdmin();
    }),
    // NewEnquiresForAdmin(),
    PhoneOrdersHomeForAdmin(),
    RouteHomeScreenForAdmin(),

    StaffListPage(),

    CouponsScreen(),
    ProductScreen(),
    CompanyAdjustmentsForAdmin(),
    FOCRequestScreen(),
    ManageNotificationsScreen(),
    Consumer<AdminProvider>(builder: (context, offerValue, child) {
      offerValue.getAllOffers();
      return OffersScreen();
    }),
    ReportsDashboardScreen(),
    CustomerScreen(),
    SubscriptionPrizeScreen(),
    Consumer<AdminProvider>(builder: (context, value, child) {
      value.getComplaintCategory();
      return ComplaintCategoryScreen();
    }),
    RefferalScreen(),
    DispenserQRCodeScreen(),
    AddRoutesScreen(),
    Consumer<AdminProvider>(builder: (context, regValue, child) {
      regValue.getRegionsForAdmin();
      return AddRegionScreen();
    }),
    Consumer<AdminProvider>(builder: (context, locValue, child) {
      locValue.getLocationsForAdmin();
      return AddLocationScreen();
    }),
    AddBuildingScreen(),
    Consumer<AdminProvider>(builder: (context, custValue, child) {
      custValue.getCustomerType();
      return AddCustomerTypeScreen();
    }),
    Consumer<AdminProvider>(builder: (context, regValue, child) {
      regValue.getJobRollForAdmin();
      return AddJobRollScreen(
          // from: 'NEW',
          // oldId: '',

          );
    }),
    Consumer<AdminProvider>(builder: (context, sValue, child) {
      sValue.getSupplierForAdmin();
      return addSupplierScreen();
    }),
    Dsrclearanceforadmin(),


  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final dbProvider = Provider.of<AdminProvider>(context);
    final admin = Provider.of<AdminProvider>(context);

    Widget getMainContent() {
      switch (sidebarProvider.selectedIndex) {
        case 0:
          print("objecmkjmlkmlkt");
          DateTime now = DateTime.now();
          DateTime startDate = DateTime(now.year, now.month, now.day); // today 00:00
          DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
          // admin.fetchEnquiries(startDate,endDate);
          admin.fetchEnquiries();

          if (sidebarProvider.showEnquiryDetail == true)
            return NewEnquiryDetailsForAdmin();

          return sections[0];

        case 2:
          if (sidebarProvider.showServiceAgreement == true)
            return const ServiceAgreementScreenForAdmin();
          if (sidebarProvider.showMissingAdjustment == true)
            return MissingAdjustmentsForAdmin();

          if (sidebarProvider.showProductSalesReport == true)
            return ProductWiseSalesReportForAdmin();
          if (sidebarProvider.showBuildSettings == true)
            return BuildingSettingsForAdmin();
          if (sidebarProvider.showRouteDetail == true)
             RouteDetailScreenForAdmin(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,addedRegion: '',);

          return sections[2];
        case 4:
          if (sidebarProvider.showAddCoupon == true) return AddCouponScreen();

          return sections[4];
        case 5:
          if (admin.showAddProduct == true) return AddProductScreen();

          return sections[5];
        case 11:
          if (sidebarProvider.showCustomerDetails == true)
            return CustomerDetailsForAdmin(
              customer: dbProvider
                  .filteredCustomers[sidebarProvider.showCustomerIndex],
            );

          return sections[11];

        default:
          return sections[sidebarProvider.selectedIndex];
      }
    }

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sidebarProvider.selectedIndex == 10
                ? IconSidebarForAdmin()
                : SidebarForAdmin(adminName:addedByName),
            sizedBoxWT10,
            // Main Content
            Expanded(
              child: getMainContent(),
            ),
          ],
        ),
      ),
    );
  }
}

