import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/profile/controller/admin_profile_provider.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBarItem.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Customer App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import '../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/views/LoginScreen/loginScreen.dart';

const localAdminVersion = "19";
const int _adminCouponTabIndex = 6;

class SidebarForAdmin extends StatelessWidget {
  String adminName;
  SidebarForAdmin({
    super.key,
    required this.adminName,
  });

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    final authProvider =
        Provider.of<AuthProviderForAdmin>(context, listen: false);
    final adminProvider = Provider.of<AdminProvider>(context);
    final adminWebProvider =
        Provider.of<AdminWebProvider>(context, listen: false);
    bool _isTapped = false;
    return Container(
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3), // changes position of shadow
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
                Column(
                  children: [
                   Consumer<AdminProfileProvider>(
                        builder: (context, profileProvider, child) {
                          final profile = profileProvider.profileModel;
                          final displayName =
                              (profile != null && profile.displayName.isNotEmpty)
                                  ? profile.displayName
                                  : (adminName.isNotEmpty ? adminName : 'Admin');
                          final designation =
                              (profile != null && profile.designation.isNotEmpty)
                                  ? profile.designation
                                  : 'Admin';
                          final imageStr = profile?.imageStr ?? '';
                          String finalUrl = imageStr;
                          if (finalUrl.contains('cors-anywhere-master-wyynhb4exq-uc.a.run.app/')) {
                            finalUrl = finalUrl.replaceAll(
                              'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/',
                              '',
                            );
                          }

                          return InkWell(
                            onTap: () {
                              sidebarProvider.setSelectedIndex(30);
                            },
                            child: Container(
                              width: 250,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: sidebarProvider.selectedIndex == 30
                                    ? blueF3FF
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                border: sidebarProvider.selectedIndex == 30
                                    ? Border.all(color: blue3F9D.withOpacity(0.4))
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundColor: Colors.white,
                                    child: ClipOval(
                                      child: (finalUrl.isNotEmpty &&
                                              finalUrl.startsWith('http'))
                                          ? Image.network(
                                              finalUrl,
                                              width: 40,
                                              height: 40,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error,
                                                      stackTrace) =>
                                                  Image.asset(
                                                'assets/person.png',
                                                width: 40,
                                                height: 40,
                                                fit: BoxFit.cover,
                                              ),
                                            )
                                          : Image.asset(
                                              'assets/person.png',
                                              width: 40,
                                              height: 40,
                                              fit: BoxFit.cover,
                                            ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: displayName,
                                        fontSize: font14,
                                        color: blue3F9D,
                                        fontweight: wt600,
                                      ),
                                      Text_Widget(
                                        text: designation,
                                        fontSize: font14,
                                        color: grey5454,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    FutureBuilder<DataSnapshot>(
                      future: FirebaseDatabase.instance
                          .ref()
                          .child("0")
                          .child("ADMIN_VERSION")
                          .get(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done &&
                            snapshot.hasData &&
                            snapshot.data!.value != null) {
                          final serverVersion = snapshot.data!.value.toString();

                          if (serverVersion != localAdminVersion) {
                            return PulsingUpdateBadge(
                              currentVersion: localAdminVersion,
                              latestVersion: serverVersion,
                            );
                          }
                        }

                        return Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: blueF3FF.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: blue3F9D.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Text_Widget(
                            text: "Version: $localAdminVersion",
                            fontSize: font9,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
            sizedBoxHT25,
            if (adminProvider.canView('new_enquiry'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/newEnquiry.png",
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
            if (adminProvider.canView('phone_order'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/phoneOrder.png",
                label: 'Task',
                selected: sidebarProvider.selectedIndex == 1,
                onTap: () {
                  sidebarProvider.setSelectedIndex(1);
                  adminProvider.refresh(context);
                },
              ),
            if (adminProvider.canView('same_customer'))
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('SAME_CUSTOMERS')
                    .where('IS_NEW', whereIn: [true, 'TRUE', 'true'])
                    .limit(1)
                    .snapshots(),
                builder: (context, snapshot) {
                  final bool hasNew =
                      snapshot.hasData && snapshot.data!.docs.isNotEmpty;
                  return SidebarItemForAdmin(
                    unselectedicon: "assets/web/adminImages/same_customer.png",
                    label: 'Same Customer',
                    selected: sidebarProvider.selectedIndex == 2,
                    showNewTag: hasNew,
                    onTap: () async {
                      sidebarProvider.setSelectedIndex(2);
                      adminProvider.sameCusRefresh(adminWebProvider);

                      adminProvider.changeClasses("SameCustomer");
                      await adminProvider.fetchRegions();
                      adminProvider.fetchSameCustomersPage(
                        isInitial: true,
                        page: 1,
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
                    },
                  );
                },
              ),
            if (adminProvider.canView('service_request'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/same_customer.png",
                label: 'Service Request',
                selected: sidebarProvider.selectedIndex == 3,
                onTap: () {
                  sidebarProvider.setSelectedIndex(3);
                  adminProvider.sameCusRefresh(adminWebProvider);
                  adminProvider.changeClasses("SameCustomer");
                },
              ),
            if (adminProvider.canView('routes'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/route.png",
                label: 'Routes',
                selected: sidebarProvider.selectedIndex == 4,
                onTap: () async {
                  sidebarProvider.setSelectedIndex(4);
                  sidebarProvider.setRouteSubIndex(0);
                  await adminProvider.clearRoutePagination();
                  adminProvider.fetchAllRegions();
                },
              ),
            if (adminProvider.canView('staffs'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/staff.png",
                label: 'Staffs',
                selected: sidebarProvider.selectedIndex == 5,
                onTap: () {
                  sidebarProvider.setSelectedIndex(5);
                  adminProvider.setSelectedIndex(0);
                  adminProvider.clearStaff();
                  adminProvider.setSelectedStaffRole("All");
                  adminProvider.setSelectedRegion("All");
                },
              ),
            if (adminProvider.canView('coupons'))
              SidebarItemForAdmin(
                unselectedicon: "assets/adminImages/coupon.png",
                label: 'Coupons',
                selected: sidebarProvider.selectedIndex == _adminCouponTabIndex,
                onTap: () {
                  sidebarProvider.setSelectedIndex(_adminCouponTabIndex);
                  sidebarProvider.backToPreviousScreen();
                },
              ),
            if (adminProvider.canView('products'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/products.png",
                label: 'Products',
                selected: sidebarProvider.selectedIndex == 7,
                onTap: () {
                  adminProvider.getAllProducts();
                  adminProvider.backToPreviousPage();
                  sidebarProvider.setSelectedIndex(7);
                },
              ),
            if (adminProvider.canView('manage_notifications'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/Manage.png",
                label: 'Manage Notifications',
                selected: sidebarProvider.selectedIndex == 8,
                onTap: () {
                  adminProvider.getNotification(isInitialLoad: true);
                  sidebarProvider.setSelectedIndex(8);
                },
              ),
            if (adminProvider.canView('customers'))
              SidebarItemForAdmin(
                  unselectedicon: "assets/web/adminImages/f7_person-2.png",
                  label: 'Customers',
                  selected: sidebarProvider.selectedIndex == 9,
                  onTap: () {
                    sidebarProvider.setSelectedIndex(9);
                    adminProvider.showAddCustomer = false;
                    adminProvider.refreshCustomerReport();
                  }
                  ),
            if (adminProvider.canView('reports'))
              SidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                label: 'Reports',
                selected: sidebarProvider.selectedIndex == 10,
                onTap: () {
                  sidebarProvider.setSelectedIndex(10);
                  adminProvider.refreshCustomerReport();
                },
              ),
            if (adminProvider.canView('complaint_category'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/category.png",
                label: 'Complaints Category',
                selected: sidebarProvider.selectedIndex == 11,
                onTap: () {
                  sidebarProvider.setSelectedIndex(11);
                  adminProvider.getComplaintCategory();
                  adminProvider.clearComplaintCategory();
                },
              ),

            if (adminProvider.canView('region'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/addregion.png",
                label: 'Regions',
                selected: sidebarProvider.selectedIndex == 13,
                onTap: () {
                  sidebarProvider.setSelectedIndex(13);
                  adminProvider.getRegionsForAdmin();
                },
              ),
            if (adminProvider.canView('location'))
              SidebarItemForAdmin(
                unselectedicon: "assets/adminImages/locations.png",
                label: 'Locations',
                selected: sidebarProvider.selectedIndex == 14,
                onTap: () {
                  sidebarProvider.setSelectedIndex(14);
                  adminProvider.getRegionsForAddRoute();
                  adminProvider.clearLocationScreen();
                  adminProvider.resetSelection();
                },
              ),
            if (adminProvider.canView('buildings'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/building (3).png",
                label: 'Buildings',
                selected: sidebarProvider.selectedIndex == 15,
                onTap: () {
                  sidebarProvider.setSelectedIndex(15);
                  adminProvider.clearBuildingScreen();
                  adminProvider.getBuildingDetails();
                },
              ),
            if (adminProvider.canView('customer_type'))
              SidebarItemForAdmin(
                unselectedicon: "assets/adminImages/customer.png",
                label: 'Customer Type',
                selected: sidebarProvider.selectedIndex == 16,
                onTap: () {
                  sidebarProvider.setSelectedIndex(16);
                  adminProvider.getCustomerType();
                },
              ),
            if (adminProvider.canView('add_job_role'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/staff.png",
                label: 'Add Job Role',
                selected: sidebarProvider.selectedIndex == 17,
                onTap: () {
                  sidebarProvider.setSelectedIndex(17);
                  adminProvider.getJobRollForAdmin();
                },
              ),
            if (adminProvider.canView('current_supplier'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/currentsupplier.png",
                label: 'Current Suppliers ',
                selected: sidebarProvider.selectedIndex == 18,
                onTap: () {
                  sidebarProvider.setSelectedIndex(18);
                  adminProvider.getSupplierForAdmin();
                },
              ),
            if (adminProvider.canView('update_agreement'))
              SidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                label: 'Update Agreement',
                selected: sidebarProvider.selectedIndex == 19,
                onTap: () {
                  sidebarProvider.setSelectedIndex(19);
                  adminProvider.refreshUpdatedCustomerReport();
                },
              ),
            if (adminProvider.canView('dsr_clearance'))
              SidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                label: 'DSR Clearence',
                selected: sidebarProvider.selectedIndex == 20,
                onTap: () {
                  sidebarProvider.setSelectedIndex(20);
                  adminProvider.selectedDsrStatus = "REQUESTED";
                  adminProvider.clearDsrClearanceFilters();
                  adminProvider.fetchAllRegions();
                  adminProvider.fetchInitialDsrClearance(
                      queryText: adminProvider.dsrClearanceSearchQuery.text,
                      regionQuery: adminProvider.selectedRegionForDSR == "All"
                          ? null
                          : adminProvider.selectedRegionForDSR,
                      statusQuery: adminProvider.selectedDsrStatus,
                      fromDate: adminProvider.fromDate,
                      toDate: adminProvider.toDate,
                      route: adminProvider.selectedRouteNoForDsr);
                },
              ),
            if (adminProvider.canView('sales_clearance'))
              SidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                label: 'Sale Clearance',
                selected: sidebarProvider.selectedIndex == 22,
                onTap: () {
                  sidebarProvider.setSelectedIndex(22);
                },
              ),
            if (adminProvider.canView('bulk_change'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/bulkChangeImage.png",
                label: 'Bulk Change',
                selected: sidebarProvider.selectedIndex == 21,
                onTap: () {
                  sidebarProvider.setSelectedIndex(21);
                  adminProvider.fetchAllRegions();
                  adminProvider.fetchBulkChangeReport('All');
                },
              ),
            if (adminProvider.canView('compositions'))
              SidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/currentsupplier.png",
                label: 'Compositions',
                selected: sidebarProvider.selectedIndex == 23,
                onTap: () {
                  sidebarProvider.setSelectedIndex(23);
                  adminProvider.fetchCompositions();
                },
              ),
            if (adminProvider.canView('price_request'))
              SidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                label: 'Price Requests',
                selected: sidebarProvider.selectedIndex == 24,
                onTap: () {
                  sidebarProvider.setSelectedIndex(24);
                },
              ),
            if (adminProvider.canView('sale_adding_portal'))
              SidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                label: 'Sale Adding Portal',
                selected: sidebarProvider.selectedIndex == 25,
                onTap: () {
                  sidebarProvider.setSelectedIndex(25);
                },
              ),
            // SidebarItemForAdmin(
            //   unselectedicon:
            //       "assets/web/adminImages/log-out (1).png", // Add a logout icon to your assets
            //   label: 'Logout',
            //   selected: false, // Adjust index as needed
            //   onTap: () {
            //     authProvider.otpController.clear();
            //     if (!_isTapped) {
            //       _isTapped = true;
            //       print("dsddd");
            //       showDialog(
            //         context: context,
            //         builder: (BuildContext context) {
            //           return LogoutConfirmationDialog(context);
            //         },
            //       ).then((_) => _isTapped = false);
            //     }
            //   },
            // ),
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
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

    final adminProvider = Provider.of<AdminProvider>(context);
    final adminWebProvider =
        Provider.of<AdminWebProvider>(context, listen: false);

    return Container(
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            sizedBoxHT10,
            const Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage('assets/person.png'),
                ),
              ],
            ),
            sizedBoxHT25,
            if (adminProvider.canView('new_enquiry'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/newEnquiry.png",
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
            if (adminProvider.canView('phone_order'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/phoneOrder.png",
                selected: sidebarProvider.selectedIndex == 1,
                onTap: () {
                  sidebarProvider.setSelectedIndex(1);
                  adminProvider.refresh(context);
                },
              ),
            if (adminProvider.canView('same_customer'))
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('SAME_CUSTOMERS')
                    .where('IS_NEW', whereIn: [true, 'TRUE', 'true'])
                    .limit(1)
                    .snapshots(),
                builder: (context, snapshot) {
                  final bool hasNew =
                      snapshot.hasData && snapshot.data!.docs.isNotEmpty;
                  return IconSidebarItemForAdmin(
                    unselectedicon: "assets/web/adminImages/same_customer.png",
                    selected: sidebarProvider.selectedIndex == 2,
                    showNewTag: hasNew,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(2);
                      adminProvider.sameCusRefresh(adminWebProvider);
                      adminProvider.changeClasses("SameCustomer");
                    },
                  );
                },
              ),
            if (adminProvider.canView('service_request'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/same_customer.png",
                selected: sidebarProvider.selectedIndex == 3,
                onTap: () {
                  sidebarProvider.setSelectedIndex(3);
                  adminProvider.sameCusRefresh(adminWebProvider);
                  adminProvider.fetchRegions();
                  adminProvider.changeClasses("SameCustomer");
                },
              ),
            if (adminProvider.canView('routes'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/route.png",
                selected: sidebarProvider.selectedIndex == 4,
                onTap: () {
                  sidebarProvider.setSelectedIndex(4);
                  adminProvider.fetchAllRegions();
                },
              ),
            if (adminProvider.canView('staffs'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/staff.png",
                selected: sidebarProvider.selectedIndex == 5,
                onTap: () {
                  sidebarProvider.setSelectedIndex(5);
                  adminProvider.setSelectedIndex(0);
                  adminProvider.fetchAllRegions();
                  adminProvider.fetchStaffDetails();
                  adminProvider.setSelectedStaffRole("All");
                },
              ),
            if (adminProvider.canView('coupons'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/adminImages/coupon.png",
                selected: sidebarProvider.selectedIndex == _adminCouponTabIndex,
                onTap: () =>
                    sidebarProvider.setSelectedIndex(_adminCouponTabIndex),
              ),
            if (adminProvider.canView('products'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/products.png",
                selected: sidebarProvider.selectedIndex == 7,
                onTap: () => sidebarProvider.setSelectedIndex(7),
              ),
            if (adminProvider.canView('manage_notifications'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/Manage.png",
                selected: sidebarProvider.selectedIndex == 8,
                onTap: () => sidebarProvider.setSelectedIndex(8),
              ),
            if (adminProvider.canView('customers'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/f7_person-2.png",
                selected: sidebarProvider.selectedIndex == 9,
                onTap: () => sidebarProvider.setSelectedIndex(9),
              ),
            if (adminProvider.canView('reports'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                selected: sidebarProvider.selectedIndex == 10,
                onTap: () => sidebarProvider.setSelectedIndex(10),
              ),
            if (adminProvider.canView('complaint_category'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/category.png",
                selected: sidebarProvider.selectedIndex == 11,
                onTap: () {
                  sidebarProvider.setSelectedIndex(11);
                  adminProvider.getComplaintCategory();
                },
              ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/web/adminImages/newEnquiry.png",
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
              unselectedicon: "assets/web/adminImages/phoneOrder.png",
              selected: sidebarProvider.selectedIndex == 1,
              onTap: () {
                sidebarProvider.setSelectedIndex(1);
                adminProvider.refresh(context);
              },
            ),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('SAME_CUSTOMERS')
                  .where('IS_NEW', whereIn: [true, 'TRUE', 'true'])
                  .limit(1)
                  .snapshots(),
              builder: (context, snapshot) {
                final bool hasNew =
                    snapshot.hasData && snapshot.data!.docs.isNotEmpty;
                return IconSidebarItemForAdmin(
                  unselectedicon: "assets/web/adminImages/same_customer.png",
                  selected: sidebarProvider.selectedIndex == 2,
                  showNewTag: hasNew,
                  onTap: () {
                    sidebarProvider.setSelectedIndex(2);
                    adminProvider.sameCusRefresh(adminWebProvider);
                    adminProvider.changeClasses("SameCustomer");
                  },
                );
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/web/adminImages/same_customer.png",
              selected: sidebarProvider.selectedIndex == 3,
              onTap: () {
                sidebarProvider.setSelectedIndex(3);
                adminProvider.sameCusRefresh(adminWebProvider);
                adminProvider.fetchRegions();
                adminProvider.changeClasses("SameCustomer");
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/web/adminImages/route.png",
              selected: sidebarProvider.selectedIndex == 4,
              onTap: () {
                sidebarProvider.setSelectedIndex(4);
                adminProvider.fetchAllRegions();

              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/web/adminImages/staff.png",
              selected: sidebarProvider.selectedIndex == 5,
              onTap: () {
                sidebarProvider.setSelectedIndex(5);
                adminProvider.setSelectedIndex(0);
                adminProvider.fetchAllRegions();
                adminProvider.fetchStaffDetails();
                adminProvider.setSelectedStaffRole("All");
              },
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/coupon.png",
              selected: sidebarProvider.selectedIndex == _adminCouponTabIndex,
              onTap: () =>
                  sidebarProvider.setSelectedIndex(_adminCouponTabIndex),
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/web/adminImages/products.png",
              selected: sidebarProvider.selectedIndex == 7,
              onTap: () => sidebarProvider.setSelectedIndex(7),
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/web/adminImages/Manage.png",
              selected: sidebarProvider.selectedIndex == 8,
              onTap: () => sidebarProvider.setSelectedIndex(8),
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/web/adminImages/f7_person-2.png",
              selected: sidebarProvider.selectedIndex == 9,
              onTap: () => sidebarProvider.setSelectedIndex(9),
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/adminImages/report.png",
              selected: sidebarProvider.selectedIndex == 10,
              onTap: () => sidebarProvider.setSelectedIndex(10),
            ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/web/adminImages/category.png",
              selected: sidebarProvider.selectedIndex == 11,
              onTap: () {
                sidebarProvider.setSelectedIndex(11);
                adminProvider.getComplaintCategory();
              },
            ),

            if (adminProvider.canView('region'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/addregion.png",
                selected: sidebarProvider.selectedIndex == 13,
                onTap: () {
                  sidebarProvider.setSelectedIndex(13);
                  adminProvider.getRegionsForAdmin();
                },
              ),
            if (adminProvider.canView('location'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/adminImages/locations.png",
                selected: sidebarProvider.selectedIndex == 14,
                onTap: () {
                  sidebarProvider.setSelectedIndex(14);
                  adminProvider.getRegionsForAddRoute();
                  // adminProvider.getLocationsForAdmin();
              },
            ),
            if (adminProvider.canView('buildings'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/building (3).png",
                selected: sidebarProvider.selectedIndex == 15,
                onTap: () {
                  sidebarProvider.setSelectedIndex(15);
                  adminProvider.clearBuildingScreen();
                  // adminProvider.getBuildingDetails();
              },
            ),
            if (adminProvider.canView('customer_type'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/adminImages/customer.png",
                selected: sidebarProvider.selectedIndex == 16,
                onTap: () {
                  sidebarProvider.setSelectedIndex(16);
                  adminProvider.getCustomerType();
                },
              ),
            if (adminProvider.canView('add_job_role'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/staff.png",
                selected: sidebarProvider.selectedIndex == 17,
                onTap: () {
                  sidebarProvider.setSelectedIndex(17);
                  adminProvider.getJobRollForAdmin();
                },
              ),
            if (adminProvider.canView('current_supplier'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/currentsupplier.png",
                selected: sidebarProvider.selectedIndex == 18,
                onTap: () {
                  sidebarProvider.setSelectedIndex(18);
                  adminProvider.getSupplierForAdmin();
                },
              ),
            if (adminProvider.canView('update_agreement'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                selected: sidebarProvider.selectedIndex == 19,
                onTap: () {
                  sidebarProvider.setSelectedIndex(19);
                  adminProvider.refreshUpdatedCustomerReport();
                },
              ),
            if (adminProvider.canView('dsr_clearance'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                selected: sidebarProvider.selectedIndex == 20,
                onTap: () {
                  sidebarProvider.setSelectedIndex(20);
                },
              ),
            if (adminProvider.canView('bulk_change'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/bulkChangeImage.png",
                selected: sidebarProvider.selectedIndex == 21,
                onTap: () {
                  sidebarProvider.setSelectedIndex(21);
                  adminProvider.fetchAllRegions();
                },
              ),
            if (adminProvider.canView('compositions'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/web/adminImages/currentsupplier.png",
                selected: sidebarProvider.selectedIndex == 23,
                onTap: () {
                  sidebarProvider.setSelectedIndex(23);
                  adminProvider.fetchCompositions();
                },
              ),
            if (adminProvider.canView('price_request'))
              IconSidebarItemForAdmin(
                unselectedicon: "assets/adminImages/report.png",
                selected: sidebarProvider.selectedIndex == 24,
                onTap: () {
                  sidebarProvider.setSelectedIndex(24);
                },
              ),
            IconSidebarItemForAdmin(
              unselectedicon: "assets/web/adminImages/log-out (1).png",
              selected: false,
              onTap: () {
                final authProvider =
                    Provider.of<AuthProviderForAdmin>(context, listen: false);
                authProvider.otpController.clear();
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return LogoutConfirmationDialog(context);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ReportSidebarForAdmin extends StatelessWidget {
  final String userRole;
  final String? branchRegion;
  const ReportSidebarForAdmin({
    Key? key,
    required this.userRole,
    this.branchRegion,
  }) : super(key: key);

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
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3), // changes position of shadow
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
                                'assets/web/arrow-left-double.png',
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
            if (userRole != 'admin' ||
                adminPro.canViewReport('all_customers_report'))
              ReportSidebarItemForAdmin(
                label: 'All Customers Report',
                selected: sidebarProvider.selectedReportIndex == 0,
                onTap: () {
                  adminPro.refreshCustomerReport();
                  sidebarProvider.setSelectedReportIndex(0);
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('existing_customers_report'))
              ReportSidebarItemForAdmin(
                label: 'Existing Customers Report',
                selected: sidebarProvider.selectedReportIndex == 1,
                onTap: () {
                  adminPro.refreshCustomerReport();
                  sidebarProvider.setSelectedReportIndex(1);
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('service_agreements_report'))
              ReportSidebarItemForAdmin(
                label: 'Service Agreements Report',
                selected: sidebarProvider.selectedReportIndex == 2,
                onTap: () async {
                  sidebarProvider.setSelectedReportIndex(2);

                  adminPro.setSelectedServiceAgreementFilter("NEW", context);
                  adminPro.clearServiceAgreementReports();

                  context
                      .read<CustomerCareWebMainProvider>()
                      .selectedProductName
                      .value = null;

                  final now = DateTime.now();

                  String? effRegion = branchRegion;
                  if ((effRegion == null || effRegion.isEmpty) &&
                      userRole == 'Branch Manager') {
                    final prefs = await SharedPreferences.getInstance();
                    effRegion = prefs.getString('region');
                  }
                  if (effRegion != null && effRegion.isNotEmpty) {
                    adminPro.selectedRegionForCustomerReport = effRegion;
                  }

                  adminPro.fetchServiceAgreementsFromBigQuery(
                    serviceAgreementType: adminPro.selectedServiceAgreementFilter,
                    regionQuery: (effRegion != null && effRegion.isNotEmpty)
                        ? effRegion
                        : null,
                    fromDate: DateTime(
                      now.year,
                      now.month,
                      now.day,
                    ),
                    toDate: DateTime(
                      now.year,
                      now.month,
                      now.day,
                      23,
                      59,
                      59,
                      999,
                    ),
                  );

                  custCare.getAllProducts('', '');
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('company_adjustment_report'))
              ReportSidebarItemForAdmin(
                label: 'Company Adjustment Report',
                selected: sidebarProvider.selectedReportIndex == 3,
              onTap: () {sidebarProvider.setSelectedReportIndex(3);
                  reportsPro.refreshMissingAdjustmentReport(adminPro);
                },
              ),
                    // ReportSidebarItemForAdmin(
            //   label: 'Customer Consumption Report',
            //   selected: sidebarProvider.selectedReportIndex == 4,
            //   onTap: () {
            //     sidebarProvider.setSelectedReportIndex(4);
            //     adminPro.clearCustomerConsumptionReportModelReports();
            //     adminPro.fetchInitialCustomerConsumptionReport();
            //     // adminPro.updateProductCategoriesForAllBills();
            //   },
            // ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('customer_consumption_report'))
              ReportSidebarItemForAdmin(
                label: 'Customer Consumption Report',
                selected: sidebarProvider.selectedReportIndex == 4,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(4);
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('deposit_report'))
              ReportSidebarItemForAdmin(
                label: 'Deposit Report',
                selected: sidebarProvider.selectedReportIndex == 5,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(5);
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('shifted_customers_report'))
              ReportSidebarItemForAdmin(
                label: 'Shifted Customers Report',
                selected: sidebarProvider.selectedReportIndex == 6,
                onTap: () {
                  adminPro.refreshShiftedCustomerReport();
                  sidebarProvider.setSelectedReportIndex(6);
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('daily_sales_report'))
              ReportSidebarItemForAdmin(
                  label: 'Daily Sales Report',
                  selected: sidebarProvider.selectedReportIndex == 7,
                  onTap: () {
                    sidebarProvider.setSelectedReportIndex(7);
                    adminPro.selectDailySalesReportDate = DateTime.now();
                    adminPro.fetchAllRegionsDeliveriesCount(
                        adminPro.selectDailySalesReportDate!);
                  }),
            if (userRole != 'admin' ||
                adminPro.canViewReport('new_enquiries_report'))
              ReportSidebarItemForAdmin(
                  label: 'New Enquiries Report',
                  selected: sidebarProvider.selectedReportIndex == 8,
                  onTap: () {
                    adminPro.refreshNewEnquiryReport();
                    sidebarProvider.setSelectedReportIndex(8);
                  }),
                      // ReportSidebarItemForAdmin(
            //   label: 'New Refferals Report',
            //   selected: sidebarProvider.selectedReportIndex == 8,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(8),
            // ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('service_report'))
              ReportSidebarItemForAdmin(
                label: 'Service Report',
                selected: sidebarProvider.selectedReportIndex == 9,
                onTap: () {
                  adminPro.clearServiceRequestReports();
                  sidebarProvider.setSelectedReportIndex(9);
                  adminPro.fetchComplaintTypes();
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('complaints_report'))
              ReportSidebarItemForAdmin(
                label: 'Complaints Report',
                selected: sidebarProvider.selectedReportIndex == 10,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(10);
                  adminPro.clearComplaintsReports();
                  context
                      .read<CustomerCareWebMainProvider>()
                      .selectedComplaintType
                      .value = null;
                  custCare.fetchComplaintTypes();
                  adminPro.fetchInitialComplaintReport();
                },
              ),  // ReportSidebarItemForAdmin(
            //   label: 'Accessories Tracking Report',
            //   selected: sidebarProvider.selectedReportIndex == 11,
            //   onTap: () => sidebarProvider.setSelectedReportIndex(11),
            // ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('coupon_customers_report'))
              ReportSidebarItemForAdmin(
                  label: 'Coupon Customers Report',
                  selected: sidebarProvider.selectedReportIndex == 11,
                  onTap: () {
                    sidebarProvider.setSelectedReportIndex(11);
                    reportsPro.refreshCouponCustomerReport(adminPro);
                  }),
            if (userRole != 'admin' ||
                adminPro.canViewReport('coupon_redemption_report'))
              ReportSidebarItemForAdmin(
                  label: 'Coupon Redemption Report',
                  selected: sidebarProvider.selectedReportIndex == 12,
                  onTap: () {
                    sidebarProvider.setSelectedReportIndex(12);
                    adminPro.refreshCouponRedemptionReport(reportsPro);
                  }),
            if (userRole != 'admin' ||
                adminPro.canViewReport('coupon_issue_report'))
              ReportSidebarItemForAdmin(
                  label: 'Coupon Issue Report',
                  selected: sidebarProvider.selectedReportIndex == 13,
                  onTap: () {
                    sidebarProvider.setSelectedReportIndex(13);
                    adminPro.refreshCouponIssueReport();
                  }),
            if (userRole != 'admin' ||
                adminPro.canViewReport('dsr_clearance_report'))
              ReportSidebarItemForAdmin(
                  label: 'DSR Clearance Report',
                  selected: sidebarProvider.selectedReportIndex == 14,
                  onTap: () {
                    sidebarProvider.setSelectedReportIndex(14);
                    reportsPro.clearDsrClearanceFilters(adminPro);
                  }),
            if (userRole != 'admin' ||
                adminPro.canViewReport('store_report'))
              ReportSidebarItemForAdmin(
                label: 'Store Report',
                selected: sidebarProvider.selectedReportIndex == 15,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(15);
                  adminPro2.calculateTotalPages();

                  adminPro2.calculateTotalPagesInvetry('Inventory In');
                  adminPro2.fetchAllStoreTransferReport();
                  adminPro2.getInventoryInOutReports("Inventory In");
                  adminPro2.fetchSalesExecutives();
                  adminPro2.loadRoutesForRegion();
                  adminPro2.getAllProductsForCurrentReport();
                  adminPro2.fetchRegions();
                  adminPro2.fetchProductionUnits();
                // sidebarProvider.setSelectedIndex(3);
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('lost_adjustment_report'))
              ReportSidebarItemForAdmin(
                label: 'Lost Adjustment Report',
                selected: sidebarProvider.selectedReportIndex == 16,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(16);
                  reportsPro.refreshLostAdjustmentReport(adminPro);

                // sidebarProvider.setSelectedIndex(3);
                },
              ),
            if (userRole == 'Branch Manager') ...[
              ReportSidebarItemForAdmin(
                label: 'Price Request Report',
                selected: sidebarProvider.selectedReportIndex == 17,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(17);
                  context
                      .read<BranchManagerProvider>()
                      .refreshPriceRequestReport();
                },
              ),
              ReportSidebarItemForAdmin(
                label: 'FOC Request Report',
                selected: sidebarProvider.selectedReportIndex == 18,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(18);
                  context
                      .read<BranchManagerProvider>()
                      .refreshFOCReport();
                },
              ),
            ] else if (userRole == 'General Manager') ...[
              ReportSidebarItemForAdmin(
                label: 'Price Request Report',
                selected: sidebarProvider.selectedReportIndex == 17,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(17);
                  context.read<GeneralProvider>().clearGMPriceRequestFilters();
                },
              ),
              ReportSidebarItemForAdmin(
                label: 'FOC Request Report',
                selected: sidebarProvider.selectedReportIndex == 18,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(18);
                  context.read<GeneralProvider>().fetchGMFOCReport();
                },
              ),
            ] else ...[
              // Admin report section
              if (adminPro.canViewReport('price_request_report'))
                ReportSidebarItemForAdmin(
                  label: 'Price Request Report',
                  selected: sidebarProvider.selectedReportIndex == 17,
                  onTap: () {
                    sidebarProvider.setSelectedReportIndex(17);
                  },
                ),
              if (adminPro.canViewReport('foc_request_report'))
                ReportSidebarItemForAdmin(
                  label: 'FOC Request Report',
                  selected: sidebarProvider.selectedReportIndex == 18,
                  onTap: () {
                    sidebarProvider.setSelectedReportIndex(18);
                  },
                ),
            ],
            if (userRole != 'admin' ||
                adminPro.canViewReport('cancelled_dsr_report'))
              ReportSidebarItemForAdmin(
                label: 'Cancelled DSR Report',
                selected: sidebarProvider.selectedReportIndex == 19,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(19);
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('performance_report'))
              ReportSidebarItemForAdmin(
                label: 'Performance Report',
                selected: sidebarProvider.selectedReportIndex == 20,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(20);
                },
              ),
            if (userRole != 'admin' ||
                adminPro.canViewReport('re_active_report'))
              ReportSidebarItemForAdmin(
                label: 'Re-Active Report',
                selected: sidebarProvider.selectedReportIndex == 21,
                onTap: () {
                  sidebarProvider.setSelectedReportIndex(21);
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
      Consumer<LoginProvider>(builder: (context4, v, child) {
        return TextButton(
          onPressed: () {
            _handleLogout(context, v);
          },
          child: Text_Widget(
            text: 'Logout',
            fontSize: font14,
            color: Colors.red,
            fontweight: wt600,
          ),
        );
      }),
    ],
  );
}

Future _handleLogout(BuildContext context, LoginProvider adminPro) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();

  // Mark all providers as logged out to stop fetch operations
  final adminProvider = Provider.of<AdminProvider>(context, listen: false);
  final adminWebProvider =
      Provider.of<AdminWebProvider>(context, listen: false);
  final adminProviderTwo =
      Provider.of<AdminProviderTwo>(context, listen: false);

  adminProvider.markAsLoggedOut();
  adminWebProvider.markAsLoggedOut();
  adminProviderTwo.markAsLoggedOut();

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