import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/ComplaintsCategory/complaintsCategoryScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addBuildingScreen/addBuildingScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addCustomerTypeScreen/addCustomerType.dart';
import 'package:riviere/Modules/Admin(web)/views/addJobRollScreen/addjobRollScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addLocationScreen/addLocationScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addRegionScreen/addRegionScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addRoutesScreen/addRoutesScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/couponsScreen/addCouponScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/couponsScreen/couponsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/new_enquiry_details_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/task/admin_task_screen.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/addProductScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/productsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/reportsDashboardScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/building_settings_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/missing_adjustments_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/route_home_screen_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/views_serviceAgreements/ServiceAgreementScreen_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/updateAgreement/update_agreement_screen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBar.dart';
import 'package:riviere/Modules/Admin(web)/views/profile/controller/admin_profile_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/profile/views/admin_profile_screen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/routeDetailScreenForBM.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';

import '../../../../Constants/comingSoon_view.dart';
import '../../../Branch Manager (web)/screens/sales/BM_customer_details_view.dart';
import '../../controllers/admin_web_controller.dart';
import '../DSRclearanceForAdmin.dart';
import '../SalesClearancePage.dart';
import '../addStaffScreen/StaffListScreen.dart';
import '../addSupplierScreen/addSupplierScreen.dart';
import '../bulk_change/bulk_change_screen.dart';
import '../bulk_change_new/screens/bulk_change_new_screen.dart';
import '../composition_page.dart';
import '../consumptionAddingPortal/consumptionAddingPortalView.dart';
import '../customersScreen/adminCustomerDetailsPage.dart';
import '../customersScreen/customerScreen.dart';
import '../manageNotificationScreen/manageNotificationsScreee.dart';
import '../new enquiry/new_enquires_for_admin.dart';
import '../priceRequestsScreen/priceRequestsListScreen.dart';
import '../routes/routeDetailScreen_for_admin.dart';
import '../same_customers/same_customers_screen.dart';
import '../service_request/service_request_screen.dart';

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
  String? _previousRouteId;

  @override
  void initState() {
    super.initState();

    sections = [
      const NewEnquiresForAdmin(),
      // ComingSoonScreen(),
      const AdminTask(),
      SameCustomersScreen(
          adminName: widget.addedByName, adminPhone: widget.addedByPhone),
      ServiceRequestScreen(
          adminName: widget.addedByName, adminPhone: widget.addedByPhone),
      RouteHomeScreenForAdmin(addedBy: widget.addedByName),
      const StaffListPage(),
      const CouponsScreen(),
      ProductScreen(
        addedBy: widget.addedByName,
        addedByid: widget.addedById,
        addedBynum: widget.addedByPhone,
      ),
      const ManageNotificationsScreen(),
      // OffersScreen(),
      // SubscriptionPrizeScreen(),
      CustomerScreen(
          adminName: widget.addedByName, adminPhone: widget.addedByPhone),
      const ReportsDashboardScreen(),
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
      const AddBuildingScreen(),

      ///commented for future

      // ComingSoonScreen(),

      AddCustomerTypeScreen(),
      AddJobRollScreen(addedByName: widget.addedByName),
      // ComingSoonScreen(),

      const addSupplierScreen(),
      UpdateAgreementScreen(
          adminName: widget.addedByName, adminPhone: widget.addedByPhone),
      // ComingSoonScreen(),
      // ComingSoonScreen(),
      // BannersScreen(),

      const Dsrclearanceforadmin(),
      const BulkChangeNewScreen(),
      const SalesClearancePage(),
      const CompositionPage(),
      const PriceRequestListScreen(),
      ConsumptionAddingPortalView(),
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AdminProvider>(context, listen: false)
          .fetchAuthenticatedAdminPermissions(widget.addedByPhone);
    });
  }

  String? _getModuleKeyForIndex(int index) {
    switch (index) {
      case 0:
        return 'new_enquiry';
      case 1:
        return 'phone_order';
      case 2:
        return 'same_customer';
      case 3:
        return 'service_request';
      case 4:
        return 'routes';
      case 5:
        return 'staffs';
      case 6:
        return 'coupons';
      case 7:
        return 'products';
      case 8:
        return 'manage_notifications';
      case 9:
        return 'customers';
      case 10:
        return 'reports';
      case 11:
        return 'complaint_category';
      case 13:
        return 'region';
      case 14:
        return 'location';
      case 15:
        return 'buildings';
      case 16:
        return 'customer_type';
      case 17:
        return 'add_job_role';
      case 18:
        return 'current_supplier';
      case 19:
        return 'update_agreement';
      case 20:
        return 'dsr_clearance';
      case 21:
        return 'bulk_change';
      case 22:
        return 'sales_clearance';
      case 23:
        return 'compositions';
      case 24:
        return 'price_request';
    case 25:
    return 'sale_adding_portal';
    default:
    return null;
    }
  }

  Widget getMainContent(
    DashboardScreenProviderForAdmin sidebarProvider,
    AdminProvider adminProvider,
    AdminWebProvider adminWebProvider,
  ) {
    final modKey = _getModuleKeyForIndex(sidebarProvider.selectedIndex);
    if (modKey != null && !adminProvider.canView(modKey)) {
      return const Center(
        child: Text(
          'Access Denied: You do not have permission to view this page.',
          style: TextStyle(
            fontSize: 16,
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    if (sidebarProvider.selectedIndex != 4 ||
        sidebarProvider.routeSubIndex != 1) {
      _previousRouteId = null;
    }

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
        // if (sidebarProvider.showServiceAgreement == true) {
        //   return ServiceAgreementScreenForAdmin();
        // }
        // if (sidebarProvider.showMissingAdjustment == true) {
        //   return MissingAdjustmentsForAdmin();
        // }
        // if (sidebarProvider.showProductSalesReport == true) {
        //   return ProductWiseSalesReportForAdmin(
        //     routeRegionId: '',
        //     routeRegionName: '',
        //     routeNumber: '',
        //     from: 'ADMIN',
        //   );
        // }
        // if (sidebarProvider.showBuildSettings == true) {
        //   return BuildingSettingsForAdmin();
        // }
        // if (sidebarProvider.showRouteDetail == true) {
        //   return RouteDetailScreenForBM(
        //     routeNumber: sidebarProvider.selectedRoute?.routeNo ?? '',
        //     regionName: sidebarProvider.selectedRoute?.regionName ?? '',
        //     routeId: sidebarProvider.selectedRoute?.routID ?? '',
        //     regionId: sidebarProvider.selectedRoute?.regionID ?? '',
        //     region: sidebarProvider.selectedRoute?.regionName ?? '',
        //   );
        // }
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

            // if (sidebarProvider.showRouteDetail == true) {
            //   return RouteDetailScreenForAdmin(
            //     routeNumber: sidebarProvider.selectedRoute?.routeNo ?? '',
            //     regionName: sidebarProvider.selectedRoute?.regionName ?? '',
            //     routeId: sidebarProvider.selectedRoute?.routID ?? '',
            //     regionId: sidebarProvider.selectedRoute?.regionID ?? '',
            //     region: sidebarProvider.selectedRoute?.regionName ?? '',
            //   );
            // }

            return sections[3];
          },
        );

      case 6: // Coupons
        if (sidebarProvider.showAddCoupon == true) {
          return const AddCouponScreen();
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
          return const ComingSoonScreen();
        }
        if (sidebarProvider.customerSubIndex == 1 &&
            sidebarProvider.selectedCustomer != null &&
            sidebarProvider.showCustomerDetail == true) {
          return Builder(
            builder: (ctx) {
              return AdminCustomerDetailsScreenForSalesman(
                customerData: sidebarProvider.selectedCustomer!,
              );
            },
          );
        }
        return sections[9];

      case 4: // ✅ Routes
        if (sidebarProvider.showAddRoute == true) {
          return AddRoutesScreen(
            addedBy: widget.addedByName,
            from: '',
            routeId: '',
          );
        }
        if (sidebarProvider.routeSubIndex == 1 &&
            sidebarProvider.selectedRoute != null) {
          return Builder(
            builder: (ctx) {
              final currentRouteId = sidebarProvider.selectedRoute!.routID;
              if (_previousRouteId != currentRouteId) {
                _previousRouteId = currentRouteId;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  final salesManagerProvider =
                      Provider.of<SalesManagerMainProvider>(
                    ctx,
                    listen: false,
                  );
                  final now = DateTime.now();
                  final startOfToday = DateTime(now.year, now.month, now.day);
                  final endOfToday =
                      DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                  salesManagerProvider.setRouteCurrentDate(now);
                  salesManagerProvider.setRouteSelectedFromDate(startOfToday);
                  salesManagerProvider.setRouteSelectedToDate(endOfToday);

                  // Fetch dashboard counts (including enquiry count) on route load
                  final dashAdmin =
                      Provider.of<DashboardScreenProviderForAdmin>(
                    ctx,
                    listen: false,
                  );
                  dashAdmin.getDashBoardCountAdmin(
                    sidebarProvider.selectedRoute!.routeNo,
                    sidebarProvider.selectedRoute!.regionID,
                  );

                  // Fetch delivery counts and progress bar items for today
                  salesManagerProvider.fetchTodayDeliveriesCount(
                    sidebarProvider.selectedRoute!.regionID,
                    sidebarProvider.selectedRoute!.routeNo,
                    startOfToday,
                    endOfToday,
                  );
                });
              }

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

      case 30:
        return AdminProfileScreen(
          adminName: widget.addedByName,
          adminPhone: widget.addedByPhone,
        );

      default:
        if (sidebarProvider.selectedIndex < 0 ||
            sidebarProvider.selectedIndex >= sections.length) {
          return sections[0];
        }
        return sections[sidebarProvider.selectedIndex];
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AdminProfileProvider>(
      create: (context) => AdminProfileProvider()..fetchProfile(),
      child: Scaffold(
        backgroundColor: whiteF7F7,
        body: Consumer3<DashboardScreenProviderForAdmin, AdminProvider,
                AdminWebProvider>(
            builder:
                (context47, sidebarProvider, adminProvider, adminWeb, child) {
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
                  child:
                      getMainContent(sidebarProvider, adminProvider, adminWeb),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
