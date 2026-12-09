import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/homeScreen/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:riviere/utils/env_config.dart';

import '../../../Constants/my_functions.dart';
import '../Views/cashierMainHome_screen.dart';
import '../Views/LoginScreen/loginScreenForCashier.dart';

class AuthProviderForCashier with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();

  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  bool isOtpSent=false;

  notifyOtpSendValue(bool value){
    isOtpSent=value;
    _isLoading=false;
    notifyListeners();
  }
  String _mobileNumber = '';
  String adminId =
      'cLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String _otp = '';
  int _otpValidity = 30; // OTP expiry in seconds
  Timer? _timer;

  bool _canResendOtp = true;
  bool _isLoading = false;
  void stopLoading() {
    _isLoading = false;
    notifyListeners();
  }

  bool get canResendOtp => _canResendOtp;
  bool get isLoading => _isLoading;

  String get mobileNumber => _mobileNumber;
  String get formattedTime => _otpValidity.toString();

  void updateMobileNumber(String number) {
    _mobileNumber = number;
    notifyListeners();
  }

  void updateOTP(String otpValue) {
    otpController.text = otpValue;
    notifyListeners();
  }

  // Modified _startTimer method
  void _startTimer() {
    _otpValidity = 30;
    _canResendOtp = false;
    notifyListeners();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_otpValidity > 0) {
        _otpValidity--;
        notifyListeners();
      } else {
        _canResendOtp = true;
        timer.cancel();
        notifyListeners();
      }
    });
  }

  // 🔹 Generate a random 6-digit OTP
  String _generateOTP() {
    final Random random = Random();
    return (100000 + random.nextInt(900000)).toString(); // 6-digit OTP
  }

  // Modified sendOTP method
  Future<void> sendOTP(BuildContext context) async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    if (!_canResendOtp) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "Please wait $_otpValidity seconds before requesting new OTP"),
          backgroundColor: Colors.orange,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    if (_mobileNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your mobile number"),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    // 🔹 Check if the number exists in AdminUsers collection and has ADMIN designation
    final QuerySnapshot adminSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Cashier")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not an Cashier"),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    final staffData = adminSnapshot.docs.first.data() as Map<String, dynamic>;
    if (staffData["STATUS"] == "INACTIVE" ||
        staffData["ACTIVE_CUSTOMER"] == "NO" ||
        staffData["IS_DEACTIVATED"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Your account has been deactivated. Please contact admin."),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    // 🔹 Generate OTP
    String generatedOTP = _generateOTP();
    _otp = generatedOTP;
    print("Generated OTP: $_otp"); // Debugging

    // 🔹 Clear OTP fields
    otpController.clear();
    notifyListeners(); // 🔹 Refresh UI

    _startTimer();

    // 🔹 If number has fixed OTP, skip sending OTP via API
    if (fixedOtpList.contains(_mobileNumber)) {
      print("ℹ️ Number $_mobileNumber is in FIXED_OTP list - skipping OTP API");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your fixed OTP"),
          backgroundColor: Colors.green,
        ),
      );
      _isLoading = false;
      notifyOtpSendValue(true);
      notifyListeners();
      return;
    }

    try {
      final dio = Dio();
      String formattedPhone = _mobileNumber.trim();
      if (!formattedPhone.startsWith("+") && !formattedPhone.startsWith("91") && formattedPhone.length == 10) {
        formattedPhone = "91$formattedPhone";
      } else if (formattedPhone.startsWith("+")) {
        formattedPhone = formattedPhone.substring(1);
      }

      final response = await dio.post(
        "${EnvConfig.otpBackendUrl}/whatsapp-otp",
        data: {
          "mobileNumber": formattedPhone,
          "projectName": "riviere",
          "otp": _otp,
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("OTP sent successfully!"),
            backgroundColor: Colors.green,
          ),
        );
        print("OTP Sent: $generatedOTP"); // Debugging
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to send OTP"),
            backgroundColor: Colors.red,
          ),
        );
        print("Failed to send OTP via API");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error sending OTP: $e"),
          backgroundColor: Colors.red,
        ),
      );
      print("Error sending OTP: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    notifyOtpSendValue(true);
    notifyListeners();
  }

  // 🔹 Validate OTP & Navigate to Next Screen
  Future<void> login(BuildContext context) async {
    if (_mobileNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your mobile number"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 🔹 Get OTP entered by the user
    String enteredOTP = otpController.text;

    if (enteredOTP.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter the full 6-digit OTP"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 🔹 Compare entered OTP with stored OTP
    if (enteredOTP == _otp) {
      try {
        // 🔹 Save OTP and login timestamp to Firestore
        await db.collection("LOGINS").doc(adminId).set({
              'MOBILE': _mobileNumber,
              'OTP': _otp,
              'DESIGNATION': 'Cashier',
              'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
            }, SetOptions(merge: true)); // 🔹 Ensures existing data is not overwritten

        userAuthorizedForCashier(_mobileNumber, context);
        // Show success message with duration and behavior
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login successful!"),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );

        notifyOtpSendValue(false);

      } catch (e) {
        print("Error updating login data: $e");
      }
    } else {

    }
  }
  /// for fixed otp
  List<String> fixedOtpList = [];
  void fixedOtpChecking() {
    fixedOtpList.clear();
    mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
      if (databaseEvent.snapshot.exists) {
        fixedOtpList.clear();
        Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;
        map.forEach((key, value) {
          fixedOtpList.add(key.toString());
        });
        notifyListeners();
      }
      notifyListeners();
    });

  }
  void checkValueForKey(String targetKey, String pin, BuildContext context) {
    _isLoading = true;
    notifyListeners();
    mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
      if (databaseEvent.snapshot.exists) {
        Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;

        map.forEach((key, value) {
          String keyControllerValue = key.toString();
          String valueControllerValue = value.toString();

          if (keyControllerValue == targetKey) {
            if (valueControllerValue == pin) {

              userAuthorizedForCashier(mobileController.text, context);
            }else{
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: Colors.red,
                  content: Text("Invalid OTP. Please check your entered code"),
                ),
              );
              _isLoading = false;
              otpController.clear();
              notifyListeners();
            }
          }
        });
      }
    });

  }
  Future<bool> checkIfCashier(BuildContext context) async {
    if (_mobileNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your mobile number"),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    final QuerySnapshot adminSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Cashier")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not a Cashier"),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    final staffData = adminSnapshot.docs.first.data() as Map<String, dynamic>;
    if (staffData["STATUS"] == "INACTIVE" ||
        staffData["ACTIVE_CUSTOMER"] == "NO" ||
        staffData["IS_DEACTIVATED"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Your account has been deactivated. Please contact admin."),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    return true;
  }
  Future<void>  userAuthorizedForCashier(String? phoneNumber, BuildContext context) async {
    final QuerySnapshot staffSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Cashier")
        .where("STATUS", isEqualTo: "ACTIVE")
        .get();
    if (staffSnapshot.docs.isNotEmpty) {
      Map<dynamic,dynamic>map=staffSnapshot.docs.first.data() as Map;
      if (map["ACTIVE_CUSTOMER"] == "NO" || map["IS_DEACTIVATED"] == true) {
        callNextReplacement(const LoginScreenForCashier(), context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Your account has been deactivated. Please contact admin."),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String staffId= map["STAFF_ID"]??"";
      String staffName = (map["FIRST_NAME"] ?? map["STAFF_NAME"] ?? "").toString().trim();
      String staffPhone= map["STAFF_PHONE_NUMBER"]??"";
      String staffRegion= map["STAFF_REGION"]??"";
      String staffRegionId= map["STAFF_REGION_ID"]??"";
      String staffJobRole= map["STAFF_JOB_ROLE"]??"";
      List staffRoutes = (map["STAFF_ROUTE"] ?? []) as List;
      String firstRoute = staffRoutes.isNotEmpty ? staffRoutes.first.toString() : "";
      prefs.setString('userName', staffName);
      prefs.setString('userId', staffId);
      prefs.setString('employeeId', map["STAFF_EMPLOYEE_ID"]??"");
      prefs.setString('phoneNumber', staffPhone);
      prefs.setString('region', staffRegion);
      prefs.setString('regionId', staffRegionId);
      prefs.setString('job_role', staffJobRole);
      FirestoreLogger.I.setGlobalContext(
        userId: staffId,
        userName: staffName,
        userRole: 'Cashier',
        jobRole: staffJobRole,
        region: staffRegion,
        deviceInfo: 'Web Browser',
      );
      CashierProvider cashierProvider=Provider.of<CashierProvider>(context,listen: false);
      // await cashierProvider.clearPreviousSearchTabs(staffId);
      // switch(packageName){
      //  case "com.spine.cashier":

      notifyListeners();
      callNextReplacement(CashierMainHomeScreen(userName: staffName, userId: staffId, userPhone:staffPhone, regionId: staffRegionId,regionName: staffRegion,routeNumber: firstRoute,),context);
     // break;
      //   default:
      //     break;
      // }



    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text("You are not authorized to access this app"),
        ),
      );
    }

  }
  void resetAuthState() {
    _timer?.cancel();
    _timer = null;

    mobileController.clear();
    otpController.clear();

    _mobileNumber = '';
    _otp = '';
    _otpValidity = 30;
    _canResendOtp = true;
    _isLoading = false;
    isOtpSent = false;

    notifyListeners();
  }
  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }
}
