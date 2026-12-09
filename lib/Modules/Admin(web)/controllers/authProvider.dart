import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/homeScreen/home_screen.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:riviere/utils/env_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'admin_controllers.dart';
import 'admin_web_controller.dart';

class AuthProviderForAdmin with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  final TextEditingController otpController = TextEditingController();
  bool _isOtpSent = false;
  bool get isOtpSent => _isOtpSent;
  String _mobileNumber = '';
  String adminId = 'AdminLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String _otp = '';
  int _otpValidity = 30;
  Timer? _timer;
  bool _canResendOtp = true;
  bool _isLoading = false;
  List<String> fixedOtpList = [];

  bool get canResendOtp => _canResendOtp;
  bool get isLoading => _isLoading;
  String get mobileNumber => _mobileNumber;
  String get formattedTime => _otpValidity.toString();

  void notifyOtpSendValue(bool value) {
    _isOtpSent = value;
    _isLoading = false;
    notifyListeners();
  }

  void updateMobileNumber(String number) {
    _mobileNumber = number;
    notifyListeners();
  }

  void updateOTP(String otpValue) {
    otpController.text = otpValue;
    notifyListeners();
  }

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

  String _generateOTP() {
    final Random random = Random();
    return (100000 + random.nextInt(900000)).toString();
  }

  Future<void> sendOTP(BuildContext context) async {
    final timestamp = DateTime.now().toString();
    print("=== sendOTP() CALLED at $timestamp ===");
    print("Mobile Number: $_mobileNumber");
    if (_isLoading) {
      print("⚠️ Already loading, returning...");
      return;
    }
    _isLoading = true;
    notifyListeners();

    if (!_canResendOtp) {
      print("❌ Cannot resend OTP yet. Wait $_otpValidity seconds");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please wait $_otpValidity seconds before requesting new OTP"),
          backgroundColor: Colors.orange,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    if (_mobileNumber.isEmpty) {
      print("❌ Mobile number is empty");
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

    print("Checking if admin exists in database...");
    final session = FirestoreLogger.I.startSession(functionName: 'sendOTP');
    final QuerySnapshot adminSnapshot = await db
        .collection("ADMINS")
        .where("ADMIN_PHONE", isEqualTo: _mobileNumber)
        .limit(1)
        .get();
    session.trackRead('ADMINS', 'query', adminSnapshot.docs.length);
    session.end();

    if (adminSnapshot.docs.isEmpty) {
      print("❌ Admin not found in database");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not an ADMIN"),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    print("✅ Admin found in database");
    _otp = _generateOTP();
    final otpTimestamp = DateTime.now().toString();
    print("🔐 Generated OTP: $_otp at $otpTimestamp");
    otpController.clear();
    _startTimer();
    print("Starting OTP timer...");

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
      _isOtpSent = true;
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

      print("Sending OTP via API...");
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
        final successTime = DateTime.now().toString();
        print("✅ OTP SENT SUCCESSFULLY at $successTime!");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("OTP sent successfully!"),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        print("❌ Failed to send OTP. Status: ${response.statusCode}");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to send OTP"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print("❌ Error sending OTP: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error sending OTP: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      _isLoading = false;
      _isOtpSent = true;
      final completedTime = DateTime.now().toString();
      print("OTP send process completed at $completedTime. isOtpSent: $_isOtpSent");
      notifyListeners();
    }
  }

  Future<void> fixedOtpChecking() async {
    fixedOtpList.clear();
    final snapshot = await mRoot.child("FIXED_OTP").get();
    if (snapshot.exists) {
      Map<dynamic, dynamic> map = snapshot.value as Map;
      fixedOtpList.addAll(map.keys.map((key) => key.toString()));
    }
    notifyListeners();
  }

  Future<void> checkValueForKey(String targetKey, String pin, BuildContext context) async {
    _isLoading = true;
    notifyListeners();

    final snapshot = await mRoot.child("FIXED_OTP").get();
    if (snapshot.exists) {
      Map<dynamic, dynamic> map = snapshot.value as Map;
      String? value = map[targetKey]?.toString();

      if (value != null && value == pin) {
        await userAuthorizedForAdmin(targetKey, context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text("Invalid OTP. Please check your entered code"),
          ),
        );
        otpController.clear();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text("No fixed OTP found for this number"),
        ),
      );
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> userAuthorizedForAdmin(String? phoneNumber, BuildContext context) async {
    if (phoneNumber == null) return;
    final session = FirestoreLogger.I.startSession(
      functionName: 'userAuthorizedForAdmin',
    );
    try {
      final QuerySnapshot staffSnapshot = await db
          .collection("ADMINS")
          .where("ADMIN_PHONE", isEqualTo: phoneNumber)
          .limit(1)
          .get();
      session.trackRead('ADMINS', 'query', staffSnapshot.docs.length);

      if (staffSnapshot.docs.isNotEmpty) {
        final doc = staffSnapshot.docs.first;
        final Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString("ADMIN_PHONE", phoneNumber);
        String staffName = map["ADMIN_NAME"] ?? "";
        String staffPhone = map["ADMIN_PHONE"] ?? "";
        String adminDocId = doc.id;

        await prefs.setString('adminName', staffName);
        await prefs.setString('mobileNumber', staffPhone);
        await prefs.setString('adminDocId', adminDocId);

        try {
          await Provider.of<AdminProvider>(context, listen: false)
              .fetchAuthenticatedAdminPermissions(staffPhone);
        } catch (e) {
          print("Error pre-fetching admin permissions: $e");
        }

        callNextReplacement(
          HomeScreenForAdmin(
            addedByName: staffName,
            addedById: adminDocId,
            addedByPhone: staffPhone,
          ),
          context,
        );
      }
    } finally {
      session.end();
    }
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

    if (enteredOTP == _otp) {
      final session = FirestoreLogger.I.startSession(functionName: 'login');
      try {
        final QuerySnapshot adminSnapshot = await db
            .collection("ADMINS")
            .where("ADMIN_PHONE", isEqualTo: _mobileNumber)
            .limit(1)
            .get();
        session.trackRead('ADMINS', 'query', adminSnapshot.docs.length);

        if (adminSnapshot.docs.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Admin not found"),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        final doc = adminSnapshot.docs.first;
        final data = doc.data() as Map<String, dynamic>;
        String adminDocId = doc.id;
        String adminName = data['ADMIN_NAME'] ?? 'Unknown';

        await db.collection("LOGIN_LOGS").doc(adminId).set(
          {
            'ADMIN_DOC_ID': adminDocId,
            'MOBILE': _mobileNumber,
            'OTP': _otp,
            'DESIGNATION': 'Admin',
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true),
        );
        session.trackWrite('LOGIN_LOGS', adminId, 1);

        SharedPreferences prefs = await SharedPreferences.getInstance();
        // final adWebPro = Provider.of<AdminWebProvider>(context);
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('mobileNumber', _mobileNumber);
        await prefs.setString('adminDocId', adminDocId);
        await prefs.setString('adminName', adminName);
        await prefs.setString('adminType', 'Admin');
        otpController.clear();

        try {
          await Provider.of<AdminProvider>(context, listen: false)
              .fetchAuthenticatedAdminPermissions(_mobileNumber);
        } catch (e) {
          print("Error pre-fetching admin permissions in login: $e");
        }

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login successful!"),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );

        // adWebPro.fetchInitialEnquiries(
        //   DateTime.now().subtract(Duration(
        //     hours: DateTime.now().hour,
        //     minutes: DateTime.now().minute,
        //     seconds: DateTime.now().second,
        //   )),
        //   DateTime.now(),
        // );

        await Future.delayed(const Duration(milliseconds: 500));
        if (context.mounted) {
          callNextReplacement(
            HomeScreenForAdmin(
              addedById: adminDocId,
              addedByPhone: _mobileNumber,
              addedByName: adminName,
            ),
            context,
          );
        }
      } catch (e) {
        session.trackError(e.toString());
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error updating login data: $e"),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        session.end();
      }
    } else {

    }
  }

  Future<bool> checkadminExist(String phone) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkadminExist',
    );
    try {
      var D = await db
          .collection("ADMINS")
          .where("ADMIN_PHONE", isEqualTo: phone)
          .limit(1)
          .get();
      session.trackRead('ADMINS', 'query', D.docs.length);
      return D.docs.isNotEmpty;
    } finally {
      session.end();
    }
  }

  void callNextReplacement(Widget screen, BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }
}
