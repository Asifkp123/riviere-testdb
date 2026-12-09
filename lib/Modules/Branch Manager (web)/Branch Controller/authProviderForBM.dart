import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/utils/env_config.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../Providers/branch_manager_provider.dart';
import '../views/LoginScreen/loginScreenForBM.dart';
import '../views/sales/Provider/branchManager_sales_provider.dart';
import '../views/sales/Sales Men/models/BranchSalesManModel.dart';

class AuthProviderForBM with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();

  AuthProviderForBM(){
    fixedOtpChecking();
  }


  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool isOtpSent=false;
  String _mobileNumber = '';
  String adminId = 'BMLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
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
        .where("STAFF_JOB_ROLE", isEqualTo: "Branch Manager")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not an Branch manager"),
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
    notifyOtpSendValue(true);
    notifyListeners();
  }


  notifyOtpSendValue(bool value){
    isOtpSent=value;
    _isLoading=false;
    notifyListeners();
  }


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
          'DESIGNATION': 'Branch Manager',
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true)); // 🔹 Ensures existing data is not overwritten

        userAuthorizedForBM(_mobileNumber, context);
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
              userAuthorizedForBM(mobileController.text, context);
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

 // late BranchManagerDetails bmDetails;
  BranchManagerDetails? bmDetails;

  List<String> bmRegionNames = [];
  List<String> bmRegionIds = [];

  List<Map<String, String>> get assignedRegions {
    List<Map<String, String>> regions = [];
    for (int i = 0; i < bmRegionNames.length; i++) {
      regions.add({
        'name': bmRegionNames[i],
        'id': i < bmRegionIds.length ? bmRegionIds[i] : '',
      });
    }
    return regions;
  }

  Future<void> loadBmAssignedRegions() async {
    if (bmRegionNames.isEmpty || bmRegionIds.isEmpty) {
      final prefs = await SharedPreferences.getInstance();
      final names = prefs.getStringList('bmRegionNames') ?? [];
      final ids = prefs.getStringList('bmRegionIds') ?? [];
      if (names.isNotEmpty) {
        bmRegionNames = names;
        bmRegionIds = ids;
        notifyListeners();
      }
    }
  }

  Future<void> userAuthorizedForBM(String? phoneNumber, BuildContext context) async {
    BranchManagerProvider bmProvider = Provider.of<BranchManagerProvider>(context, listen: false);
    BranchManagerSalesProvider bmSale = Provider.of<BranchManagerSalesProvider>(context, listen: false);

    final QuerySnapshot staffSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .where("STATUS", isEqualTo: "ACTIVE")
        .where("STAFF_JOB_ROLE", isEqualTo: "Branch Manager")
        .get();
    if (staffSnapshot.docs.isNotEmpty) {
      Map<dynamic,dynamic>map=staffSnapshot.docs.first.data() as Map;
      if (map["ACTIVE_CUSTOMER"] == "NO" || map["IS_DEACTIVATED"] == true) {
        callNextReplacement(LoginScreenForBM(), context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Your account has been deactivated. Please contact admin."),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String staffId= map["STAFF_ID"]??"";
      String staffName= map["STAFF_NAME"]??"";
      String staffPhone= map["STAFF_PHONE_NUMBER"]??"";
      String staffJobRole= map["STAFF_JOB_ROLE"]??"";

      List<String> assignedRegionNames = [];
      if (map["STAFF_REGION"] is List) {
        assignedRegionNames = (map["STAFF_REGION"] as List)
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (map["STAFF_REGION"] != null &&
          map["STAFF_REGION"].toString().isNotEmpty) {
        assignedRegionNames = map["STAFF_REGION"]
            .toString()
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
      }

      List<String> assignedRegionIds = [];
      if (map["STAFF_REGION_ID"] is List) {
        assignedRegionIds = (map["STAFF_REGION_ID"] as List)
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (map["STAFF_REGION_ID"] != null &&
          map["STAFF_REGION_ID"].toString().isNotEmpty) {
        assignedRegionIds = map["STAFF_REGION_ID"]
            .toString()
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
      }

      if (assignedRegionNames.isNotEmpty &&
          (assignedRegionIds.isEmpty ||
              assignedRegionIds.length != assignedRegionNames.length)) {
        try {
          final snap = await db.collection('REGIONS').get();
          Map<String, String> nameToId = {};
          for (var doc in snap.docs) {
            final data = doc.data();
            final rName = (data['REGION_NAME'] ?? doc.id).toString().trim().toLowerCase();
            final rId = (data['REGION_ID'] ?? doc.id).toString().trim();
            nameToId[rName] = rId;
          }
          assignedRegionIds = assignedRegionNames
              .map((n) => nameToId[n.toLowerCase()] ?? n)
              .toList();
        } catch (e) {
          print("Error fetching regions mapping for BM: $e");
        }
      }

      String staffRegion = assignedRegionNames.isNotEmpty
          ? assignedRegionNames.first
          : (map["STAFF_REGION"]?.toString() ?? "");
      String staffRegionId = assignedRegionIds.isNotEmpty
          ? assignedRegionIds.first
          : (map["STAFF_REGION_ID"]?.toString() ?? "");

      await prefs.setString('userName', staffName);
      await prefs.setString('userId', staffId);
      await prefs.setString('employeeId', map["STAFF_EMPLOYEE_ID"] ?? "");
      await prefs.setString('phoneNumber', phoneNumber ?? staffPhone);
      await prefs.setString('region', staffRegion);
      await prefs.setString('regionId', staffRegionId);
      await prefs.setStringList('bmRegionNames', assignedRegionNames);
      await prefs.setStringList('bmRegionIds', assignedRegionIds);
      bmRegionNames = assignedRegionNames;
      bmRegionIds = assignedRegionIds;
      await prefs.setString('job_role', staffJobRole);
      await prefs.setString('loginType', 'BranchManager');
      bmDetails = BranchManagerDetails(staffId, staffName, staffPhone, staffRegion);
      bmProvider.setAssignedRegions(assignedRegionNames, assignedRegionIds);
      bmProvider.fetchRoutesByRegion(staffRegion);
      bmProvider.fetchRegions();
      bmProvider.fetchCurrentStockStatus(
        regionId: staffRegionId,
        regionName: staffRegion,
      );
      bmProvider.fetchManagerSalesReport(staffRegionId, firstDate, endDate);
      bmSale.getDashBoardCountRegionWise(regionId: staffRegionId);
      bmSale.fetchProductSalesAmount(
        regionId: staffRegionId,
        regionName: staffRegion,
        startDate: firstDate,
        endDate: endDate,
      );
      callNextReplacement(DashboardScreenForBM(regionId: staffRegionId,phoneNumber: staffPhone,regionName:staffRegion,), context);

    }

  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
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
                        pushAndRemoveUntil(LoginScreenForBM(), context);
                        prefs.clear();
                        bmRegionNames.clear();
                        bmRegionIds.clear();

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

}
