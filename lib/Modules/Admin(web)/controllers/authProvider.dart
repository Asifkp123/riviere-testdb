import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/homeScreen/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();

    if (!_canResendOtp) {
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

    final QuerySnapshot adminSnapshot = await db
        .collection("AdminUsers")
        .where("PHONE_NUMBER", isEqualTo: _mobileNumber)
        .where("DESIGNATION", isEqualTo: "Admin")
        .get();

    if (adminSnapshot.docs.isEmpty) {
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

    _otp = _generateOTP();
    otpController.clear();
    _startTimer();
    try {
    String apiUrl =
        'https://m1.sarv.com/api/v2.0/sms_campaign.php?token=140634824266559c35cb5aa4.81948085&user_id=76595417&route=TR&template_id=13908&sender_id=SPINEO&language=EN&template=OTP+for+your+mobile+number+verification+is+$_otp.Spinecodes&contact_numbers=$_mobileNumber';

    final dio = Dio();
    final response = await dio
        .get("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$apiUrl");


    if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("OTP sent successfully!"),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to send OTP"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error sending OTP: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      _isLoading = false;
      _isOtpSent = true;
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
print(phoneNumber);
print("phoneNumberphoneNumber");
    // final adWebPro = Provider.of<AdminWebProvider>(context);

    final QuerySnapshot staffSnapshot = await db
        .collection("AdminUsers")
        .where("PHONE_NUMBER", isEqualTo: phoneNumber)
        .where("DESIGNATION", isEqualTo: "Admin")
        .get();

    if (staffSnapshot.docs.isNotEmpty) {
      print("here1111111111111");
      final doc = staffSnapshot.docs.first;
      final Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString("PHONE_NUMBER", phoneNumber);
      String staffName = map["NAME"] ?? "";
      String staffPhone = map["PHONE_NUMBER"] ?? "";
      String adminDocId = doc.id;
      String staffJobRole = map["DESIGNATION"] ?? "";

      await prefs.setString('adminName', staffName);
      await prefs.setString('mobileNumber', staffPhone);
      await prefs.setString('adminType', staffJobRole);
      await prefs.setString('adminDocId', adminDocId);
      // adWebPro.fetchInitialEnquiries(
      //   DateTime.now().subtract(Duration(
      //     hours: DateTime.now().hour,
      //     minutes: DateTime.now().minute,
      //     seconds: DateTime.now().second,
      //   )),
      //   DateTime.now(),
      // );

      callNextReplacement(
        HomeScreenForAdmin(
          addedByName: staffName,
          addedById: adminDocId,
          addedByPhone: staffPhone,
        ),
        context,
      );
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
      try {
        final QuerySnapshot adminSnapshot = await db
            .collection("AdminUsers")
            .where("PHONE_NUMBER", isEqualTo: _mobileNumber)
            .where("DESIGNATION", isEqualTo: "Admin")
            .get();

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
        String adminName = data['NAME'] ?? 'Unknown';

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

        SharedPreferences prefs = await SharedPreferences.getInstance();
        // final adWebPro = Provider.of<AdminWebProvider>(context);
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('mobileNumber', _mobileNumber);
        await prefs.setString('adminDocId', adminDocId);
        await prefs.setString('adminName', adminName);
        await prefs.setString('adminType', 'Admin');
        otpController.clear();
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error updating login data: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } else {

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