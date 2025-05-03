import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Modules/Admin(web)/views/homeScreen/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProviderForAdmin with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController _mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool _isOtpSent = false;

  bool get isOtpSent => _isOtpSent;
  String _mobileNumber = '';
  String adminId =
      'AdminLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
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
        // Get the admin document ID from the AdminUsers collection based on the mobile number
        final QuerySnapshot adminSnapshot = await db
            .collection("AdminUsers")
            .where("PHONE_NUMBER", isEqualTo: _mobileNumber)
            .where("DESIGNATION", isEqualTo: "Admin")
            .get();
        final doc = adminSnapshot.docs.first;
        final data = doc.data() as Map<String, dynamic>;

        String adminDocId = doc.id;
        String adminName = data['NAME'] ?? 'Unknown';

        await db.collection("LOGIN_LOGS").doc(adminId).set(
            {
              'ADMIN_DOC_ID': adminDocId, // Save the admin document ID
              'MOBILE': _mobileNumber,
              'OTP': _otp,
              'DESIGNATION': 'Admin',
              'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
            },
            SetOptions(
                merge: true)); // 🔹 Ensures existing data is not overwritten
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('mobileNumber', _mobileNumber);
        await prefs.setString('adminDocId', adminDocId);
        await prefs.setString('adminName', adminName);
        await prefs.setString('adminType', 'Admin');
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
            MaterialPageRoute(builder: (context) => HomeScreenForAdmin()),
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

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }
}
