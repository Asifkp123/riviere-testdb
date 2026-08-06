import 'dart:async';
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
    String? savedRegionId = prefs.getString('staffRegionId');
    String? savedRegion = prefs.getString('staffRegion');
    String? staffName = prefs.getString('staffName');
    String? staffId = prefs.getString('staffId');
    String? staffJobRole = prefs.getString('staffJobRole');


    if (savedPhone != null &&
        savedPhone.isNotEmpty &&
        savedRegionId != null &&
        savedRegionId.isNotEmpty &&
        staffJobRole == "Head Cashier") {
      final headCashierProvider = Provider.of<HeadCashierMainProvider>(context, listen: false);
      final pro = Provider.of<CashierProvider>(context, listen: false);
      final headCashierDashboardProvider = Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
      final cashPro = Provider.of<CashierSettlementProvider>(context, listen: false);
      await headCashierProvider.loadCurrentUserHeadCashierData();
      await cashPro.fetchRoutes(savedRegionId);
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
      // headCashierProvider.fetchSeOrRouteSalesReportForHeadCashier(savedRegionId,firstDate,endDate,null);
      await pro.fetchSalesExecutive(savedRegionId);

      FirestoreLogger.I.setGlobalContext(
        userId: savedPhone,
        userName: staffName,
        userRole: 'Head Cashier',
        jobRole: staffJobRole,
        region: savedRegion,
        deviceInfo: 'Web Browser',
      );

      pushAndRemoveUntil(HomeScreenForHeadCashier(adminName: staffName.toString(), adminRegion: savedRegion.toString(), adminRegionId: savedRegionId, ), context);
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
