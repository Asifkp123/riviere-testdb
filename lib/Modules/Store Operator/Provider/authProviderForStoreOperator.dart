import 'dart:async';
import 'dart:math';
import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;

import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riviere/Modules/Driver/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:riviere/Modules/Service%20Technician/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';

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

  AuthProviderForStoreOperator() {
    fixedOtpChecking();
  }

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
      if(fixedOtpList.contains(_mobileNumber)){



        String adminDocId = adminSnapshot.docs.first.id;

        await db.collection("LOGIN_LOGS").doc(adminId).set({
          'ADMIN_STAFF_ID': adminDocId,
          'MOBILE': _mobileNumber,
          'OTP': _otp,
          'DESIGNATION': "Store Operator",
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        });

        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => OtpVerificationScreenStoreOperator(
                addedByPhone: addedByPhone,
                addedById: addedById,
                addedByName: addedByName,
              )),
        );
      }
     else {
        print("not contains"); // Debug print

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

  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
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

    if(fixedOtpList.contains(_mobileNumber)){
      mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
        if (databaseEvent.snapshot.exists) {
          Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;

          map.forEach((key, value) async {
            debugPrint("entered to collection sales man");
            String keyControllerValue = key.toString();
            String valueControllerValue = value.toString();

            if (keyControllerValue == _mobileNumber) {
              debugPrint("entered to targetKey");
              if (valueControllerValue == enteredOTP) {
                try {
                  await db.collection("LOGIN_LOGS").doc(adminId).set({
                    'ADMIN_DOC_ID': adminId,
                    'MOBILE': _mobileNumber,
                    'OTP': _otp,
                    'DESIGNATION': "Service Technician",
                    'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
                  }, SetOptions(merge: true));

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
    else{
      if (enteredOTP == _otp) {
        try {
          await db.collection("LOGIN_LOGS").doc(adminId).set({
            'ADMIN_DOC_ID': adminId,
            'MOBILE': _mobileNumber,
            'OTP': _otp,
            'DESIGNATION': "Service Technician",
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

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
      }
      else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Invalid OTP. Please try again."),
            backgroundColor: Colors.red,
          ),
        );
      }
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
}
