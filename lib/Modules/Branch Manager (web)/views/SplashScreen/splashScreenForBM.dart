import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Services/firestore_logger.dart';
import '../../../../Constants/myColors.dart';
import '../../../Sales Executive/controller/authProviderForSE.dart';
import '../../Branch Controller/authProviderForBM.dart';
import '../LoginScreen/loginScreenForBM.dart';

class SplashScreenForBranchManager extends StatefulWidget {
  const SplashScreenForBranchManager({super.key});

  @override
  State<SplashScreenForBranchManager> createState() =>
      _SplashScreenForBranchManager();
}

class _SplashScreenForBranchManager extends State<SplashScreenForBranchManager> {
  late SharedPreferences prefs;
  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
    // prefs.clear();
  }

  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'BranchManagerWeb',
      screenName: 'BM Splash Screen',
    );
    localDB();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    Timer(const Duration(seconds: 3), ()  {
      AuthProviderForBM authProviderForBM=Provider.of<AuthProviderForBM>(context,listen: false);

      authProviderForBM.fixedOtpChecking();
      var user = prefs.getString("phoneNumber");
      print('$user RFRJFNR ');
      if (user == null) {
        callNextReplacement(LoginScreenForBM(), context);
      }else{
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? user,
          userName: prefs.getString('userName'),
          userRole: 'Branch Manager',
          jobRole: prefs.getString('job_role'),
          region: prefs.getString('region'),
          deviceInfo: 'Web Browser',
        );
        authProviderForBM.userAuthorizedForBM(user, context);
      }
    });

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
        staffJobRole == "Finance Manager") {


      // final fmProvider = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);

      // await fmProvider.loadCurrentUserHeadCashierData();


      // pushAndRemoveUntil(DashboardScreenForFinanceManager(staffName:staffName,jobRole: staffJobRole,staffId:staffId ,), context);
    } else {

      // pushAndRemoveUntil(LoginScreenForFM(), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.black,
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
