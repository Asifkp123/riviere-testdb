import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/utils/env_config.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/home_page_customercare_manager.dart';

class AuthProviderForCustomerCareManager with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool _isOtpSent = false;

  bool get isOtpSent => _isOtpSent;
  String _mobileNumber = '';
  String adminId =
      'CCMLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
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
        .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care Manager")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text("Mobile number not found or not an Customer Care Manager"),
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
              'DESIGNATION': 'Customer Care Manager',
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
            MaterialPageRoute(
                builder: (context) => HomePageForCustomerCareManager()),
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

  ///Customer Care Manager username/password login methods-----
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false;

  togglePasswordVisible(){
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  Future<Map<String, String>> loginCustomerCareManager(String name, String password) async {
    try {
      final trimmedName = name.trim();
      print(trimmedName);

      CollectionReference users = db.collection('STAFF_DETAILS');
      QuerySnapshot querySnapshot = await users
          .where('STAFF_USER_NAME', isEqualTo: trimmedName)
          .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care Manager")
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        querySnapshot = await users
            .where('STAFF_NAME', isEqualTo: trimmedName)
            .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care Manager")
            .limit(1)
            .get();
      }

      if (querySnapshot.docs.isEmpty) {
        print("Customer Care Manager not found");
        return {"status": "User Name not found!", "designation": ""};
      }

      var userDoc = querySnapshot.docs.first;
      final data = userDoc.data() as Map<String, dynamic>;
      if (data["STATUS"] == "INACTIVE" ||
          data["ACTIVE_CUSTOMER"] == "NO" ||
          data["IS_DEACTIVATED"] == true) {
        return {"status": "Your account has been deactivated. Please contact admin.", "designation": ""};
      }
      String storedPassword = (userDoc['STAFF_PASSWORD'] ?? '').toString();

      if (password == storedPassword) {
        String staffUserName = (data["STAFF_USER_NAME"] ?? '').toString().trim();
        String firstName = data.containsKey("FIRST_NAME")
            ? (data["FIRST_NAME"] ?? "").toString().trim()
            : "";

        String displayName = staffUserName.isNotEmpty
            ? staffUserName
            : (firstName.isNotEmpty
                ? firstName
                : (data["STAFF_NAME"] ?? name).toString());

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('user_name', displayName);
        prefs.setString('password', storedPassword);
        prefs.setString('Designation', userDoc["STAFF_JOB_ROLE"] ?? "Customer Care Manager");
        prefs.setString('Designation_id', userDoc["STAFF_JOB_ROLE_ID"] ?? "");
        prefs.setString('phone', userDoc["STAFF_PHONE_NUMBER"] ?? "");
        prefs.setString('id', userDoc["STAFF_ID"] ?? userDoc.id);

        if (userDoc["STAFF_JOB_ROLE"] == "Customer Care Manager") {
          prefs.setString('ID', userDoc.id);
          prefs.setString('Name', (data["STAFF_NAME"] ?? displayName).toString());
          prefs.setString('Phone', userDoc["STAFF_PHONE_NUMBER"] ?? "");
        }
        print({"status": "Login successful!", "designation": userDoc["STAFF_JOB_ROLE"]});

        return {
          "status": "Login successful!", "designation": userDoc["STAFF_JOB_ROLE"]
        };

      } else {
        return {"status": "Incorrect password!", "designation": ""};
      }
    } catch (e) {
      return {"status": "Error: ${e.toString()}", "designation": ""};
    }
  }

  Future<String> customerCareManagerAuthorization(String name, String password) async {
    Map<String, String> result = await loginCustomerCareManager(name, password);
    if(result["status"] == "Login successful!"){
      return "Login Success";
    } else {
      return "Login Failed";
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
