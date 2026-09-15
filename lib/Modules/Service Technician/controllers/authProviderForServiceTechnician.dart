import 'dart:async';
import 'dart:math';
import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:riviere/Modules/Service%20Technician/views/loginScreen/loginScreenForServiceTechnician.dart';
import 'package:riviere/Modules/Service%20Technician/views/loginScreen/otpVerification_Screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/my_functions.dart';
import '../../../Providers/MainProvider.dart';
import '../../Riviere/Controllers/authProviderForRiviere.dart';
import '../../Riviere/Views/loginScreenForRiviere.dart';
import '../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../Salesman/views/loginScreen/loginScreenForSalesMan.dart';
import '../Providers/serviceTechnicianProvider.dart';

class AuthProviderForServiceTechnician with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  String _mobileNumber = '';
  String adminId = 'STlogin${DateTime
      .now()
      .microsecondsSinceEpoch
      .toString()}';

  String loginLogId =
      'STlogin${DateTime.now().microsecondsSinceEpoch.toString()}';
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
  List<String> fixedOtpList = [];
  String? packageName;
  String currentVersion = '';
  String buildNumber = "";
 String serviceTechinicianId = "";
  String serviceTechinicianName = "";
  String serviceTechinicianPhone = "";
  String serviceTechinicianEmployeeId = "";
  String  serviceTechinicianRegion = "";
  String serviceTechinicianRegionId = "";
  String serviceTechinicianRouteNumber = "";
  String serviceTechinicianDesignation = "";
  String serviceTechinicianPhoto = "";
  String serviceTechnicianFirstName = "";
  AuthProviderForSE() {
    lockApp();
    getPackageName();
    getAppVersion();
    fixedOtpChecking();
    otpController = TextEditingController();
    // initConnectivity();
  }

  // void initConnectivity() {
  //   _connectivitySubscription =
  //       _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
  //         _checkConnectivity();
  //       });
  //
  //   // Check connectivity every 30 seconds
  //   _connectivityTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
  //     _checkConnectivity();
  //   });
  // }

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


  // Future<void> sendOTP(BuildContext context) async {
  //   if (_isLoading) return; // Prevent multiple taps
  //
  //   if (!_isConnected) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text(
  //             "No internet connection. Please check your connection and try again."),
  //         backgroundColor: Colors.orange,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   if (!_canResendOtp) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(
  //             "Please wait $_otpValidity seconds before requesting new OTP"),
  //         backgroundColor: Colors.orange,
  //       ),
  //     );
  //     _isLoading = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   if (_mobileNumber.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please enter your mobile number"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     _isLoading = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   final QuerySnapshot adminSnapshot = await db
  //       .collection("STAFF_DETAILS")
  //       .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
  //       .where("STAFF_JOB_ROLE", isEqualTo: "Service Technician")
  //       .get();
  //
  //   if (adminSnapshot.docs.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text(
  //             "Mobile number not found or You are not a Service Technician"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     _isLoading = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   try {
  //     String generatedOTP = _generateOTP();
  //     _otp = generatedOTP;
  //     print("Generated OTP: $_otp"); // Debug print
  //
  //     String template =
  //         "OTP+for+your+mobile+number+verification+is+$_otp.Spinecodes";
  //
  //     final uri = Uri.parse('https://m1.sarv.com/api/v2.0/sms_campaign.php'
  //         '?token=140634824266559c35cb5aa4.81948085'
  //         '&user_id=76595417'
  //         '&route=TR'
  //         '&template_id=13908'
  //         '&sender_id=SPINEO'
  //         '&language=EN'
  //         '&template=$template'
  //         '&contact_numbers=$_mobileNumber');
  //
  //     print("API URL: $uri"); // Debug print
  //
  //     final response = await http.get(uri);
  //     print("API Response: ${response.body}"); // Debug print
  //
  //     if (response.statusCode == 200) {
  //       // Start timer immediately after successful OTP send
  //       _startTimer();
  //
  //       await db.collection("LOGINS").doc(adminId).set({
  //         'MOBILE': _mobileNumber,
  //         'OTP': generatedOTP,
  //         'DESIGNATION': "Service Technician",
  //         'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
  //       });
  //
  //       // Start SMS listener before navigation
  //       startSmsListener();
  //
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("OTP sent successfully!"),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //             builder: (context) => OtpVerificationScreenServiceTechnician()),
  //       );
  //     } else {
  //       throw Exception('HTTP Error: ${response.statusCode}');
  //     }
  //   } catch (e) {
  //     print("Error sending OTP: $e"); // Debug print
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text("Error sending OTP: $e"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }
  Future<void> sendOTP(BuildContext context) async {
    if (_isLoading) return; // Prevent multiple taps

    // if (!_isConnected) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text(
    //           "No internet connection. Please check your connection and try again."),
    //       backgroundColor: Colors.orange,
    //     ),
    //   );
    //   return;
    // }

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

    final QuerySnapshot serviceTechnicianSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Service Technician")
        .get();

    if (serviceTechnicianSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or You are not a servicetechnician"),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    final staffData = serviceTechnicianSnapshot.docs.first.data() as Map<String, dynamic>;
    if (staffData["STATUS"] == "INACTIVE" ||
        staffData["ACTIVE_CUSTOMER"] == "NO" ||
        staffData["IS_DEACTIVATED"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Your account has been deactivated. Please contact administrator."),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    String driverDocId = serviceTechnicianSnapshot.docs.first.id;

    try {
      // For fixed OTP users, skip SMS sending
      if (fixedOtpList.contains(_mobileNumber)) {
        await db.collection("LOGIN_LOGS").doc(loginLogId).set({
          'ADMIN_STAFF_ID': driverDocId,
          'MOBILE': _mobileNumber,
          'OTP': _otp,
          'DESIGNATION': "Service Technician",
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        });

        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => OtpVerificationScreenServiceTechnician(

              )),
        );
      } else {
        // Normal OTP flow for regular users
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

          await db.collection("LOGIN_LOGS").doc(loginLogId).set({
            'ADMIN_STAFF_ID': driverDocId,
            'MOBILE': _mobileNumber,
            'OTP': generatedOTP,
            'DESIGNATION': 'Service Technician',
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
                builder: (context) => OtpVerificationScreenServiceTechnician(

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
  // Future<void> login(BuildContext context) async {
  //   if (_isLoading) return; // Prevent multiple taps
  //
  //   if (!_isConnected) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text(
  //             "No internet connection. Please check your connection and try again."),
  //         backgroundColor: Colors.orange,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   if (_mobileNumber.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please enter your mobile number"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     _isLoading = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   String enteredOTP = otpController.text;
  //
  //   if (enteredOTP.length < 6) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please enter the full 6-digit OTP"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     _isLoading = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   if (enteredOTP == _otp) {
  //     try {
  //       await db.collection("LOGINS").doc(adminId).set({
  //         'MOBILE': _mobileNumber,
  //         'OTP': _otp,
  //         'DESIGNATION': "Service Technician",
  //         'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
  //       }, SetOptions(merge: true));
  //
  //       Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(
  //             builder: (context) => ServiceTechnicianHomeScreen()),
  //       );
  //
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("Login successful!"),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //     } catch (e) {
  //       print("Error updating login data: $e");
  //     }
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Invalid OTP. Please try again."),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }
  //   _isLoading = false;
  //   notifyListeners();
  // }
  Future<void> login(BuildContext context) async {
    print("rhbbhhfhfh");
    if (_isLoading) return;

    // if (!_isConnected) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text("No internet connection. Please check your connection and try again."),
    //       backgroundColor: Colors.orange,
    //     ),
    //   );
    //   return;
    // }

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

    String enteredOTP = otpController.text.trim();

    if (enteredOTP.length != 6) {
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

    try {
      print(_mobileNumber+"ddddddddddd");
      if (fixedOtpList.contains(_mobileNumber)) {
        bool otpValid = false;
        DatabaseEvent databaseEvent = await mRoot.child("FIXED_OTP").once();
        if (databaseEvent.snapshot.exists && databaseEvent.snapshot.value is Map) {
          Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;
          print("OTP for $_mobileNumber: ${map[_mobileNumber]}");
          // Convert the Firebase OTP to a string before comparison
          if (map[_mobileNumber].toString() == enteredOTP) {
            otpValid = true;
          } else {
            print("OTP comparison failed: ${map[_mobileNumber].toString()} != $enteredOTP");
          }
        }
        if (otpValid) {
          // Proceed with login
          await db.collection("LOGIN_LOGS").doc(loginLogId).set({
            'ADMIN_DOC_ID': loginLogId,
            'MOBILE': _mobileNumber,
            'OTP': enteredOTP,
            'DESIGNATION': "Service Technician",
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
          await userAuthorizedForServiceTechnician(_mobileNumber, context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Login successful!"),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.red,
              content: Text("Invalid OTP. Please check your entered code"),
            ),
          );
          otpController.clear();
        }
      }

      else {
        if (enteredOTP == _otp) {
          await db.collection("LOGINS").doc(adminId).set({
            'MOBILE': _mobileNumber,
            'OTP': _otp,
            'DESIGNATION': "Service Technician",
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

          await userAuthorizedForServiceTechnician(_mobileNumber, context);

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
          otpController.clear();
        }
      }
    } catch (e) {
      print("Error during login: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error during login: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  //
  // Future<void> userAuthorizedForServiceTechnician(
  //     String? phoneNumber, BuildContext context) async {
  //   final serviceTechnicianProvider = Provider.of<ServiceTechnicianProvider>(context, listen: false);
  //   final servicerequestController = Provider.of<Servicerequestcontrollers>(context, listen: false);
  //   serviceTechinicianId = "";
  //   serviceTechinicianName = "";
  //   serviceTechinicianPhone = "";
  //   serviceTechinicianEmployeeId = "";
  //   serviceTechinicianRegion = "";
  //   serviceTechinicianRegionId = "";
  //   serviceTechinicianRouteNumber = "";
  //   serviceTechinicianDesignation = "";
  //   serviceTechinicianPhoto = "";
  //
  //   debugPrint("Authorizing servicet with phone: $phoneNumber");
  //
  //
  //   final QuerySnapshot serviceTechnicianSnapshot = await db
  //       .collection("STAFF_DETAILS")
  //       .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
  //       .where("STAFF_JOB_ROLE", isEqualTo: "Service Technician")
  //       .get();
  //
  //   if (serviceTechnicianSnapshot.docs.isNotEmpty) {
  //     print("Found servicetechnican record");
  //     Map<dynamic, dynamic> map = serviceTechnicianSnapshot.docs.first.data() as Map;
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //
  //     serviceTechinicianId = map["STAFF_ID"] ?? "";
  //     serviceTechinicianName = map["STAFF_NAME"] ?? "";
  //     serviceTechinicianPhone = map["STAFF_PHONE_NUMBER"] ?? "";
  //     serviceTechinicianRegion = map["STAFF_REGION"] ?? "";
  //     serviceTechinicianRegionId = map["STAFF_REGION_ID"] ?? "";
  //     serviceTechinicianEmployeeId = map["STAFF_EMPLOYEE_ID"] ?? "";
  //     serviceTechinicianDesignation =  map["STAFF_JOB_ROLE"]??"";
  //     serviceTechinicianPhoto =  map["STAFF_IMAGE"]??"";
  //
  //     print("Loaded driver data:");
  //     print("ID: $serviceTechinicianId");
  //     print("Name: $serviceTechinicianName");
  //     print("Phone: $serviceTechinicianPhone");
  //     print("Region: $serviceTechinicianRegion");
  //     print("serviceTechinicianRegionId $serviceTechinicianRegionId");
  //     print("Employee ID: $serviceTechinicianEmployeeId");
  //     print("userimage $serviceTechinicianPhoto");
  //
  //     // Save all relevant driver data to SharedPreferences
  //     await prefs.setBool('isLoggedIn', true);
  //     prefs.setString('serviceTechnicianEmployeeId', serviceTechinicianEmployeeId);
  //     prefs.setString('serviceTechnicianphoneNumber', phoneNumber!);
  //     prefs.setString('region', serviceTechinicianRegion);
  //     prefs.setString('regionId', serviceTechinicianRegionId);
  //     prefs.setString('userId', serviceTechinicianId);
  //     prefs.setString('userName', serviceTechinicianName);
  //     prefs.setString('staff_phone', serviceTechinicianPhone);
  //     prefs.setString('job_role', map["STAFF_JOB_ROLE"]??"");
  //     prefs.setString('userimage', serviceTechinicianPhoto);
  //
  //     if (map.containsKey('STAFF_ROUTE')) {
  //       List<dynamic> staffRouteList = map['STAFF_ROUTE'] as List<dynamic>;
  //       if (staffRouteList.isNotEmpty) {
  //         serviceTechinicianRouteNumber = staffRouteList.first.toString();
  //       }
  //     }
  //     prefs.setString('route', serviceTechinicianRouteNumber);
  //     Position? position;
  //     try {
  //       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //       LocationPermission permission = await Geolocator.checkPermission();
  //
  //       if (permission == LocationPermission.denied) {
  //         permission = await Geolocator.requestPermission();
  //       }
  //
  //       if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
  //         position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  //
  //         // 🔁 Update Firestore with lat/lng
  //         await db.collection("STAFF_DETAILS").doc(serviceTechinicianId).update({
  //           "STAFF_LATITUDE": position.latitude,
  //           "STAFF_LONGITUDE": position.longitude,
  //         });
  //       } else {
  //         debugPrint("Location permission not granted");
  //       }
  //     } catch (e) {
  //       debugPrint("Error getting location: $e");
  //     }
  //     final mainPro = Provider.of<MainProvider>(context, listen: false);
  //     final now = DateTime.now();
  //     final firstDate = DateTime(now.year, now.month, now.day);
  //     final endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
  //     await servicerequestController.fetchAllServiceRequests(serviceTechinicianRegionId,'All','Facility',firstDate,endDate);
  //     mainPro.setServiceTechCategory('All');
  //     servicerequestController.toggleDateRowVisibilityHomeScreen();
  //     // bool loginSuccess = await serviceTechnicianProvider.checkServiceTechnicianLogin(context, serviceTechinicianPhone);
  //
  //     // if (loginSuccess) {
  //     servicerequestController.fetchServiceRequestCount(serviceTechinicianRouteNumber,serviceTechinicianRegionId);
  //     servicerequestController.fetchAndSetNotifications(serviceTechinicianRouteNumber,serviceTechinicianRegion);
  //       callNextReplacement(ServiceTechnicianHomeScreen(
  //         userPhone: serviceTechinicianPhone,
  //         userId: serviceTechinicianId,
  //         userName: serviceTechinicianName, userRouteNumber:serviceTechinicianRouteNumber, userRegionId: serviceTechinicianRegionId, userRegion: serviceTechinicianRegion, userDesignation: serviceTechinicianDesignation,userPhoto:serviceTechinicianPhoto
  //       ), context);
  //     // } else {
  //     //   ScaffoldMessenger.of(context).showSnackBar(
  //     //     const SnackBar(
  //     //       content: Text("Service Technician details not found!"),
  //     //       backgroundColor: Colors.red,
  //     //     ),
  //     //   );
  //     // }
  //   }
  // }

  Future<void> userAuthorizedForServiceTechnician(
      String? phoneNumber, BuildContext context) async {
    if (phoneNumber == null || phoneNumber.isEmpty) return;

    final serviceTechnicianProvider =
    Provider.of<ServiceTechnicianProvider>(context, listen: false);
    final serviceRequestController =
    Provider.of<Servicerequestcontrollers>(context, listen: false);
    final mainPro = Provider.of<MainProvider>(context, listen: false);

    debugPrint("Authorizing service technician with phone: $phoneNumber");

    final QuerySnapshot serviceTechnicianSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Service Technician")
        .get();

    if (serviceTechnicianSnapshot.docs.isEmpty) {
      debugPrint("No service technician found for $phoneNumber");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Service Technician details not found!"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final Map<String, dynamic> data =
    serviceTechnicianSnapshot.docs.first.data() as Map<String, dynamic>;
    if (data["STATUS"] == "INACTIVE" ||
        data["ACTIVE_CUSTOMER"] == "NO" ||
        data["IS_DEACTIVATED"] == true) {
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const LoginScreenForRiviere()),
          (Route<dynamic> route) => false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Your account has been deactivated. Please contact administrator."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    // Extract technician info
    final String serviceTechinicianId = data["STAFF_ID"] ?? "";
    final String serviceTechinicianName = data["STAFF_NAME"] ?? "";
    final String serviceTechinicianPhone = data["STAFF_PHONE_NUMBER"] ?? "";
    final String serviceTechinicianRegion = data["STAFF_REGION"] ?? "";
    final String serviceTechinicianRegionId = data["STAFF_REGION_ID"] ?? "";
    final String serviceTechinicianEmployeeId = data["STAFF_EMPLOYEE_ID"] ?? "";
    final String serviceTechinicianDesignation = data["STAFF_JOB_ROLE"] ?? "";
    final String serviceTechinicianPhoto = data["STAFF_IMAGE"] ?? "";
    serviceTechnicianFirstName = data["FIRST_NAME"]?.toString().trim() ?? "";
    final List<dynamic> staffRouteList = data['STAFF_ROUTE'] as List<dynamic>? ?? [];
    final String serviceTechinicianRouteNumber =
    staffRouteList.isNotEmpty ? staffRouteList.first.toString() : "";
    final staffRouteId = List<String>.from(data["STAFF_ROUTE_ID"] ?? []);
    debugPrint("Loaded technician: $serviceTechinicianName ($serviceTechinicianId)");

    // Save to SharedPreferences in batch
    await Future.wait([
      prefs.setBool('isLoggedIn', true),
      prefs.setString('serviceTechnicianEmployeeId', serviceTechinicianEmployeeId),
      prefs.setString('serviceTechnicianphoneNumber', phoneNumber),
      prefs.setString('region', serviceTechinicianRegion),
      prefs.setString('regionId', serviceTechinicianRegionId),
      prefs.setString('userId', serviceTechinicianId),
      prefs.setString('userName', serviceTechinicianName),
      prefs.setString('staff_phone', serviceTechinicianPhone),
      prefs.setString('commonPhoneNumber', serviceTechinicianPhone),
      prefs.setString('job_role', serviceTechinicianDesignation),
      prefs.setString('userimage', serviceTechinicianPhoto),
      prefs.setString('route', serviceTechinicianRouteNumber),
      prefs.setStringList('routeId', staffRouteId),
      prefs.setString('serviceTechnicianFirstName', serviceTechnicianFirstName),
    ]);
print("djkffuuffufu $staffRouteId");
    // Get current location and update Firestore
    try {
      if (await Geolocator.isLocationServiceEnabled()) {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        if (permission == LocationPermission.whileInUse ||
            permission == LocationPermission.always) {
          final position =
          await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
          await db.collection("STAFF_DETAILS").doc(serviceTechinicianId).update({
            "STAFF_LATITUDE": position.latitude,
            "STAFF_LONGITUDE": position.longitude,
          });
        } else {
          debugPrint("Location permission not granted");
        }
      } else {
        debugPrint("Location services are disabled");
      }
    } catch (e) {
      debugPrint("Error getting location: $e");
    }

    // Fetch service requests
    final now = DateTime.now();
    final firstDate = DateTime(now.year, now.month, now.day);
    final endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    serviceRequestController.hideDateFilter();
    await serviceRequestController.fetchAllServiceRequests(
        serviceTechinicianRegionId, 'All', 'Facility', firstDate, endDate);

    mainPro.setServiceTechCategory('All');
    // serviceRequestController.toggleDateRowVisibilityHomeScreen();
    serviceRequestController.fetchServiceRequestCount(
        serviceTechinicianRouteNumber, serviceTechinicianRegionId);
    serviceRequestController.listenToNotifications(serviceTechinicianId, serviceTechinicianRegionId);

    callNextReplacement(
      ServiceTechnicianHomeScreen(
        userPhone: serviceTechinicianPhone,
        userId: serviceTechinicianId,
        userName: serviceTechinicianName,
        userRouteNumber: serviceTechinicianRouteNumber,
        userRegionId: serviceTechinicianRegionId,
        userRegion: serviceTechinicianRegion,
        userDesignation: serviceTechinicianDesignation,
        userPhoto: serviceTechinicianPhoto,
      ),
      context,
    );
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

  void fixedOtpChecking() {
    fixedOtpList.clear(); // Clear the list initially
    mRoot.child("FIXED_OTP").onValue.listen(
          (databaseEvent) {
        try {
          if (databaseEvent.snapshot.exists) {
            fixedOtpList.clear(); // Clear the list before adding new data
            var snapshotValue = databaseEvent.snapshot.value;
            if (snapshotValue is Map) {
              Map<dynamic, dynamic> map = snapshotValue;
              map.forEach((key, value) {
                fixedOtpList.add(key.toString());
              });
              print("Fixed OTP list updated: $fixedOtpList"); // Debug log
            } else {
              print("Unexpected data format in FIXED_OTP: $snapshotValue");
            }
          } else {
            print("No data found in FIXED_OTP node");
            fixedOtpList.clear(); // Ensure list is empty if no data exists
          }
          notifyListeners(); // Notify listeners only once after processing
        } catch (e, stackTrace) {
          print("Error in fixedOtpChecking: $e");
          print("Stack trace: $stackTrace");
        }
      },
      onError: (error) {
        print("Realtime Database error in fixedOtpChecking: $error");
      },
    );
  }

  Future<void> getPackageName() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    packageName = packageInfo.packageName;
    notifyListeners();
    print("$packageName packagenameee");
  }

// Get app version for update checking
  Future<void> getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    currentVersion = packageInfo.version;
    buildNumber = packageInfo.buildNumber;
    notifyListeners();
  }

  void lockApp() {
    // Implementation for app lock functionality
    // Can be expanded as needed
  }
  logOutAlertST(BuildContext context) {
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
                    onPressed: () {
                      Navigator.pop(context);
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
                      AuthProviderForRiviere authProviderForSalesMan=Provider.of<AuthProviderForRiviere>(context,listen: false);

                      SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                      prefs.clear();
                      authProviderForSalesMan.clearLoginControllers();
                      mobileController.clear();
                      _mobileNumber = '';
                      // You'll need to create or use an existing Login screen for drivers
                      Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                              // builder: (context) => LoginScreenForServiceTechnician(
                              //   addedById: serviceTechinicianId,
                              //   addedByName: serviceTechinicianName,
                              //   addedByPhone: serviceTechinicianPhone,
                              // )),
                          builder: (context) => LoginScreenForRiviere(
                              )),
                              (Route<dynamic> route) => false);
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
}
