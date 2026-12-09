import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/utils/env_config.dart';

import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/LoginScreen/loginScreenForGM.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Providers/MainProvider.dart';
import '../../Branch Manager (web)/Providers/branch_manager_provider.dart';
import '../../Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import '../../Branch Manager (web)/views/sales/Sales Men/models/BranchSalesManModel.dart';
import '../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../Views/profile/model/gm_profile_model.dart';

class AuthProviderForGM with ChangeNotifier {
  GMProfileModel? profileModel;
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool _isOtpSent = false;

  bool get isOtpSent => _isOtpSent;
  String _mobileNumber = '';
  String adminId = 'GMLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String _otp = '';
  int _otpValidity = 30; // OTP expiry in seconds
  Timer? _timer;

  bool _canResendOtp = true;
  bool _isLoading = false;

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
        .where("STAFF_JOB_ROLE", isEqualTo: "General Manager")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not an General Manager"),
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
    _isOtpSent = true;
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
        await db.collection("LOGINS").doc(adminId).set(
            {
              'MOBILE': _mobileNumber,
              'OTP': _otp,
              'DESIGNATION': 'General Manager',
              'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
            },
            SetOptions(
                merge: true)); // 🔹 Ensures existing data is not overwritten

        // Show success message with duration and behavior
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login successful!"),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );

        // Add delay before navigation
        await Future.delayed(const Duration(milliseconds: 500));

        // Navigate with mounted check
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => DashboardScreenForGM()),
          );
        }
      } catch (e) {
        print("Error updating login data: $e");
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid OTP. Please try again."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }


  /// for fixed otp
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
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

              userAuthorizedForGM(mobileController.text, context);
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
        .where("STAFF_JOB_ROLE", isEqualTo: "General Manager")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not a General Manager"),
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
  BranchManagerDetails? gmDetails;
  Future<void> userAuthorizedForGM(String? phoneNumber, BuildContext context) async {
    final QuerySnapshot staffSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "General Manager")
        .where("STATUS", isEqualTo: "ACTIVE")
        .get();
    if (staffSnapshot.docs.isNotEmpty) {
      Map<String, dynamic> map = Map<String, dynamic>.from(staffSnapshot.docs.first.data() as Map);
      if (map["ACTIVE_CUSTOMER"] == "NO" || map["IS_DEACTIVATED"] == true) {
        callNextReplacement(const LoginScreenForGM(), context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Your account has been deactivated. Please contact admin."),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      profileModel = GMProfileModel.fromMap(map);
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String staffId= map["STAFF_ID"]??"";
      String staffName= map["STAFF_NAME"]??"";
      String firstName= map["FIRST_NAME"]??"";
      String staffPhone= map["STAFF_PHONE_NUMBER"]??"";
      String staffRegion= map["STAFF_REGION"]??"";
      String staffRegionId= map["STAFF_REGION_ID"]??"";
      String staffJobRole= map["STAFF_JOB_ROLE"]??"";
      List staffRoutes = (map["STAFF_ROUTE"] ?? []) as List;
      String firstRoute = staffRoutes.isNotEmpty ? staffRoutes.first.toString() : "";
      prefs.setString('userName', staffName);
      prefs.setString('firstName', firstName);
      prefs.setString('userId', staffId);
      prefs.setString('STAFF_ID', staffId);
      prefs.setString('employeeId', map["STAFF_EMPLOYEE_ID"]??"");
      prefs.setString('phoneNumber', staffPhone);
      prefs.setString('region', staffRegion);
      prefs.setString('regionId', staffRegionId);
      prefs.setString('job_role', staffJobRole);
      if (map["STAFF_IMAGE"] != null && map["STAFF_IMAGE"].toString().isNotEmpty) {
        prefs.setString('staffImage', map["STAFF_IMAGE"].toString());
      }
      gmDetails = BranchManagerDetails(staffId,staffName,staffPhone,staffRegion);
      if (!context.mounted) return;
      final bmpsalero = Provider.of<BranchManagerSalesProvider>(context, listen: false);
      final bmProvider = Provider.of<BranchManagerProvider>(context, listen: false);
      final mainpro = Provider.of<MainProvider>(context, listen: false);
      final financeProvider = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      // bmpsalero.getDashBoardCountGM();
      bmProvider.fetchManagerSalesReportGM(firstDate,endDate);
      bmProvider.fetchCurrentStockStatusGM();
      financeProvider.fetchRegions();
      mainpro.fetchRegionsForGM();

      notifyListeners();
        print("comiongdashhhhhhhhhhhhhhhhhhhhhhh");
      callNextReplacement(DashboardScreenForGM(),context);
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text("You are not authorized to access this app"),
        ),
      );
    }

  }
  logOutAlert(BuildContext context) {
    AlertDialog alert = AlertDialog(
      backgroundColor: Colors.white,
      scrollable: true,
      title: const Text(
        "Do you want to Logout",
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 35,
                width: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextButton(
                    child:
                    const Text('No', style: TextStyle(color: Colors.black)),
                    onPressed: () async{
                      Navigator.pop(context);
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.clear();
                    }),
              ),
              Container(
                height: 35,
                width: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.deepPurple),
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextButton(
                    child: const Text(
                      'Yes',
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: () async {
                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      mobileController.clear();
                      otpController.clear();
                      pushAndRemoveUntil(LoginScreenForGM(), context);
                      prefs.clear();

                      notifyListeners();
                    }),
              ),
            ],
          ),
        ],
      ),
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
  bool isOtpSentGM=false;

  notifyOtpSendValue(bool value){
    isOtpSentGM=value;
    _isLoading=false;
    notifyListeners();
  }





  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }
}
