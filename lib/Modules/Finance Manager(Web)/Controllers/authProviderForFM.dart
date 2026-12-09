import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/homeScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/utils/env_config.dart';

class AuthProviderForFM with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController _mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool _isOtpSent = false;

  bool get isOtpSent => _isOtpSent;
  String _mobileNumber = '';
  String adminId = 'FMLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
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
        .where("STAFF_JOB_ROLE", isEqualTo: "Finance Manager")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not an Finance Manager"),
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
        FinanaceManagerMainProvider financePro = Provider.of<FinanaceManagerMainProvider>(context,listen:false);
        // 🔹 Save OTP and login timestamp to Firestore
        SharedPreferences prefs = await SharedPreferences.getInstance();


        String? savedPhone = prefs.getString('staffPhoneNumber');
        String? savedRegionId = prefs.getString('staffRegionId');
        String? savedRegion = prefs.getString('staffRegion');
        String? staffName = prefs.getString('staffName');
        String? staffId = prefs.getString('staffId');
        String? staffJobRole = prefs.getString('staffJobRole');

        await db.collection("LOGINS").doc(adminId).set(
            {
              'MOBILE': _mobileNumber,
              'OTP': _otp,
              'DESIGNATION': 'Finance Manager',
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
        financePro.getRouteDetails();
        // Navigate with mounted check
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => DashboardScreenForFinanceManager(staffName: staffName,jobRole: staffJobRole,staffId: staffId,)),

          );
        }
      } catch (e) {
        print("Error updating login data: $e");
      }
    } else {

    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }



}
