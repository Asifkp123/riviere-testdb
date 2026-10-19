import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Cashier(Web)/Controllers/cashierSettlementProvider.dart';
import '../../Controllers/HeadCashierMainProvider.dart';
import '../../Controllers/headCashierDashboardScreenController.dart';
import '../DashboardScreen/homeScreenForHeadCashier.dart';
import '../LoginScreen/loginScreenForHC.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

class SplashScreenForHeadCashier extends StatefulWidget {
  const SplashScreenForHeadCashier({super.key});

  @override
  State<SplashScreenForHeadCashier> createState() =>
      _SplashScreenForHeadCashierState();
}

class _SplashScreenForHeadCashierState
    extends State<SplashScreenForHeadCashier> {
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'HeadCashier',
      screenName: 'Head Cashier Splash Screen',
    );
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    prefs = await SharedPreferences.getInstance();
    await Future.delayed(Duration(seconds: 2));

    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    String? savedPhone = prefs.getString('staffPhoneNumber');
    List<String> staffRegionList = prefs.getStringList('staffRegionList') ?? [];
    List<String> staffRegionIdList = prefs.getStringList('staffRegionIdList') ?? [];
    String? savedRegionId = prefs.getString('staffRegionId');
    String? savedRegion = prefs.getString('staffRegion');
    String? staffName = prefs.getString('staffName');
    String? staffId = prefs.getString('staffId');
    String? staffJobRole = prefs.getString('staffJobRole');

    if (savedPhone != null && savedPhone.isNotEmpty) {
      // If region lists are missing from SharedPreferences, fetch from Firestore
      if (staffRegionList.isEmpty || staffRegionIdList.isEmpty) {
        try {
          final snap = await FirebaseFirestore.instance
              .collection("STAFF_DETAILS")
              .where("STAFF_PHONE_NUMBER", isEqualTo: savedPhone)
              .where("STAFF_JOB_ROLE", isEqualTo: "Head Cashier")
              .get();

          if (snap.docs.isNotEmpty) {
            final data = snap.docs.first.data();
            staffJobRole = (data["STAFF_JOB_ROLE"] ?? "").toString();
            staffName = (data["STAFF_NAME"] ?? "").toString();
            staffId = (data["STAFF_ID"] ?? "").toString();

            if (data["STAFF_REGION"] is List) {
              staffRegionList = List<String>.from(
                  (data["STAFF_REGION"] as List).map((e) => e.toString().trim()).where((e) => e.isNotEmpty));
            } else if (data["STAFF_REGION"] is String &&
                (data["STAFF_REGION"] as String).trim().isNotEmpty) {
              staffRegionList = [data["STAFF_REGION"].toString().trim()];
            }

            if (data["STAFF_REGION_ID"] is List) {
              staffRegionIdList = List<String>.from(
                  (data["STAFF_REGION_ID"] as List).map((e) => e.toString().trim()).where((e) => e.isNotEmpty));
            } else if (data["STAFF_REGION_ID"] is String &&
                (data["STAFF_REGION_ID"] as String).trim().isNotEmpty) {
              staffRegionIdList = [data["STAFF_REGION_ID"].toString().trim()];
            }

            prefs.setStringList('staffRegionList', staffRegionList);
            prefs.setStringList('staffRegionIdList', staffRegionIdList);
            prefs.setString('staffRegion', staffRegionList.join(', '));
            prefs.setString('staffRegionId', staffRegionIdList.join(', '));
            prefs.setString('staffJobRole', staffJobRole);
            prefs.setString('staffName', staffName);
            prefs.setString('staffId', staffId);
          }
        } catch (e) {
          print("Error updating staff regions in splash: $e");
        }
      }
    }

    if (savedPhone != null &&
        savedPhone.isNotEmpty &&
        (staffRegionList.isNotEmpty || (savedRegionId != null && savedRegionId.isNotEmpty)) &&
        staffJobRole == "Head Cashier") {
      final headCashierProvider =
          Provider.of<HeadCashierMainProvider>(context, listen: false);
      final pro = Provider.of<CashierProvider>(context, listen: false);
      final headCashierDashboardProvider =
          Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
      final cashPro =
          Provider.of<CashierSettlementProvider>(context, listen: false);
      final adminPro =
          Provider.of<AdminProvider>(context, listen: false);

      String effectiveRegionIds = staffRegionIdList.isNotEmpty
          ? staffRegionIdList.join(',')
          : (savedRegionId ?? '');

      await headCashierProvider.initAccessibleRegions(
        regionNames: staffRegionList,
        regionIds: staffRegionIdList,
      );
      await headCashierProvider.loadCurrentUserHeadCashierData();

      await cashPro.fetchRoutes(effectiveRegionIds);
      await pro.fetchSalesExecutive(effectiveRegionIds);

      try {
        await adminPro.fetchAuthenticatedAdminPermissions(savedPhone);
      } catch (e) {
        print("Error pre-fetching admin permissions in splash: $e");
      }

      // Set initial accessible tab so inaccessible screens are not displayed
      const List<MapEntry<int, String>> moduleTabs = [
        MapEntry(0, 'dashboard'),
        MapEntry(2, 'settlement_report'),
        MapEntry(3, 'credit_settlement_report'),
        MapEntry(4, 'corporate_customers'),
        MapEntry(5, 'credit_sheet'),
        MapEntry(6, 'bank_transfer'),
        MapEntry(7, 'payment_link'),
      ];

      int initialIndex = 0;
      if (!adminPro.canView('dashboard')) {
        for (var entry in moduleTabs) {
          if (adminPro.canView(entry.value)) {
            initialIndex = entry.key;
            break;
          }
        }
      }
      headCashierDashboardProvider.setSelectedIndex(initialIndex);

      FirestoreLogger.I.setGlobalContext(
        userId: savedPhone,
        userName: staffName,
        userRole: 'Head Cashier',
        jobRole: staffJobRole,
        region: staffRegionList.join(', '),
        deviceInfo: 'Web Browser',
      );

      pushAndRemoveUntil(
        HomeScreenForHeadCashier(
          adminName: staffName.toString(),
          adminRegion: staffRegionList.join(', '),
          adminRegionId: effectiveRegionIds,
        ),
        context,
      );
    } else {
      pushAndRemoveUntil(LoginScreenForHC(), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Center(
        child: Image.asset(
          "assets/images/imagesplash.png",
          scale: 5,
        ),
      ),
    );
  }
}
