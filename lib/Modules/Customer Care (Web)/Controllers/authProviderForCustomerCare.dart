import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashierMainHome_screen.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:riviere/utils/env_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../views/HomeScreen_CustomerCare.dart';

class AuthProviderForCustomerCare with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool _isOtpSent = false;

  // Future<void> deleteByRouteNumbers() async {
  //   try {
  //     final List<String> routeNumbers = ['7580', '7546'];
  //
  //     for (String collectionName in ['CUSTOMERS', 'SERVICE_AGREEMENTS']) {
  //       for (String route in routeNumbers) {
  //         final querySnapshot = await db
  //             .collection(collectionName)
  //             .where('ROUTE_NUMBER', isEqualTo: route)
  //             .get();
  //
  //         if (querySnapshot.docs.isEmpty) {
  //           debugPrint("No documents found in $collectionName for route $route");
  //           continue;
  //         }
  //
  //         WriteBatch batch = db.batch();
  //         int counter = 0;
  //
  //         for (var doc in querySnapshot.docs) {
  //           batch.delete(doc.reference);
  //           counter++;
  //
  //           if (counter == 400) {
  //             await batch.commit();
  //             batch = db.batch();
  //             counter = 0;
  //           }
  //         }
  //
  //         if (counter > 0) {
  //           await batch.commit();
  //         }
  //
  //         debugPrint("✅ Deleted ${querySnapshot.docs.length} docs from $collectionName where ROUTE_NUMBER == $route");
  //       }
  //     }
  //
  //     debugPrint("🎯 Deletion process completed successfully.");
  //   } catch (e, st) {
  //     debugPrint("❌ Error deleting documents: $e");
  //     debugPrint(st.toString());
  //   }
  // }

  bool get isOtpSent => _isOtpSent;
  String _mobileNumber = '';
  String adminId = 'CCLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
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
    final session = FirestoreLogger.I.startSession(
      functionName: 'sendOTP',
    );
    if (_isLoading) {
      session.end();
      return;
    }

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
      session.end();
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
      session.end();
      return;
    }

    // 🔹 Check if the number exists in AdminUsers collection and has ADMIN designation
    final QuerySnapshot adminSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Call center team")
        .get();
    session.trackRead('STAFF_DETAILS', 'get', adminSnapshot.docs.length);

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not an Customer Care"),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      session.end();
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
      session.end();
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
    session.end();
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
              'DESIGNATION': 'Customer Care',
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
            MaterialPageRoute(builder: (context) => HomeScreen_CustomerCare()),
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

  ///customer care logins-----
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false;

  togglePasswordVisible() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  Future<Map<String, String>> loginCustomerCare(
      String name, String password) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loginCustomerCare',
    );
    try {
      final trimmedName = name.trim();
      print(trimmedName);

      CollectionReference users = db.collection('STAFF_DETAILS');
      // 1. Query by STAFF_USER_NAME
      QuerySnapshot querySnapshot = await users
          .where('STAFF_USER_NAME', isEqualTo: trimmedName)
          .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care")
          .limit(1)
          .get();
      session.trackRead('STAFF_DETAILS', 'get', querySnapshot.docs.length);

      // 2. Fallback query by STAFF_NAME for legacy staff
      if (querySnapshot.docs.isEmpty) {
        querySnapshot = await users
            .where('STAFF_NAME', isEqualTo: trimmedName)
            .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care")
            .limit(1)
            .get();
        session.trackRead('STAFF_DETAILS', 'get', querySnapshot.docs.length);
      }

      if (querySnapshot.docs.isEmpty) {
        print("Customer care user not found");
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
        SharedPreferences prefs = await SharedPreferences.getInstance();

        String staffUserName = (data["STAFF_USER_NAME"] ?? '').toString().trim();
        String firstName = data.containsKey("FIRST_NAME")
            ? (data["FIRST_NAME"] ?? "").toString().trim()
            : "";

        String displayName = staffUserName.isNotEmpty
            ? staffUserName
            : (firstName.isNotEmpty
                ? firstName
                : (data["STAFF_NAME"] ?? name).toString());
        prefs.setString('user_name', displayName);
        prefs.setString('password', storedPassword);
        prefs.setString('Designation', userDoc["STAFF_JOB_ROLE"] ?? "Customer Care");
        prefs.setString('Designation_id', userDoc["STAFF_JOB_ROLE_ID"] ?? "");
        prefs.setString('phone', userDoc["STAFF_PHONE_NUMBER"] ?? "");
        prefs.setString('id', userDoc["STAFF_ID"] ?? userDoc.id);

        if (userDoc["STAFF_JOB_ROLE"] == "Customer Care") {
          prefs.setString('hotelID', userDoc.id);
          prefs.setString('hotelName', (data["STAFF_NAME"] ?? displayName).toString());
          prefs.setString('hotelPhone', userDoc["STAFF_PHONE_NUMBER"] ?? "");
        }
        print({
          "status": "Login successful!",
          "designation": userDoc["STAFF_JOB_ROLE"]
        });

        return {
          "status": "Login successful!",
          "designation": userDoc["STAFF_JOB_ROLE"]
        };
      } else {
        return {"status": "Incorrect password!", "designation": ""};
      }
    } catch (e) {
      return {"status": "Error: ${e.toString()}", "designation": ""};
    } finally {
      session.end();
    }
  }

  Future<String> customerCareAuthorization(String name, String password) async {
    Map<String, String> result = await loginCustomerCare(name, password);
    if (result["status"] == "Login successful!") {
      return "Login Success";
    } else {
      return "Login Failed";
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }
}
