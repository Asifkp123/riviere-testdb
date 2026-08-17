import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/LoginScreen/loginScreenForGM.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Providers/MainProvider.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Branch Manager (web)/Providers/branch_manager_provider.dart';
import '../../Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import '../../Branch Manager (web)/views/sales/Sales Men/models/BranchSalesManModel.dart';
import '../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../Views/profile/controller/gm_profile_provider.dart';

class AuthProviderForGM with ChangeNotifier {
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

    // 🔹 Check if the number exists in STAFF_DETAILS collection and has General Manager designation
    if (_staffDetails == null || _staffDetails!.staffPhoneNumber != _mobileNumber || _staffDetails!.staffJobRole != "General Manager") {
      /*
      // Previous un-cached STAFF_DETAILS query:
      final QuerySnapshot adminSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
          .where("STAFF_JOB_ROLE", isEqualTo: "General Manager")
          .get();
      */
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

      Map<String, dynamic> staffData = adminSnapshot.docs.first.data() as Map<String, dynamic>;
      _staffDetails = StaffDetailsClass.fromMap(staffData);
      if (_staffDetails!.staffImage.isEmpty && staffData['STAFF_IMAGE'] != null) {
        _staffDetails!.staffImage = staffData['STAFF_IMAGE'].toString();
      }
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
      String apiUrl =
          'https://m1.sarv.com/api/v2.0/sms_campaign.php?token=140634824266559c35cb5aa4.81948085&user_id=76595417&route=TR&template_id=13908&sender_id=SPINEO&language=EN&template=OTP+for+your+mobile+number+verification+is+$_otp.Spinecodes&contact_numbers=$_mobileNumber';

      final dio = Dio();
      // final response = await dio.get(apiUrl);
      final response = await dio
          .get("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$apiUrl");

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

        // Navigate with mounted check after authorizing user & caching profile details
        if (context.mounted) {
          await userAuthorizedForGM(_mobileNumber, context);
          /*
          // Previous navigation without loading user profile in memory:
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => DashboardScreenForGM()),
          );
          */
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

    if (_staffDetails != null &&
        _staffDetails!.staffPhoneNumber == _mobileNumber &&
        _staffDetails!.staffJobRole == "General Manager") {
      return true;
    }

    /*
    // Previous un-cached query:
    final QuerySnapshot adminSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "General Manager")
        .get();
    */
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

    Map<String, dynamic> staffData = adminSnapshot.docs.first.data() as Map<String, dynamic>;
    _staffDetails = StaffDetailsClass.fromMap(staffData);
    if (_staffDetails!.staffImage.isEmpty && staffData['STAFF_IMAGE'] != null) {
      _staffDetails!.staffImage = staffData['STAFF_IMAGE'].toString();
    }

    return true;
  }
  BranchManagerDetails? gmDetails;
  StaffDetailsClass? _staffDetails;
  StaffDetailsClass? get staffDetails => _staffDetails;

  Future<void> userAuthorizedForGM(String? phoneNumber, BuildContext context) async {
    if (_staffDetails == null ||
        _staffDetails!.staffPhoneNumber != phoneNumber ||
        _staffDetails!.staffJobRole != "General Manager" ||
        _staffDetails!.isDeactivated) {
      /*
      // Previous un-cached query:
      final QuerySnapshot staffSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
          .where("STAFF_JOB_ROLE", isEqualTo: "General Manager")
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();
      */
      final QuerySnapshot staffSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
          .where("STAFF_JOB_ROLE", isEqualTo: "General Manager")
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();

      if (staffSnapshot.docs.isNotEmpty) {
        Map<String, dynamic> map = staffSnapshot.docs.first.data() as Map<String, dynamic>;
        _staffDetails = StaffDetailsClass.fromMap(map);
        if (_staffDetails!.staffImage.isEmpty && map['STAFF_IMAGE'] != null) {
          _staffDetails!.staffImage = map['STAFF_IMAGE'].toString();
        }
      }
    }

    if (_staffDetails != null && !_staffDetails!.isDeactivated) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String staffId = _staffDetails!.staffId;
      String staffName = _staffDetails!.staffName;
      String staffPhone = _staffDetails!.staffPhoneNumber;
      String staffRegion = _staffDetails!.staffRegion;
      String staffRegionId = _staffDetails!.staffRegionId;
      String staffJobRole = _staffDetails!.staffJobRole;

      prefs.setString('userName', staffName);
      prefs.setString('userId', staffId);
      prefs.setString('STAFF_ID', staffId);
      prefs.setString('employeeId', _staffDetails!.staffEmployeeId);
      prefs.setString('phoneNumber', staffPhone);
      prefs.setString('region', staffRegion);
      prefs.setString('regionId', staffRegionId);
      prefs.setString('job_role', staffJobRole);
      if (_staffDetails!.staffImage.isNotEmpty) {
        prefs.setString('staffImage', _staffDetails!.staffImage);
      }

      gmDetails = BranchManagerDetails(staffId, staffName, staffPhone, staffRegion);

      if (!context.mounted) return;

      // Pass in-memory StaffDetailsClass object to GMProfileProvider
      final profileProvider = Provider.of<GMProfileProvider>(context, listen: false);
      profileProvider.setStaffDetails(_staffDetails!);

      final bmpsalero = Provider.of<BranchManagerSalesProvider>(context, listen: false);
      final bmProvider = Provider.of<BranchManagerProvider>(context, listen: false);
      final mainpro = Provider.of<MainProvider>(context, listen: false);
      final financeProvider = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      // bmpsalero.getDashBoardCountGM();
      bmProvider.fetchManagerSalesReportGM(firstDate, endDate);
      bmProvider.fetchCurrentStockStatusGM();
      financeProvider.fetchRegions();
      mainpro.fetchRegionsForGM();

      notifyListeners();
      print("comiongdashhhhhhhhhhhhhhhhhhhhhhh");
      callNextReplacement(DashboardScreenForGM(), context);
    } else {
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
                      _staffDetails = null;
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
