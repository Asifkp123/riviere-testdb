import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBarItem.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Customer App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import '../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../controllers/admin_controllers.dart';
import '../controllers/admin_web_controller.dart';
import '../views/LoginScreen/loginScreen.dart';

class SidebarForAdmin extends StatelessWidget {
  String adminName;
  SidebarForAdmin({
    super.key,
    required this.adminName,
  });

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context,listen: false);
    final authProvider = Provider.of<AuthProviderForAdmin>(context,listen: false);
    final adminProvider = Provider.of<AdminProvider>(context,listen: false);
    final adminWebProvider = Provider.of<AdminWebProvider>(context,listen: false);
    bool _isTapped = false;
    return Container(
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage('assets/person.png'),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: adminName,
                      fontSize: font14,
                      color: blue3F9D,
                      fontweight: wt600,
                    ),
                    Text_Widget(
                      text: 'Admin',
                      fontSize: font14,
                      color: grey5454,
                      fontweight: wt600,
                    ),
                  ],
                ),
              ],
            ),
            sizedBoxHT25,
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/newEnquiry.png",
              label: 'New Enquiry',
              selected: sidebarProvider.selectedIndex == 0,
              onTap: () {
                sidebarProvider.setSelectedIndex(0);
                sidebarProvider.backToPreviousScreen();
                adminProvider.setSelectedLocRegions('All', context);
                if (!adminWebProvider.isLoadingEnquiries) {
                  adminWebProvider.refresh();
                }
              },
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/phoneOrder.png",
              label: 'Phone Order',
              selected: sidebarProvider.selectedIndex == 1,
              onTap: () {
                sidebarProvider.setSelectedIndex(1);
                adminProvider.refresh(context);
                // adminProvider.fetchAllPhoneOrdersForAdmin();
                // adminProvider.fetchInitialPhoneOrdersAlgolia();
              },
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/route.png",
              label: 'Routes',
              selected: sidebarProvider.selectedIndex == 2,
              onTap: () {
                sidebarProvider.setSelectedIndex(2);
                adminProvider.resetAllFilters(context);
              },
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/staff.png",
              label: 'Staffs',
              selected: sidebarProvider.selectedIndex == 3,
              onTap: () {
                sidebarProvider.setSelectedIndex(3);
                adminProvider.setSelectedIndex(0);
                adminProvider.clearStaff( );
                adminProvider.setSelectedStaffRole("All");
                adminProvider.setSelectedRegion("All");
                adminProvider.fetchStaffDetails( );

              },
            ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/coupon.png",
            //   label: 'Coupons',
            //   selected: sidebarProvider.selectedIndex == 4,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(4);
            //     sidebarProvider.backToPreviousScreen();
            //   },
            // ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/products.png",
              label: 'Products',
              selected: sidebarProvider.selectedIndex == 4,
              onTap: () {
                adminProvider.getAllProducts();
                sidebarProvider.setSelectedIndex(4);
              },
            ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/Company Adjustment.png",
            //   label: 'Company Adjustments',
            //   selected: sidebarProvider.selectedIndex == 6,
            //   onTap: () => sidebarProvider.setSelectedIndex(6),
            // ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/FOC Request.png",
            //   label: 'FOC Request',
            //   selected: sidebarProvider.selectedIndex == 7,
            //   onTap: () => sidebarProvider.setSelectedIndex(7),
            // ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/Manage.png",
              label: 'Manage Notifications',
              selected: sidebarProvider.selectedIndex == 5,
              onTap: () {
                adminProvider.getNotification(isInitialLoad: true);
                sidebarProvider.setSelectedIndex(5);
              },
            ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/ic_outline-local-offer.png",
            //   label: 'Offers',
            //   selected: sidebarProvider.selectedIndex == 7,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(7);
            //     adminProvider.getAllOffers();
            //   },
            // ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/card_membership.png",
            //   label: 'Subscription Price',
            //   selected: sidebarProvider.selectedIndex == 8,
            //   onTap: () => sidebarProvider.setSelectedIndex(8),
            // ),

            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/f7_person-2.png",
              label: 'Customers',
              selected: sidebarProvider.selectedIndex == 6,
              onTap: () {
                sidebarProvider.setSelectedIndex(6);
                adminProvider.showAddCustomer = false;
                adminProvider.refreshCustomerReport();
              }
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/report.png",
              label: 'Reports',
              selected: sidebarProvider.selectedIndex == 7,
              onTap: () {
                sidebarProvider.setSelectedIndex(7);
                adminProvider.refreshCustomerReport();
              },
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/category.png",
              label: 'Complaints Category',
              selected: sidebarProvider.selectedIndex == 8,
              onTap: () {
                sidebarProvider.setSelectedIndex(8);
                adminProvider.getComplaintCategory();
                adminProvider.clearComplaintCategory();
              },
            ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/article_shortcut.png",
            //   label: 'Refferals',
            //   selected: sidebarProvider.selectedIndex == 12,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(12);
            //   },
            // ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/qr_code.png",
            //   label: 'Dispenser QR Code',
            //   selected: sidebarProvider.selectedIndex == 13,
            //   onTap: () => sidebarProvider.setSelectedIndex(13),
            // ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/addroute.png",
              label: 'Add Route',
              selected: sidebarProvider.selectedIndex == 9,
              onTap: () => sidebarProvider.setSelectedIndex(9),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/addregion.png",
              label: 'Regions',
              selected: sidebarProvider.selectedIndex == 10,
              onTap: () {
                sidebarProvider.setSelectedIndex(10);
                adminProvider.getRegionsForAdmin();
              },
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/locations.png",
              label: 'Locations',
              selected: sidebarProvider.selectedIndex == 11,
              onTap: () {
                sidebarProvider.setSelectedIndex(11);
                adminProvider.getRegionsForAddRoute();
                adminProvider.clearLocationScreen();
                adminProvider.resetSelection();

                // adminProvider.getLocationsForAdmin();
                // adminProvider.fetchInitialLocations();
              },
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/building (3).png",
              label: 'Buildings',
              selected: sidebarProvider.selectedIndex == 12,
              onTap: () {
                sidebarProvider.setSelectedIndex(12);
                adminProvider.clearBuildingScreen();
                adminProvider.getBuildingDetails();
                },
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/customer.png",
              label: 'Customer Type',
              selected: sidebarProvider.selectedIndex == 13,
              onTap: () {
                sidebarProvider.setSelectedIndex(13);
                adminProvider.getCustomerType();
              },
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/staff.png",
              label: 'Add Job Role',
              selected: sidebarProvider.selectedIndex == 14,
              onTap: () {
                sidebarProvider.setSelectedIndex(14);
                adminProvider.getJobRollForAdmin();
              },
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/adminImages/currentsupplier.png",
              label: 'Current Suppliers ',
              selected: sidebarProvider.selectedIndex == 15,
              onTap: () {
                sidebarProvider.setSelectedIndex(15);
                adminProvider.getSupplierForAdmin();
              },
            ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/zones.png",
            //   label: 'Zone',
            //   selected: sidebarProvider.selectedIndex == 21,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(21);
            //     adminProvider.resetSelectionZones();
            //     // adminProvider.getZonesForAdmin();
            //     adminProvider.getRegionsForAdmin();
            //   },
            // ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/unavailable.png",
            //   label: 'DSR CLEARANCE ',
            //   selected: sidebarProvider.selectedIndex == 21,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(21);
            //     adminProvider.fetchDsrStatusCounts();
            //     adminProvider.fetchAdminRoutes();
            //     adminProvider.fetchAllRegions();
            //     adminProvider.fetchDsrClearanceRequestsAdmin(
            //       "PENDING",
            //       selectedRegion: "All",
            //     );
            //   },
            // ),
            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/bulk_change.png",
            //   label: 'Bulk Change',
            //   selected: sidebarProvider.selectedIndex == 23,
            //   onTap: () => sidebarProvider.setSelectedIndex(23),
            // ),

            // SidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/coupon.png",
            //   label: 'Banners',
            //   selected: sidebarProvider.selectedIndex == 22,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(22);
            //     if(adminProvider.listBannersLoader){
            //       return;
            //     }
            //     adminProvider.fetchBanners();
            //   },
            // ),
            SidebarItemForAdmin(
              unselectedicon:
                  "assets/adminImages/log-out (1).png", // Add a logout icon to your assets
              label: 'Logout',
              selected:
                  sidebarProvider.selectedIndex == 16, // Adjust index as needed
              onTap: () {
                authProvider.otpController.clear();
                if (!_isTapped) {
                  _isTapped = true;
                  print("dsddd");
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return LogoutConfirmationDialog(context);
                    },
                  ).then((_) => _isTapped = false);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class IconSidebarForAdmin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context,listen: false);

    final adminProvider = Provider.of<AdminProvider>(context);
    final adminWebProvider = Provider.of<AdminWebProvider>(context,listen: false);

    return Container(
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            sizedBoxHT10,
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage('assets/person.png'),
                ),
              ],
            ),
            sizedBoxHT25,
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/newEnquiry.png",
              selected: sidebarProvider.selectedIndex == 0,
              onTap: () {
                sidebarProvider.setSelectedIndex(0);
                sidebarProvider.backToPreviousScreen();
                adminProvider.setSelectedLocRegions('All', context);
                if (!adminWebProvider.isLoadingEnquiries) {
                  adminWebProvider.refresh();
                }
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/phoneOrder.png",
              selected: sidebarProvider.selectedIndex == 1,
              onTap: () {
                sidebarProvider.setSelectedIndex(1);
                adminProvider.fetchAllRegions();
                // adminProvider.fetchAllPhoneOrdersForAdmin();
                // adminProvider.fetchInitialPhoneOrdersAlgolia();
                adminProvider.fetchAdminRoutes();
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/route.png",
              selected: sidebarProvider.selectedIndex == 2,
              onTap: () {
                sidebarProvider.setSelectedIndex(2);
                adminProvider.fetchAllRegions();
                adminProvider.fetchAdminRoutes();
              },
            ),

            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/staff.png",
              selected: sidebarProvider.selectedIndex == 3,
              onTap: () {
                sidebarProvider.setSelectedIndex(3);
                adminProvider.setSelectedIndex(0);
                adminProvider.fetchAllRegions();
                adminProvider.fetchStaffDetails();
                adminProvider.setSelectedStaffRole("All");
              },
            ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/coupon.png",
            //   selected: sidebarProvider.selectedIndex == 4,
            //   onTap: () => sidebarProvider.setSelectedIndex(4),
            // ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/products.png",
              selected: sidebarProvider.selectedIndex == 4,
              onTap: () => sidebarProvider.setSelectedIndex(4),
            ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/Company Adjustment.png",
            //   selected: sidebarProvider.selectedIndex == 6,
            //   onTap: () => sidebarProvider.setSelectedIndex(6),
            // ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/FOC Request.png",
            //   selected: sidebarProvider.selectedIndex == 7,
            //   onTap: () => sidebarProvider.setSelectedIndex(7),
            // ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/Manage.png",
              selected: sidebarProvider.selectedIndex == 5,
              onTap: () => sidebarProvider.setSelectedIndex(5),
            ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/ic_outline-local-offer.png",
            //   selected: sidebarProvider.selectedIndex == 7,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(7);
            //     adminProvider.getAllOffers();
            //   },
            // ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/card_membership.png",
            //   selected: sidebarProvider.selectedIndex == 8,
            //   onTap: () => sidebarProvider.setSelectedIndex(8),
            // ),

            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/f7_person-2.png",
              selected: sidebarProvider.selectedIndex == 6,
              onTap: () => sidebarProvider.setSelectedIndex(6),
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/report.png",
              selected: sidebarProvider.selectedIndex == 7,
              onTap: () => sidebarProvider.setSelectedIndex(7),
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/category.png",
              selected: sidebarProvider.selectedIndex == 8,
              onTap: () {
                sidebarProvider.setSelectedIndex(8);
                adminProvider.getComplaintCategory();
              },
            ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/article_shortcut.png",
            //   selected: sidebarProvider.selectedIndex == 12,
            //   onTap: () => sidebarProvider.setSelectedIndex(12),
            // ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/qr_code.png",
            //   selected: sidebarProvider.selectedIndex == 13,
            //   onTap: () => sidebarProvider.setSelectedIndex(13),
            // ),
            IconSidebarItemForAdmin(
              unselectedicon:  "assets/adminImages/addroute.png",
              selected: sidebarProvider.selectedIndex == 9,
              onTap: () => sidebarProvider.setSelectedIndex(9),
            ),
            IconSidebarItemForAdmin(
              unselectedicon:  "assets/adminImages/addregion.png",
              selected: sidebarProvider.selectedIndex == 10,
              onTap: () {
                sidebarProvider.setSelectedIndex(10);
                adminProvider.getRegionsForAdmin();
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon:  "assets/adminImages/locations.png",
              selected: sidebarProvider.selectedIndex == 11,
              onTap: () {
                sidebarProvider.setSelectedIndex(11);
                adminProvider.getRegionsForAddRoute();
                adminProvider.getLocationsForAdmin();
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/building (3).png",
              selected: sidebarProvider.selectedIndex == 12,
              onTap: ()  {
                sidebarProvider.setSelectedIndex(12);
                adminProvider.clearBuildingScreen();
                adminProvider.getBuildingDetails();
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/customer.png",
              selected: sidebarProvider.selectedIndex == 13,
              onTap: () {
                sidebarProvider.setSelectedIndex(13);
                adminProvider.getCustomerType();
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon:  "assets/adminImages/staff.png",
              selected: sidebarProvider.selectedIndex == 14,
              onTap: () {
                sidebarProvider.setSelectedIndex(14);
                adminProvider.getJobRollForAdmin();
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/currentsupplier.png",
              selected: sidebarProvider.selectedIndex == 15,
              onTap: () {
                sidebarProvider.setSelectedIndex(15);
                adminProvider.getSupplierForAdmin();
              },
            ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/zones.png",
            //   selected: sidebarProvider.selectedIndex == 21,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(21);
            //     adminProvider.resetSelectionZones();
            //     // adminProvider.getZonesForAdmin();
            //     adminProvider.getRegionsForAdmin();
            //   },
            // ),
            // IconSidebarItemForAdmin(
            //   unselectedicon:  "assets/adminImages/unavailable.png",
            //   selected: sidebarProvider.selectedIndex == 22,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(22);
            //     adminProvider.fetchDsrStatusCounts();
            //     adminProvider.fetchAdminRoutes();
            //     adminProvider.fetchAllRegions();
            //     adminProvider.fetchDsrClearanceRequestsAdmin(
            //       "PENDING",
            //       selectedRegion: "All",
            //     );
            //   },
            // ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/route.png",
            //   selected: sidebarProvider.selectedIndex == 23,
            //   onTap: () {
            //     sidebarProvider.setSelectedIndex(23);
            //   },
            // ),
            // IconSidebarItemForAdmin(
            //   unselectedicon: "assets/adminImages/bulk_change.png",
            //   selected: sidebarProvider.selectedIndex == 23,
            //   onTap: () => sidebarProvider.setSelectedIndex(23),
            // ),
          ],
        ),
      ),
    );
  }
}

class ReportSidebarForAdmin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    final adminPro2 = Provider.of<AdminProviderTwo>(context, listen: false);
    final reportsPro = Provider.of<ReportsProvider>(context, listen: false);
    final custCare =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    return Container(
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 19.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: 250,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Reports",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: whiteF4F5,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: InkWell(
                              onTap: () {
                                sidebarProvider.toggleReportSidebarVisibility();
                              },
                              child: Image.asset(
                                'assets/arrow-left-double.png',
                                scale: 4,
                              )),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxHT25,
            ReportSidebarItemForAdmin(
              label: 'All Customers Report',
              selected: sidebarProvider.selectedReportIndex == 0,
              onTap: () {
                adminPro.refreshCustomerReport();
                sidebarProvider.setSelectedReportIndex(0);
              },
            ), ReportSidebarItemForAdmin(
              label: 'Existing Customers Report',
              selected: sidebarProvider.selectedReportIndex == 1,
              onTap: () {
                adminPro.refreshCustomerReport();
                sidebarProvider.setSelectedReportIndex(1);
              },
            ),
            ReportSidebarItemForAdmin(
              label: 'Service Agreements Report',
              selected: sidebarProvider.selectedReportIndex == 2,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(2);
                adminPro.setSelectedServiceAgreementFilter("NEW", context);
                adminPro.clearServiceAgreementReports();
                context
                    .read<CustomerCareWebMainProvider>()
                    .selectedProductName
                    .value = null;
                adminPro.fetchInitialServiceAgreements(
                  serviceAgreementType: adminPro.selectedServiceAgreementFilter,
                );
                custCare.getAllProducts('', '');
              },
            ),
            ReportSidebarItemForAdmin(
              label: 'Company Adjustment Report',
              selected: sidebarProvider.selectedReportIndex == 3,
              onTap: () => sidebarProvider.setSelectedReportIndex(3),
            ),
            ReportSidebarItemForAdmin(
              label: 'Customer Consumption Report',
              selected: sidebarProvider.selectedReportIndex == 4,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(4);
                adminPro.clearCustomerConsumptionReportModelReports();
                adminPro.fetchInitialCustomerConsumptionReport();
              },
            ),
            ReportSidebarItemForAdmin(
              label: 'Deposit Report',
              selected: sidebarProvider.selectedReportIndex == 5,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(5);
                adminPro.clearDepositReportModelReports();
                adminPro.fetchInitialDepositReport();
              },
            ),
            // ReportSidebarItemForAdmin(
            //   label: 'Shifted Customers Report',
            //   selected: sidebarProvider.selectedReportIndex == 5,
            //   onTap: () {
            //     adminPro.refreshShiftedCustomerReport();
            //     sidebarProvider.setSelectedReportIndex(5);
            //   },
            // ),
            ReportSidebarItemForAdmin(
                label: 'Daily Sales Report',
                selected: sidebarProvider.selectedReportIndex == 6,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(6);
                  adminPro.selectDailySalesReportDate = DateTime.now();
                  adminPro.fetchAllRegionsDeliveriesCount(
                      adminPro.selectDailySalesReportDate!);
                }),
            ReportSidebarItemForAdmin(
                label: 'New Enquiries Report',
                selected: sidebarProvider.selectedReportIndex == 7,
                onTap: () {
                  adminPro.refreshNewEnquiryReport();
                  sidebarProvider.setSelectedReportIndex(7);
                }),
            // ReportSidebarItemForAdmin(
            //   label: 'New Refferals Report',
            //   selected: sidebarProvider.selectedReportIndex == 8,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(8),
            // ),
            // ReportSidebarItemForAdmin(
            //   label: 'Service Report',
            //   selected: sidebarProvider.selectedReportIndex == 9,
            //   onTap: () {
            //     adminPro.clearServiceRequestReports();
            //     sidebarProvider.setSelectedReportIndex(9);
            //     adminPro.fetchComplaintTypes();
            //   },
            // ),
            ReportSidebarItemForAdmin(
              label: 'Complaints Report',
              selected: sidebarProvider.selectedReportIndex == 8,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(8);
                adminPro.clearComplaintsReports();
                context
                    .read<CustomerCareWebMainProvider>()
                    .selectedComplaintType
                    .value = null;
                custCare.fetchComplaintTypes();
                adminPro.fetchInitialComplaintReport();
              },
            ),
            // ReportSidebarItemForAdmin(
            //   label: 'Accessories Tracking Report',
            //   selected: sidebarProvider.selectedReportIndex == 11,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(11),
            // ),
            ReportSidebarItemForAdmin(
              label: 'Coupon Customers Report',
              selected: sidebarProvider.selectedReportIndex == 9,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(9);
                reportsPro.refreshCouponCustomerReport(adminPro);
              }
            ),
            // ReportSidebarItemForAdmin(
            //   label: 'Coupon Redemption Report',
            //   selected: sidebarProvider.selectedReportIndex == 13,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(13),
            // ),
            // ReportSidebarItemForAdmin(
            //   label: 'Coupon Issue Report',
            //   selected: sidebarProvider.selectedReportIndex == 14,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(14),
            // ),
            // ReportSidebarItemForAdmin(
            //   label: 'DSR Clearance Report',
            //   selected: sidebarProvider.selectedReportIndex == 15,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(15),
            // ),
            ReportSidebarItemForAdmin(
              label: 'Store Report',
              selected: sidebarProvider.selectedReportIndex == 10,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(10);
              adminPro2. calculateTotalPages();

              adminPro2.calculateTotalPagesInvetry('Inventory In');
              adminPro2.fetchAllStoreTransferReport();
              adminPro2. getInventoryInOutReports("Inventory In");
              adminPro2. fetchSalesExecutives();
              adminPro2. loadRoutesForRegion();
              adminPro2. getAllProductsForCurrentReport();
              adminPro2. fetchRegions();
              adminPro2. fetchProductionUnits();
              // sidebarProvider.setSelectedIndex(3);
              },
            ),
            // ReportSidebarItemForAdmin(
            //   label: 'Customer Details Changes Report',
            //   selected: sidebarProvider.selectedReportIndex == 17,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(17),
            // ),
            // ReportSidebarItemForAdmin(
            //   label: 'Sales Commission Report',
            //   selected: sidebarProvider.selectedReportIndex == 18,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(18),
            // ),
            // ReportSidebarItemForAdmin(
            //   label: 'Executive Commission Report',
            //   selected: sidebarProvider.selectedReportIndex == 19,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(19),
            // ),
          ],
        ),
      ),
    );
  }
}
class ReportSidebarForAdminBM extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    final adminPro2 = Provider.of<AdminProviderTwo>(context, listen: false);
    final reportsPro = Provider.of<ReportsProvider>(context, listen: false);
    final custCare = Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    return Container(
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 19.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: 250,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Reports",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: whiteF4F5,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: InkWell(
                              onTap: () {
                                sidebarProvider.toggleReportSidebarVisibility();
                              },
                              child: Image.asset(
                                'assets/arrow-left-double.png',
                                scale: 4,
                              )),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxHT25,
            // INDEX 0
            ReportSidebarItemForAdmin(
              label: 'All Customers Report',
              selected: sidebarProvider.selectedReportIndex == 0,
              onTap: () {
                adminPro.refreshCustomerReport();
                sidebarProvider.setSelectedReportIndex(0);
              },
            ),
            // INDEX 1
            ReportSidebarItemForAdmin(
              label: 'Service Agreements Report',
              selected: sidebarProvider.selectedReportIndex == 1,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(1);
                adminPro.setSelectedServiceAgreementFilter("NEW", context);
                adminPro.clearServiceAgreementReports();
                context
                    .read<CustomerCareWebMainProvider>()
                    .selectedProductName
                    .value = null;
                adminPro.fetchInitialServiceAgreements(
                  serviceAgreementType: adminPro.selectedServiceAgreementFilter,
                );
                custCare.getAllProducts('', '');
              },
            ),
            // INDEX 2 - Customer Consumption Report (3 അല്ല!)
            ReportSidebarItemForAdmin(
              label: 'Customer Consumption Report',
              selected: sidebarProvider.selectedReportIndex == 2,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(2);
                adminPro.clearCustomerConsumptionReportModelReports();
                adminPro.fetchInitialCustomerConsumptionReport();
              },
            ),
            // INDEX 3 - Deposit Report (4 അല്ല!)
            ReportSidebarItemForAdmin(
              label: 'Deposit Report',
              selected: sidebarProvider.selectedReportIndex == 3,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(3);
                adminPro.clearDepositReportModelReports();
                adminPro.fetchInitialDepositReport();
              },
            ),
            // INDEX 4 - Daily Sales Report (5 അല്ല!)
            ReportSidebarItemForAdmin(
                label: 'Daily Sales Report',
                selected: sidebarProvider.selectedReportIndex == 4,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(4);
                  adminPro.selectDailySalesReportDate = DateTime.now();
                  adminPro.fetchAllRegionsDeliveriesCount(
                      adminPro.selectDailySalesReportDate!);
                }),
            // INDEX 5 - New Enquiries Report (6 അല്ല!)
            ReportSidebarItemForAdmin(
                label: 'New Enquiries Report',
                selected: sidebarProvider.selectedReportIndex == 5,
                onTap: () {
                  adminPro.refreshNewEnquiryReport();
                  sidebarProvider.setSelectedReportIndex(5);
                }),
            // INDEX 6 - Complaints Report (7 അല്ല!)
            ReportSidebarItemForAdmin(
              label: 'Complaints Report',
              selected: sidebarProvider.selectedReportIndex == 6,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(6);
                adminPro.clearComplaintsReports();
                context
                    .read<CustomerCareWebMainProvider>()
                    .selectedComplaintType
                    .value = null;
                custCare.fetchComplaintTypes();
                adminPro.fetchInitialComplaintReport();
              },
            ),
            // INDEX 7 - Store Report (9 അല്ല!)
            ReportSidebarItemForAdmin(
              label: 'Store Report',
              selected: sidebarProvider.selectedReportIndex == 7,
              onTap: () {
                sidebarProvider.setSelectedReportIndex(7);
                adminPro2.calculateTotalPages();
                adminPro2.calculateTotalPagesInvetry('Inventory In');
                adminPro2.fetchAllStoreTransferReport();
                adminPro2.getInventoryInOutReports("Inventory In");
                adminPro2.fetchSalesExecutives();
                adminPro2.loadRoutesForRegion();
                adminPro2.getAllProductsForCurrentReport();
                adminPro2.fetchRegions();
                adminPro2.fetchProductionUnits();
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Your AlertDialog function
Widget LogoutConfirmationDialog(BuildContext context) {
  return AlertDialog(
    title: Center(
      child: Text(
        'Logout Confirmation',
        style: TextStyle(fontSize: font16, fontWeight: wt600, color: blue3F9D),
      ),
    ),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text_Widget(
          text: 'Are you sure you want to logout?',
          fontSize: font14,
          color: Colors.black,
          fontweight: wt600,
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () {
          Navigator.pop(context); // Use Navigator.pop instead of back(context)
        },
        child: Text_Widget(
          text: 'Cancel',
          fontSize: font14,
          color: Colors.grey,
          fontweight: wt600,
        ),
      ),
      Consumer<LoginProvider>(
        builder: (context4,v,child) {
          return TextButton(
            onPressed: () {
              _handleLogout(context,v);
            },
            child: Text_Widget(
              text: 'Logout',
              fontSize: font14,
              color: Colors.red,
              fontweight: wt600,
            ),
          );
        }
      ),
    ],
  );
}
Future _handleLogout(BuildContext context, LoginProvider adminPro) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();

  adminPro.loginPhoneController.clear();
  adminPro.otpController.clear();
  adminPro.showOtpWidForAdmin = false;
  adminPro.otpLoader = false;

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => LoginScreenAdmin()),
        (route) => false,
  );
}