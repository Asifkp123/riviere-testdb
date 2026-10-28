import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/authProviderForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/LoginScreen/loginScreenForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/profile/controller/profile_provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/profile/views/profile_screen.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/widgets/sideBarItem.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../Controllers/StoreManagerNotificationController.dart';
import '../../Controllers/store_manager_web_controller.dart';

const String localStoreManagerVersion = "6";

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
      final effectiveRegion = (regionId != null && regionId!.isNotEmpty)
          ? regionId
          : value.currentStaffDetails?.staffRegionId;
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
                sizedBoxHT10,
                FutureBuilder<DataSnapshot>(
                  future: FirebaseDatabase.instance
                      .ref()
                      .child("0")
                      .child("STORE_MANAGER_VERSION")
                      .get(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.done &&
                        snapshot.hasData &&
                        snapshot.data!.value != null) {
                      final serverVersion = snapshot.data!.value.toString();

                      if (serverVersion != localStoreManagerVersion) {
                        return PulsingUpdateBadge(
                          currentVersion: localStoreManagerVersion,
                          latestVersion: serverVersion,
                        );
                      }
                    }

                    return Container(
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
                        text: "Version: $localStoreManagerVersion",
                        fontSize: font9,
                        fontweight: wt700,
                        color: blue3F9D,
                      ),
                    );
                  },
                ),
                sizedBoxHT25,
                SidebarItem(
                    unselectedicon:
                        "assets/web/storeManager/unselectedrout.png",
                    selectedicon: "assets/web/storeManager/selectedrout.png",
                    label: 'Route',
                    selected: sidebarProvider.selectedIndex == 0,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(0);
                      sidebarProvider.routeVisible = true;
                      // Load data asynchronously to prevent blocking
                      Future.microtask(() async {
                        print("🚀 Route tab clicked - Starting data fetch...");
                        print(regionId);

                        // First fetch sales executives (required for route operations)
                        print("👥 Fetching sales executives first...");
                        await value.fetchSalesExecutives();

                        // Then fetch route data
                        print("📋 Loading pending routes...");
                        await value.getStoreManagerApprovalPendingRoute(
                            regionId: effectiveRegion);

                        print("👤 Loading pending executives...");
                        await value.getStoreManagerApprovalPendingExecutive(
                            regionId: effectiveRegion);
                        await value.fetchDailyClosingCounts();
                        print("✅ Route tab data loading completed");
                      });
                    }),
                SidebarItem(
                  unselectedicon:
                      "assets/web/storeManager/unselectedstocktransfer.png",
                  selectedicon:
                      "assets/web/storeManager/selectedstocktransfer.png",
                  label: 'Stock Transfer',
                  selected: sidebarProvider.selectedIndex == 1,
                  onTap: () {
                    print(' clicked transfer details.....');
                    sidebarProvider.setSelectedIndex(1);
                    sidebarProvider.routeVisible = false;
                    // Load data asynchronously to prevent blocking
                    Future.microtask(() async {
                      await Future.wait([
                        value.getPendingTransfer(),
                        value.getRegion(),
                      ]);
                    });
                  },
                ),
                SidebarItem(
                    unselectedicon:
                        "assets/web/storeManager/unselectedinventorytransfer.png",
                    selectedicon:
                        "assets/web/storeManager/selectedinventorytransfer.png",
                    label: 'Inventory Transfer',
                    selected: sidebarProvider.selectedIndex == 2,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(2);
                      // Load data asynchronously to prevent blocking
                      Future.microtask(() async {
                        await Future.wait([
                          value.fetchRegionCoupons(),
                          value.getWarehousePending(),
                          value.getWarehouseApproved(),
                          value.fetchVendors(),
                        ]);
                      });
                    }),
                SidebarItem(
                    unselectedicon:
                        "assets/web/storeManager/unselectedinventoryreport.png",
                    selectedicon:
                        "assets/web/storeManager/selectedinventoryreport.png",
                    label: 'Transfer Report',
                    selected: sidebarProvider.selectedIndex == 3,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(3);
                      // Load data asynchronously to prevent blocking
                      Future.microtask(() async {
                        await Future.wait([
                          // value.calculateTotalPages(),
                          value.calculateTotalPagesInventory('Inventory In'),
                          value.fetchAllStoreTransferReport(),
                          value.getInventoryInOutReports("Inventory In",
                              page: 1, isInitial: true),
                        ]);
                      });
                    }),
                SidebarItem(
                    unselectedicon:
                        "assets/web/storeManager/unselectedcurrentstatus.png",
                    selectedicon:
                        "assets/web/storeManager/selectedcurrentstatus.png",
                    label: 'Current Status',
                    selected: sidebarProvider.selectedIndex == 4,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(4);
                      print("clikeddddddddddd");
                      // Load data asynchronously to prevent blocking
                      Future.microtask(() => value.fetchCurrentStockStatus());
                    }),
                SidebarItem(
                    unselectedicon:
                        "assets/web/storeManager/unselectedstoreoperator.png",
                    selectedicon:
                        "assets/web/storeManager/selectedstoreoperator.png",
                    label: 'Vendors',
                    selected: sidebarProvider.selectedIndex == 5,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(5);
                      // Load data asynchronously to prevent blocking
                      Future.microtask(() => value.fetchVendors());
                    }),
                SidebarItem(
                    unselectedicon:
                        "assets/web/storeManager/unselectedstoreoperator.png",
                    selectedicon:
                        "assets/web/storeManager/selectedstoreoperator.png",
                    label: 'Store Operator',
                    selected: sidebarProvider.selectedIndex == 6,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(6);
                    }),
                SidebarItem(
                    unselectedicon: "assets/web/storeManager/deliveryOrder.png",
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
                    unselectedicon:
                        "assets/web/storeManager/notification-02.png",
                    iconSize: 40,
                    selectedicon: "assets/web/storeManager/notification-01.png",
                    label: 'Notifications',
                    selected: sidebarProvider.selectedIndex == 8,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(8);
                      // Load data asynchronously to prevent blocking
                      Future.microtask(() async {
                        StoreManagerNotificationProvider
                            storeManagerNotificationProvider =
                            Provider.of<StoreManagerNotificationProvider>(
                                context,
                                listen: false);
                        await Future.wait([
                          storeManagerNotificationProvider
                              .fetchAdminNotifications(),
                          storeManagerNotificationProvider
                              .fetchLowStockProducts(),
                          storeManagerNotificationProvider
                              .changeNotificationStatus(),
                        ]);
                      });
                    }),
                SidebarItem(
                    unselectedicon: 'assets/web/dashboardgray.png',
                    selectedicon: 'assets/web/dashboardgray.png',
                    label: 'Dashboard',
                    iconSize: 20,
                    selected: sidebarProvider.selectedIndex == 9,
                    onTap: () {
                      sidebarProvider.setSelectedIndex(9);
                      sidebarProvider.routeVisible = false;
                      // Load data asynchronously to prevent blocking
                      Future.microtask(() =>
                          dbpro.fetchDashboardDataStoreManager(effectiveRegion ?? ''));
                    }),
                SidebarItem(
                  unselectedicon: "assets/web/couponnew.png",
                  selectedicon: "assets/web/couponnew.png",
                  label: 'Coupon Transfer',
                  iconSize: 20,
                  selected: sidebarProvider.selectedIndex == 10,
                  onTap: () {
                    sidebarProvider.setSelectedIndex(10);
                    sidebarProvider.routeVisible = false;
                    value.clearCashierSelection();
                    // Load data asynchronously to prevent blocking
                    Future.microtask(() async {
                      await Future.wait([
                        value.fetchCashiersForRegion(),
                        value.fetchRegionCoupons(),
                      ]);
                    });
                  },
                ),
                SidebarItem(
                  unselectedicon:
                      "assets/web/storeManager/unselectedinventoryreport.png",
                  selectedicon:
                      "assets/web/storeManager/selectedinventoryreport.png",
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
                    sidebarProvider.setSelectedIndex(12);
                    sidebarProvider.routeVisible = false;
                  },
                  child: ChangeNotifierProvider<StoreManagerProfileProvider>(
                    create: (context) => StoreManagerProfileProvider()..fetchProfile(),
                    child: Consumer<StoreManagerProfileProvider>(
                      builder: (context, profileProvider, child) {
                        final profile = profileProvider.profileModel;

                        final String displayName = profile != null
                            ? (profile.firstName.isNotEmpty
                                ? profile.firstName
                                : profile.fullName)
                            : '';

                        final String jobRole = profile?.designation.isNotEmpty == true
                            ? profile!.designation
                            : '';

                        final String image = profile?.imageStr ?? '';

                        final String imageUrl = (image.isNotEmpty &&
                                image.startsWith('http'))
                            ? (kIsWeb && !image.contains('cors-anywhere')
                                ? 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$image'
                                : image)
                            : '';

                        return Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 8),
                          decoration: BoxDecoration(
                            color: sidebarProvider.selectedIndex == 12
                                ? blueF3FF
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.white,
                                child: ClipOval(
                                  child: imageUrl.isNotEmpty
                                      ? Image.network(
                                          imageUrl,
                                          width: 40,
                                          height: 40,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Image.asset(
                                            'assets/person.png',
                                            width: 40,
                                            height: 40,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) =>
                                                    const Icon(
                                              Icons.person,
                                              size: 24,
                                              color: Color(0xFF1E3A5F),
                                            ),
                                          ),
                                        )
                                      : Image.asset(
                                          'assets/person.png',
                                          width: 40,
                                          height: 40,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  const Icon(
                                            Icons.person,
                                            size: 24,
                                            color: Color(0xFF1E3A5F),
                                          ),
                                        ),
                                ),
                              ),
                              sizedBoxWT10,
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
                                    text: jobRole.isNotEmpty ? jobRole : '',
                                    fontSize: font14,
                                    color: grey5454,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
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
                  // Fully reset auth state before navigating to login
                  value1.resetState();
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
      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );

      // Clear provider data
      final authProvider =
          Provider.of<AuthProviderForStoreManager>(context, listen: false);
      final storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);

      // Reset auth provider
      // authProvider.reset();

      // Reset store manager provider data
      storeManagerProvider.currentStaffDetails = null;

      // Clear shared preferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('staffPhoneNumber');
      await prefs.remove('staffRegionId');
      await prefs.remove('staffRegionName');

      // Close all dialogs
      Navigator.of(context).pop(); // Close loading dialog
      Navigator.of(context).pop(); // Close profile dialog

      // Navigate to login screen
      pushAndRemoveUntil(const LoginScreenForStoreManager(), context);
    } catch (e) {
      // Close loading dialog if there was an error
      Navigator.of(context).pop();
      // Show error message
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
