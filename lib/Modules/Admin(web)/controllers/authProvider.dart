import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Modules/Admin(web)/views/homeScreen/home_screen.dart';
import 'package:http/http.dart' as http;

class AuthProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final TextEditingController _mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  List<TextEditingController> otpControllers =
      List.generate(6, (_) => TextEditingController());

  String _mobileNumber = '';
  String adminId = 'admin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String _otp = '';
  int _otpValidity = 60; // OTP expiry in seconds

  String get mobileNumber => _mobileNumber;
  String get formattedTime => _otpValidity.toString();

  void updateMobileNumber(String number) {
    _mobileNumber = number;
    notifyListeners();
  }

  void updateOTP(String otpValue) {
    _otp = otpValue;
    notifyListeners();
  }

  // 🔹 Generate a random 6-digit OTP
  String _generateOTP() {
    final Random random = Random();
    return (100000 + random.nextInt(900000)).toString(); // 6-digit OTP
  }

  // 🔹 Send OTP (Stores in Firestore)
  Future<void> sendOTP() async {
    if (_mobileNumber.isEmpty) return;

    String generatedOTP = _generateOTP();
    _otp = generatedOTP;
    List<String> otpDigits = generatedOTP.split('');

    // Update each OTP field
    for (int i = 0; i < otpDigits.length; i++) {
      otpControllers[i].text = otpDigits[i];
    }

    _otpValidity = 60;
    notifyListeners();

    try {
      await _firestore.collection("AdminUser").doc(adminId).set({
        'mobile': _mobileNumber,
        'otp': generatedOTP,
        'timestamp': FieldValue.serverTimestamp(),
      });

      print("OTP Sent: $generatedOTP"); // Debugging purpose
    } catch (e) {
      print("Error sending OTP: $e");
    }
  }

  // 🔹 Validate OTP & Navigate to Next Screen
  Future<void> login(BuildContext context) async {
    if (_mobileNumber.isEmpty || _otp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter all fields"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // Get stored OTP from Firestore
      DocumentSnapshot snapshot =
          await _firestore.collection("AdminUser").doc(adminId).get();

      if (snapshot.exists && snapshot.get('otp') == _otp) {
        // Navigate to Home Screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreenForAdmin()),
        );

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login successful!"),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Invalid OTP. Please try again."),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error logging in: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // OTP FUNCTION......
  final String apiKey =
      "YHmNGfnWXjdKx5q081a4kRhDCPL7oVAJbyMTciQF26UIEOeSB9pX1IAwGNcBKPQbUi9OyHmVktofxT3Z";
  int generateOtp() {
    int min = 100000;
    int max = 999999;
    Random random = Random();
    return min + random.nextInt(max - min);
  }

  Future<void> sentOtp(String phoneNumber) async {
    int otp = generateOtp();

    final uri = Uri.parse("https://www.fast2sms.com/dev/bulkV2");

    // HTTP Post Request
    final response = await http.post(uri, headers: {
      'authorization': apiKey,
    }, body: {
      'sender_id': 'FSTSMS',
      'message': 'Your OTP is $otp',
      'language': 'english',
      'route': '4',
      'numbers': phoneNumber,
    });
    if (response.statusCode == 200) {
      print('OTP sent successfully!');
    } else {
      print('Failed to send OTP: ${response.body}');
    }
  }
}
