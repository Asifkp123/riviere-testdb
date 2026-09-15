import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Services/firestore_logger.dart';
import '../../../Constants/my_functions.dart';
import '../views/DashboardScreen/homeScreen.dart';

class LoginScreenProviderFM with ChangeNotifier {
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  bool isHeadCashier = false;


  List<String> fixedOtpList = [];

  String enteredMobile = '';
  String enteredOtp = '';

  LoginScreenProviderFM() {
    fixedOtpChecking();
  }

  void fixedOtpChecking() {
    fixedOtpList.clear();
    mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
      if (databaseEvent.snapshot.exists) {
        fixedOtpList.clear();
        Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;
        map.forEach((key, value) {
          fixedOtpList.add(value.toString());
        });
        notifyListeners();
      }
      notifyListeners();
    });
  }

  void updateMobileNumber(String value) {
    enteredMobile = value;
    notifyListeners();
  }

  // Update OTP
  void updateOTP(String value) {
    enteredOtp = value;
    notifyListeners();
  }
  Future<bool> validateHeadCashier(String phoneNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'validateFinanceManager',
    );
    try {
      session.trackQuery('STAFF_DETAILS', 'phone: $phoneNumber');
      final snapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
          .where("STAFF_JOB_ROLE", isEqualTo: "Finance Manager")
          .get();

      if (snapshot.docs.isEmpty) return false;
      final staffData = snapshot.docs.first.data();
      if (staffData["STATUS"] == "INACTIVE" ||
          staffData["ACTIVE_CUSTOMER"] == "NO" ||
          staffData["IS_DEACTIVATED"] == true) {
        return false;
      }
      return true;
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("Error validating Finance Manager: $e");
      return false;
    } finally {
      session.end();
    }
  }
  void login(BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loginFM',
    );

    if (mobileController.text.isEmpty) {
      session.end();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter mobile number'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (otpController.text.isEmpty) {
      session.end();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter OTP'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    isHeadCashier = await validateHeadCashier(mobileController.text.trim());

    if (!isHeadCashier) {
      session.end();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You are not the Finance Manager! You are not authorized to use this app.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }


    if (fixedOtpList.contains(otpController.text)) {

      await saveUserDetailsToPrefs(mobileController.text.trim(),context);

      storeUserDataInFirebase();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login successful..'),
          backgroundColor: Colors.green,
        ),
      );
      SharedPreferences prefs = await SharedPreferences.getInstance();


      String? savedPhone = prefs.getString('staffPhoneNumber');
      String? savedRegionId = prefs.getString('staffRegionId');
      String? savedRegion = prefs.getString('staffRegion');
      String? staffName = prefs.getString('staffName');
      String? staffId = prefs.getString('staffId');
      String? staffJobRole = prefs.getString('staffJobRole');
      DateTime today = DateTime.now();
      DateTime startDate = DateTime(today.year, today.month, today.day); // Start of today
      DateTime endDate = DateTime(today.year, today.month, today.day, 23, 59, 59, 999);

      session.end();
      callNextReplacement(DashboardScreenForFinanceManager(staffName: staffName,jobRole: staffJobRole,staffId: staffId,),  context);
    } else {
      session.end();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Incorrect OTP. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  void storeUserDataInFirebase() {
    final userRef = mRoot.child('users').child(mobileController.text);

    userRef.set({
      'mobile': mobileController.text,
      'timestamp': DateTime.now().toString(),
    });
  }

  Future<void> saveUserDetailsToPrefs(String phoneNumber,BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'saveFMUserDetailsToPrefs',
    );
    try {
      session.trackQuery('STAFF_DETAILS', 'phone: $phoneNumber');
      final snapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
          .where("STAFF_JOB_ROLE", isEqualTo: "Finance Manager")
          .get();

      if (snapshot.docs.isNotEmpty) {
        Map<String, dynamic> userData =
        snapshot.docs.first.data() as Map<String, dynamic>;


        String staffRegionId = userData["STAFF_REGION_ID"] ?? "";

        SharedPreferences prefs = await SharedPreferences.getInstance();

        prefs.setString('staffPhoneNumber', phoneNumber);
        prefs.setString('staffId', userData["STAFF_ID"] ?? "");
        prefs.setString('staffName', userData["STAFF_NAME"] ?? "");
        prefs.setString('staffRegionId', userData["STAFF_REGION_ID"] ?? "");
        prefs.setString('staffRegion', userData["STAFF_REGION"] ?? "");
        prefs.setString('staffJobRole', userData["STAFF_JOB_ROLE"] ?? "");
        prefs.setString('staffEmployeeId', userData["STAFF_EMPLOYEE_ID"] ?? "");

        FirestoreLogger.I.setGlobalContext(
          userId: userData["STAFF_ID"] ?? phoneNumber,
          userName: userData["STAFF_NAME"],
          userRole: 'Finance Manager',
          jobRole: userData["STAFF_JOB_ROLE"],
          region: userData["STAFF_REGION"],
          deviceInfo: 'Web Browser',
        );

        FinanaceManagerMainProvider head = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
        head.loadCurrentUserHeadCashierData();
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("Error saving user details: $e");
    } finally {
      session.end();
    }
  }











  // int _remainingSeconds = 225; // 3 minutes and 45 seconds
  // String _mobileNumber = "+971-8765432";
  // Timer? _timer;
  //
  // // Getters
  // int get remainingSeconds => _remainingSeconds;
  // String get mobileNumber => _mobileNumber;
  //
  // String get formattedTime {
  //   final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
  //   final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
  //   return "$minutes:$seconds";
  // }
  //
  // // Start the OTP validity timer
  // void startTimer() {
  //   _timer = Timer.periodic(Duration(seconds: 1), (timer) {
  //     if (_remainingSeconds == 0) {
  //       timer.cancel();
  //     } else {
  //       _remainingSeconds--;
  //       notifyListeners();
  //     }
  //   });
  // }
  //
  // // Update the mobile number
  // void updateMobileNumber(String value) {
  //   _mobileNumber = value;
  //   notifyListeners();
  // }
  //
  // // Reset the OTP timer
  // void resetTimer() {
  //   _remainingSeconds = 225;
  //   _timer?.cancel();
  //   startTimer();
  // }
  //
  // // Dispose of resources
  // @override
  // void dispose() {
  //   _timer?.cancel();
  //   super.dispose();
  // }
  //
  //
  //
  //



}
