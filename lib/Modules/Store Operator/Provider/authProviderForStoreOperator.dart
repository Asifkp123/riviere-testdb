import 'dart:async';
import 'dart:math';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;

import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Driver/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:riviere/Modules/Service%20Technician/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProviderForStoreOperator with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  String _mobileNumber = '';
  String adminId = 'SOlogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String _otp = '';
  int _otpValidity = 60;
  Timer? _timer;
  SmsQuery query = SmsQuery();
  Timer? _smsTimer;
  bool _canResendOtp = true;
  bool _isLoading = false;
  bool _isConnected = true;
  bool get isConnected => _isConnected;
  Timer? _connectivityTimer;
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  AuthProviderForSE() {
    otpController = TextEditingController();
    initConnectivity();
  }

  void initConnectivity() {
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
      _checkConnectivity();
    });

    // Check connectivity every 30 seconds
    _connectivityTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      _checkConnectivity();
    });
  }

  Future<void> _checkConnectivity() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      final isConnected = result.isNotEmpty && result[0].rawAddress.isNotEmpty;

      if (isConnected != _isConnected) {
        _isConnected = isConnected;
        if (_isConnected) {
          // Restart SMS listener and timer when connection is restored
          startSmsListener();
          if (_otp.isNotEmpty && !_canResendOtp) {
            _startTimer();
          }
        }
        notifyListeners();
      }
    } on SocketException catch (_) {
      if (_isConnected) {
        _isConnected = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    print("Disposing timers..."); // Debug print
    _timer?.cancel();
    _smsTimer?.cancel();
    _connectivityTimer?.cancel();
    _connectivitySubscription?.cancel();
    otpController.dispose();
    super.dispose();
  }

  String get mobileNumber => _mobileNumber;
  String get formattedTime => _otpValidity.toString();
  bool get canResendOtp => _canResendOtp;
  bool get isLoading => _isLoading;

  void updateMobileNumber(String number) {
    _mobileNumber = number;
    notifyListeners();
  }

  void updateOTP(String otpValue) {
    otpController.text = otpValue;
    notifyListeners();
  }

  void _startTimer() {
    print("Starting timer..."); // Debug print
    _otpValidity = 60;
    _canResendOtp = false;
    notifyListeners();

    _timer?.cancel(); // Cancel any existing timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // print("Timer tick: $_otpValidity"); // Debug print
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

  Future<void> sendOTP(BuildContext context, String addedById,
      String addedByName, String addedByPhone) async {
    if (_isLoading) return; // Prevent multiple taps

    if (!_isConnected) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              "No internet connection. Please check your connection and try again."),
          backgroundColor: Colors.orange,
        ),
      );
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
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Store Operator")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text("Mobile number not found or You are not a Store Operator"),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      String generatedOTP = _generateOTP();
      _otp = generatedOTP;
      print("Generated OTP: $_otp"); // Debug print

      String template =
          "OTP+for+your+mobile+number+verification+is+$_otp.Spinecodes";

      final uri = Uri.parse('https://m1.sarv.com/api/v2.0/sms_campaign.php'
          '?token=140634824266559c35cb5aa4.81948085'
          '&user_id=76595417'
          '&route=TR'
          '&template_id=13908'
          '&sender_id=SPINEO'
          '&language=EN'
          '&template=$template'
          '&contact_numbers=$_mobileNumber');

      print("API URL: $uri"); // Debug print

      final response = await http.get(uri);
      print("API Response: ${response.body}"); // Debug print

      if (response.statusCode == 200) {
        // Start timer immediately after successful OTP send
        _startTimer();
        String adminDocId = adminSnapshot.docs.first.id;

        await db.collection("LOGIN_LOGS").doc(adminId).set({
          'ADMIN_STAFF_ID': adminDocId,
          'MOBILE': _mobileNumber,
          'OTP': _otp,
          'DESIGNATION': "Store Operator",
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        });

        // Start SMS listener before navigation
        startSmsListener();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("OTP sent successfully!"),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => OtpVerificationScreenStoreOperator(
                    addedByPhone: addedByPhone,
                    addedById: addedById,
                    addedByName: addedByName,
                  )),
        );
      } else {
        throw Exception('HTTP Error: ${response.statusCode}');
      }
    } catch (e) {
      print("Error sending OTP: $e"); // Debug print
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error sending OTP: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login(BuildContext context, String addedById, String addedByName,
      String addedByPhone) async {
    if (_isLoading) return; // Prevent multiple taps

    if (!_isConnected) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              "No internet connection. Please check your connection and try again."),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    _isLoading = true;
    notifyListeners();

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

    String enteredOTP = otpController.text;

    if (enteredOTP.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter the full 6-digit OTP"),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    if (enteredOTP == _otp) {
      try {
        await db.collection("LOGIN_LOGS").doc(adminId).set({
          'ADMIN_DOC_ID': adminId,
          'MOBILE': _mobileNumber,
          'OTP': _otp,
          'DESIGNATION': "Service Technician",
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        await saveLoginInfo(context, addedById, addedByName, addedByPhone);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => NavBar_storeOparator(
                    addedByPhone: addedByPhone,
                    addedById: addedById,
                    addedByName: addedByName,
                  )),
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login successful!"),
            backgroundColor: Colors.green,
          ),
        );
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
    _isLoading = false;
    notifyListeners();
  }

  void startSmsListener() async {
    final permission = await Permission.sms.request();
    if (permission.isGranted) {
      try {
        _smsTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
          try {
            final messages = await query.querySms(
              kinds: [SmsQueryKind.inbox],
              count: 1,
            );

            if (messages.isNotEmpty) {
              final latestMessage = messages.first;
              if (latestMessage?.body != null) {
                final otp = _extractOtpFromMessage(latestMessage.body!);
                if (otp != null && otp == _otp) {
                  print(
                      "SMS OTP matched: $otp"); // Safe logging with null check
                  updateOTP(otp);
                  _smsTimer?.cancel();
                }
              }
            }
          } catch (e, stackTrace) {
            print("SMS Query Error: ${e.toString()}");
            print("Stack trace: $stackTrace");
          }
        });
      } catch (e, stackTrace) {
        print("SMS Listener Error: ${e.toString()}");
        print("Stack trace: $stackTrace");
      }
    } else {
      print("SMS Permission status: ${permission.toString()}");
    }
  }

  String? _extractOtpFromMessage(String? message) {
    if (message == null) {
      print("Received null message for OTP extraction");
      return null;
    }

    try {
      RegExp regExp = RegExp(r'\b\d{6}\b');
      final match = regExp.firstMatch(message);
      final otp = match?.group(0);
      if (otp != null) {
        print("Successfully extracted OTP from message");
      }
      return otp;
    } catch (e, stackTrace) {
      print("Error extracting OTP: ${e.toString()}");
      print("Stack trace: $stackTrace");
      return null;
    }
  }

  StaffDetailsClass? currentStaffDetails;
  Future<bool> saveLoginInfo(BuildContext context, String userId,
      String userName, String userPhone) async {
    try {
      String mobileNumber = mobileController.text.trim();

      if (mobileNumber.isEmpty) {
        return false;
      }

      QuerySnapshot staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: mobileNumber)
          .where('STAFF_JOB_ROLE', isEqualTo: "Store Operator")
          .get();

      if (staffSnapshot.docs.isEmpty) {
        print("ERROR: No staff found with this mobile number");
        return false;
      }

      Map<String, dynamic> staffData =
          staffSnapshot.docs.first.data() as Map<String, dynamic>;

      // Check if account is deactivated
      if (staffData['isDeactivated'] == true) {
        print("ERROR: Store operator account is deactivated");
        return false;
      }

      StaffDetailsClass staffDetails = StaffDetailsClass(
          staffData['STAFF_JOB_ROLE'] ?? '',
          staffSnapshot.docs.first.id,
          staffData['STAFF_REGION'] ?? '',
          staffData['STAFF_REGION_ID'] ?? '',
          staffData['STAFF_EMPLOYEE_ID'] ?? '',
          staffData['STAFF_EMIRATES_ID'] ?? '',
          staffData['STAFF_NAME'] ?? '',
          staffData['STAFF_IMAGE'] ?? '',
          staffData['STAFF_PHONE_NUMBER'] ?? '',
          staffData['STAFF_WHATSAPP_NUMBER'] ?? '',
          List<String>.from(staffData['STAFF_ROUTE'] ?? []),
          List<String>.from(staffData['STAFF_ROUTE_ID'] ?? []),
          staffData['ACTIVE_CUSTOMER'] ?? '',
          isDeactivated: staffData['isDeactivated'] ?? false);

      // Set current staff details
      currentStaffDetails = staffDetails;

     SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('staffPhoneNumber', mobileNumber);
    await prefs.setString('staffRegionId', staffDetails.staffRegionId);
    await prefs.setString('staffRegionName', staffDetails.staffRegion);
    await prefs.setString('staffName', staffDetails.staffName);
    await prefs.setString('staffImage', staffDetails.staffImage);
    await prefs.setString('staffId', staffDetails.staffId);
    await prefs.setString('userId', userId);
    await prefs.setString('userName', userName);
    await prefs.setString('userPhone', userPhone);

      print("Logged-in Store Operator Details");
      print("Phone Number: ${staffDetails.staffPhoneNumber}");
      print("Name: ${staffDetails.staffName}");
      print("Job Role: ${staffDetails.staffJobRole}");
      print("Region ID: ${staffDetails.staffRegionId}");

      notifyListeners();
      return true;
    } catch (e) {
      print('Error saving login information: $e');
      return false;
    }
  }

  // Add this to your AuthProviderForStoreOperator class
  Future<void> logout() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.clear(); // Clears all data in SharedPreferences

      // Reset controllers and state
      mobileController.clear();
      otpController.clear();
      // Reset any other state variables as needed
      _isLoading = false;

      notifyListeners();
      print("Logout successful - SharedPreferences cleared");
    } catch (e) {
      print("Error during logout: $e");
    }
  }

// Add this method to show a logout confirmation dialog
  void logOutAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Logout"),
          content: Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop(); // Close the dialog

                // Execute logout
                await logout();

                // Navigate back to login screen
                // Navigator.of(context).pushNamedAndRemoveUntil(
                //   '/login', // Replace with your login route name
                //   (route) => false, // This removes all previous routes
                // );

                // Alternative navigation if you're not using named routes
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => LoginScreenForStoreOperator(
                        addedById: '', addedByName: '', addedByPhone: ''),
                  ),
                  (route) => false,
                );
              },
              child: Text(
                "Logout",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
