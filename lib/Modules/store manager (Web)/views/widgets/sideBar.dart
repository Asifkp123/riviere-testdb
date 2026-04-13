import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/authProviderForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/LoginScreen/loginScreenForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/widgets/sideBarItem.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../Controllers/StoreManagerNotificationController.dart';
import '../../Controllers/store_manager_web_controller.dart';

class Sidebar extends StatelessWidget {
  String? regionId;
  Sidebar({super.key, this.regionId});

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForStoreManager>(
        context,
        listen: false);

    return Consumer2<StoreManagerWebProvider, DbProviderForStoreOperator>(
        builder: (context1, value, dbpro, child) {
      return Container(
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
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Image.asset(
                  'assets/rivier_new.png',
                  scale: 4,
                ),
                sizedBoxHT25,
                SidebarItem(
                    unselectedicon: "assets/storeManager/unselectedrout.png",
                    selectedicon: "assets/storeManager/selectedrout.png",
                    label: 'Route',
                    selected: sidebarProvider.selectedIndex == 0,
                    onTap: () {
                      Future.wait([
                        value.getStoreManagerApprovalPendingRoute(),
                        value.getStoreManagerApprovalPendingExecutive(),
                      ]);
                      sidebarProvider.setSelectedIndex(0);
                      sidebarProvider.routeVisible = true;
                    }),
                SidebarItem(
                  unselectedicon:
                      "assets/storeManager/unselectedstocktransfer.png",
                  selectedicon: "assets/storeManager/selectedstocktransfer.png",
                  label: 'Stock Transfer',
                  selected: sidebarProvider.selectedIndex == 1,
                  onTap: () {
                    print(' clicked transfer details.....');
                    value.getPendingTransfer();
                    value.getRegion();
                    sidebarProvider.setSelectedIndex(1);
                    sidebarProvider.routeVisible = false;
                  },
                ),
                SidebarItem(
                    unselectedicon:
                        "assets/storeManager/unselectedinventorytransfer.png",
                    selectedicon:
                        "assets/storeManager/selectedinventorytransfer.png",
                    label: 'Inventory Transfer',
                    selected: sidebarProvider.selectedIndex == 2,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(2);
                      Future.wait([
                        value.fetchRegionCoupons(),
                        value.getWarehousePending(),
                        value.getWarehouseApproved(),
                        value.fetchVendors(),
                      ]);
                    }),
                SidebarItem(
                    unselectedicon:
                        "assets/storeManager/unselectedinventoryreport.png",
                    selectedicon:
                        "assets/storeManager/selectedinventoryreport.png",
                    label: 'Transfer Report',
                    selected: sidebarProvider.selectedIndex == 3,
                    onTap: () {
                      Future.wait([
                        value.calculateTotalPages(),
                        value.calculateTotalPagesInvetry('Inventory In'),
                        value.fetchAllStoreTransferReport(),
                        value.getInventoryInOutReports("Inventory In"),
                      ]);
                      sidebarProvider.setSelectedIndex(3);
                    }),
                SidebarItem(
                    unselectedicon:
                        "assets/storeManager/unselectedcurrentstatus.png",
                    selectedicon:
                        "assets/storeManager/selectedcurrentstatus.png",
                    label: 'Current Status',
                    selected: sidebarProvider.selectedIndex == 4,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(4);
                      print("clikeddddddddddd");
                      value.fetchCurrentStockStatus();
                    }),
                SidebarItem(
                    unselectedicon:
                        "assets/storeManager/unselectedstoreoperator.png",
                    selectedicon:
                        "assets/storeManager/selectedstoreoperator.png",
                    label: 'Vendors',
                    selected: sidebarProvider.selectedIndex == 5,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(5);
                      value.fetchVendors();
                    }),
                SidebarItem(
                    unselectedicon:
                        "assets/storeManager/unselectedstoreoperator.png",
                    selectedicon:
                        "assets/storeManager/selectedstoreoperator.png",
                    label: 'Store Operator',
                    selected: sidebarProvider.selectedIndex == 6,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(6);
                    }),
                SidebarItem(
                    unselectedicon: "assets/storeManager/deliveryOrder.png",
                    iconSize: 40,
                    selectedicon: "assets/storeManager/vector.png",
                    label: 'Delivery Order',
                    selected: sidebarProvider.selectedIndex == 7,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(7);
                      value.clearRouteFilters();
                    }),
                SidebarItem(
                    showTrailsIcon: true,
                    unselectedicon: "assets/storeManager/notification-02.png",
                    iconSize: 40,
                    selectedicon: "assets/storeManager/notification-01.png",
                    label: 'Notifications',
                    selected: sidebarProvider.selectedIndex == 8,
                    onTap: () {
                      StoreManagerNotificationProvider
                          storeManagerNotificationProvider =
                          Provider.of<StoreManagerNotificationProvider>(context,
                              listen: false);
                      Future.wait([
                        storeManagerNotificationProvider
                            .fetchAdminNotifications(),
                        storeManagerNotificationProvider
                            .fetchLowStockProducts(),
                        storeManagerNotificationProvider
                            .changeNotificationStatus(),
                      ]);
                      // DateTime today = DateTime.now();
                      sidebarProvider.setSelectedIndex(8);
                      // value.getDeliveryOrder(today);
                    }),
                SidebarItem(
                    unselectedicon: 'assets/dashboardgray.png',
                    selectedicon: 'assets/dashboardgray.png',
                    label: 'Dashboard',
                    iconSize: 20,
                    selected: sidebarProvider.selectedIndex == 9,
                    onTap: () {
                      dbpro.fetchDashboardDataStoreManager(regionId ?? '');
                      sidebarProvider.setSelectedIndex(9);
                      sidebarProvider.routeVisible = false;
                    }),
                SidebarItem(
                  unselectedicon: "assets/couponnew.png",
                  selectedicon: "assets/couponnew.png",
                  label: 'Coupon Transfer',
                  iconSize: 20,
                  selected: sidebarProvider.selectedIndex == 10,
                  onTap: () {
                    sidebarProvider.setSelectedIndex(10);
                    sidebarProvider.routeVisible = false;
                    value.clearCashierSelection();
                    Future.wait([
                      value.fetchCashiersForRegion(),
                      value.fetchRegionCoupons(),
                    ]);
                  },
                ),
                SidebarItem(
                  unselectedicon:
                      "assets/storeManager/unselectedinventoryreport.png",
                  selectedicon:
                      "assets/storeManager/selectedinventoryreport.png",
                  label: 'Damage Report',
                  iconSize: 20,
                  selected: sidebarProvider.selectedIndex == 11,
                  onTap: () {
                    StoreManagerNotificationProvider damageProvider =
                        Provider.of<StoreManagerNotificationProvider>(context,
                            listen: false);
                    damageProvider.initialize();
                    sidebarProvider.setSelectedIndex(11);
                    sidebarProvider.routeVisible = false;
                  },
                ),
                sizedBoxHT20,
                InkWell(
                  onTap: () {
                    showProfileLogoutDialog(context);
                  },
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/person.png'),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FutureBuilder<SharedPreferences>(
                            future: SharedPreferences.getInstance(),
                            builder: (context, snapshot) {
                              return Text_Widget(
                                text: snapshot.data
                                        ?.getString('staffPhoneNumber') ??
                                    '+0000000000',
                                fontSize: font14,
                                color: blue3F9D,
                                fontweight: wt600,
                              );
                            },
                          ),
                          Text_Widget(
                            text: 'Store Manager',
                            fontSize: font14,
                            color: grey5454,
                            fontweight: wt600,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class ProfileDialog extends StatelessWidget {
  final String name;
  final String location;
  final VoidCallback onClose;

  const ProfileDialog({
    Key? key,
    required this.name,
    required this.location,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 200),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 0,
      backgroundColor: Colors.white,
      child: _buildDialogContent(context),
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      width: 300,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close button at top right
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: onClose,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ),

          // Name text
          Text(
            name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 8),

          // Location text

          const SizedBox(height: 24),

          // Logout button
          Consumer<AuthProviderForStoreManager>(
              builder: (context1, value1, child) {
            return SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: () async {
                  // Get all required providers
                  final authProvider = Provider.of<AuthProviderForStoreManager>(
                      context,
                      listen: false);
                  final storeManagerProvider =
                      Provider.of<StoreManagerWebProvider>(context,
                          listen: false);
                  final dashboardProvider =
                      Provider.of<DashboardScreenProviderForStoreManager>(
                          context,
                          listen: false);

                  // Fully reset all auth and app states before navigating to login
                  authProvider.resetState();
                  storeManagerProvider.resetState();
                  dashboardProvider.resetState();

                  _handleLogout(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                    side: const BorderSide(color: Colors.red),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text(
                  'Log Out',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(child: CircularProgressIndicator());
        },
      );

      final storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
      final authProvider =
          Provider.of<AuthProviderForStoreManager>(context, listen: false);

      storeManagerProvider.cancelOngoingOperations();

      authProvider.resetState();

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('staffPhoneNumber');
      await prefs.remove('staffRegionId');
      await prefs.remove('staffRegionName');

      Navigator.of(context).pop();
      Navigator.of(context).pop();
      pushAndRemoveUntil(const LoginScreenForStoreManager(), context);
    } catch (e) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error logging out: ${e.toString()}')),
      );
    }
  }
}

// Add this reset method to your AuthProviderForStoreManager class
// in authProviderForStoreManager.dart:

/*
void reset() {
  mobileController.clear();
  otpController.clear();
  _mobileNumber = '';
  _otp = '';
  isOtpSent = false;
  isLoading = false;
  _timer?.cancel();
  _timer = null;
  _timerSeconds = 0;
  canResendOtp = false;
  notifyListeners();
}
*/

// Example of how to show the dialog
void showProfileLogoutDialog(BuildContext context) {
  final storeManagerProvider =
      Provider.of<StoreManagerWebProvider>(context, listen: false);
  final staffDetails = storeManagerProvider.currentStaffDetails;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return ProfileDialog(
        name: staffDetails?.staffName ?? 'User',
        location: staffDetails?.staffRegion ?? 'Unknown Location',
        onClose: () {
          Navigator.of(context).pop();
        },
      );
    },
  );
}
