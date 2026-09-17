import 'dart:async';
import 'dart:math';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_database/firebase_database.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/loginScreen/loginScreenForDriver.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Riviere/Controllers/authProviderForRiviere.dart';
import '../../Riviere/Views/loginScreenForRiviere.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../Salesman/controllers/salesManProvider.dart';
import '../../Salesman/views/loginScreen/loginScreenForSalesMan.dart';
import 'Driver_provider.dart';
import 'package:geolocator/geolocator.dart';

class AuthProviderForDriver with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  // Driver data
  String driverId = "";
  String driverName = "";
  String driverFirstName = "";
  String driverPhone = "";
  String driverEmployeeId = "";
  String driverRegion = "";
  String driverRegionId = "";
  String driverRouteNumber = "";
  String driverRouteId = "";
  String staffDesignation = "";
  String userRoute = "";
  List<String> staffRouteId = [];
  // Authentication state
  String _mobileNumber = '';
  String adminId = 'Dlogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String loginLogId =
      'Dlogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String _otp = '';
  int _otpValidity = 30;

  // App information
  String? packageName;
  String currentVersion = '';
  String buildNumber = "";

  // State flags
  Timer? _timer;
  SmsQuery query = SmsQuery();
  Timer? _smsTimer;
  bool _canResendOtp = true;
  bool _isLoading = false;
  bool _isConnected = true;
  bool get isConnected => _isConnected;
  Timer? _connectivityTimer;

  // Connectivity
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  // Fixed OTP list
  List<String> fixedOtpList = [];

  AuthProviderForDriver() {
    lockApp();
    getPackageName();
    getAppVersion();
    fixedOtpChecking();
    otpController = TextEditingController();
    // initConnectivity();
  }

  // Getters
  String get mobileNumber => _mobileNumber;
  String get formattedTime => _otpValidity.toString();
  bool get canResendOtp => _canResendOtp;
  bool get isLoading => _isLoading;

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
    mobileController.dispose();
    super.dispose();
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
    print("Starting timer..."); // Debug print
    _otpValidity = 30;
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

  // Check for fixed OTP numbers from Firebase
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

  // Get package name for app identification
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

    final QuerySnapshot driverSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
        .get();

    if (driverSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or You are not a Driver"),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    final staffData = driverSnapshot.docs.first.data() as Map<String, dynamic>;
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

    String driverDocId = driverSnapshot.docs.first.id;

    try {
      // For fixed OTP users, skip SMS sending
      if (fixedOtpList.contains(_mobileNumber)) {
        await db.collection("LOGIN_LOGS").doc(loginLogId).set({
          'ADMIN_STAFF_ID': driverDocId,
          'MOBILE': _mobileNumber,
          'OTP': _otp,
          'DESIGNATION': "Driver",
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        });

        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => OtpVerificationScreenDriver(
                phoneNumber: _mobileNumber,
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
            'DESIGNATION': 'Driver',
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
                builder: (context) => OtpVerificationScreenDriver(
                  phoneNumber: _mobileNumber,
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


  Future<void> login(BuildContext context, String phoneNumber) async {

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

    try {
      if (fixedOtpList.contains(_mobileNumber)) {
        // For fixed OTP users, verify against Firebase value
        bool otpValid = false;

        await mRoot
            .child("FIXED_OTP")
            .once()
            .then((DatabaseEvent databaseEvent) {
          if (databaseEvent.snapshot.exists) {
            Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;

            map.forEach((key, value) {
              String keyValue = key.toString();
              String valueOtp = value.toString();

              if (keyValue == _mobileNumber && valueOtp == enteredOTP) {
                otpValid = true;
              }
            });
          }
        });

        if (otpValid) {
          await db.collection("LOGIN_LOGS").doc(loginLogId).set({
            'ADMIN_DOC_ID': loginLogId,
            'MOBILE': _mobileNumber,
            'OTP': enteredOTP,
            'DESIGNATION': "Driver",
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

          // Save the user data and proceed to home screen
          bool authorized = await userAuthorizedForDriver(_mobileNumber, "DRIVER",context,);

          if (authorized && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Login successful!"),
                backgroundColor: Colors.green,
              ),
            );
          }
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
        // Regular OTP validation
        if (enteredOTP == _otp) {
          await db.collection("LOGIN_LOGS").doc(loginLogId).set({
            'ADMIN_DOC_ID': loginLogId,
            'MOBILE': _mobileNumber,
            'OTP': _otp,
            'DESIGNATION': 'Driver',
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

          // Save the user data and proceed to home screen
          bool authorized = await userAuthorizedForDriver(_mobileNumber,'DRIVER', context);

          if (authorized && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Login successful!"),
                backgroundColor: Colors.green,
              ),
            );
          }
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


  Future<bool> userAuthorizedForDriver(String? phoneNumber,String fromWhere, BuildContext context) async {
    driverId = "";
    driverName = "";
    driverFirstName = "";
    driverPhone = "";
    driverEmployeeId = "";
    driverRegion = "";
    driverRegionId = "";
    driverRouteNumber = "";
    staffDesignation = "";
    userRoute = "";
    driverRouteId = '';

    debugPrint("Authorizing driver with phone: $phoneNumber");
    final driverProvider = Provider.of<DriverProvider>(context, listen: false);

    final QuerySnapshot driverSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
        .get();

    if (driverSnapshot.docs.isNotEmpty) {
      print("Found driver record");
      Map<dynamic, dynamic> map = driverSnapshot.docs.first.data() as Map;
      if (map["STATUS"] == "INACTIVE" ||
          map["ACTIVE_CUSTOMER"] == "NO" ||
          map["IS_DEACTIVATED"] == true) {
        if (context.mounted) {
          callNextReplacement(const LoginScreenForDriver(addedById: '', addedByName: '', addedByPhone: '',), context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Your account has been deactivated. Please contact admin."),
              backgroundColor: Colors.red,
            ),
          );
        }
        return false;
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      driverId = map["STAFF_ID"] ?? "";
      driverName = map["STAFF_NAME"] ?? "";
      driverFirstName = map["FIRST_NAME"]?.toString().trim() ?? "";
      driverPhone = map["STAFF_PHONE_NUMBER"] ?? "";
      driverRegion = map["STAFF_REGION"] ?? "";
      driverRegionId = map["STAFF_REGION_ID"] ?? "";
      driverEmployeeId = map["STAFF_EMPLOYEE_ID"] ?? "";
      staffDesignation =  map["STAFF_JOB_ROLE"]??"";
      userRoute = (map["STAFF_ROUTE_ID"] is List && map["STAFF_ROUTE_ID"].isNotEmpty)
          ? map["STAFF_ROUTE_ID"].first.toString()
          : "";
      driverRouteNumber = "";
      if (map.containsKey('STAFF_ROUTE') && map['STAFF_ROUTE'] is List && map['STAFF_ROUTE'].isNotEmpty) {
        driverRouteNumber = map['STAFF_ROUTE'].first.toString();
      }
      driverRouteId = "";
      if (map.containsKey('STAFF_ROUTE_ID') && map['STAFF_ROUTE_ID'] is List && map['STAFF_ROUTE_ID'].isNotEmpty) {
        driverRouteId = map['STAFF_ROUTE_ID'].first.toString();
      }

      print("Loaded driver data:");
      print("ID: $driverId");
      print("Name: $driverName");
      print("Phone: $driverPhone");
      print("Region: $driverRegion");
      print("Region ID: $driverRegionId");
      print("Employee ID: $driverEmployeeId");
      print("route id : $driverRouteId");

      // Save all relevant driver data to SharedPreferences
      await prefs.setBool('isLoggedIn', true);
      prefs.setString('driverEmployeeId', driverEmployeeId);
      prefs.setString('phoneNumber', phoneNumber!);
      prefs.setString('commonPhoneNumber', phoneNumber!);
      prefs.setString('region', driverRegion);
      prefs.setString('regionId', driverRegionId);
      prefs.setString('userId', driverId);
      prefs.setString('userName', driverName);
      prefs.setString('firstName', driverFirstName);
      prefs.setString('staff_phone', driverPhone);
      prefs.setString('routeId', userRoute);
      prefs.setString('driverrouteId', driverRouteId);
      prefs.setString('job_role', map["STAFF_JOB_ROLE"]??"");
      await prefs.setString('route', driverRouteNumber);
      staffRouteId = List<String>.from(map["STAFF_ROUTE_ID"] ?? []);
      print("entered tooo droicwer $staffRouteId");
      print("entered tooo droicwer $userRoute");
      await prefs.setStringList('routeId', staffRouteId);
      List<String> staffRouteList = [];
      if (map.containsKey('STAFF_ROUTE')) {
        List<dynamic> routeList = map['STAFF_ROUTE'] as List<dynamic>;

        if (routeList.isNotEmpty) {
          driverRouteNumber = routeList.first.toString();
          staffRouteList = routeList.map((e) => e.toString()).toList();
        }
      }
      prefs.setString('route', driverRouteNumber);
      prefs.setStringList('routeString', staffRouteList);
      Position? position;
      try {
        bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
        LocationPermission permission = await Geolocator.checkPermission();

        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }

        if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
          position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

          await db.collection("STAFF_DETAILS").doc(driverId).update({
            "STAFF_LATITUDE": position.latitude,
            "STAFF_LONGITUDE": position.longitude,
          });
        } else {
          debugPrint("Location permission not granted");
        }
      } catch (e) {
        debugPrint("Error getting location: $e");
      }

      SalesExecutiveProvider salesExecutiveProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
      SalesManProvider salesManProvider=Provider.of<SalesManProvider>(context,listen: false);
      DriverProvider driverProvider=Provider.of<DriverProvider>(context,listen: false);
      AuthProviderForSalesMan authProviderForSalesMan=Provider.of<AuthProviderForSalesMan>(context,listen: false);
      authProviderForSalesMan.fixedOtpChecking();

      /// Driver Sale related funs
      salesExecutiveProvider.fetchDeliveryDays();


      print("jcnjnusuvbsuhvbshub ");
      driverProvider.getDamageDataHome();
      driverProvider.loadSalesExecutives(driverRegionId);
      driverProvider.getStaffCouponsHome(driverId);
      driverProvider.fetchBottleProductIds();
      // driverProvider.fetchDailyClosingStatus(driverRouteId);
      driverProvider. fetchDriverStatus(driverRouteId);
      salesExecutiveProvider.fetchFiveGallonBottlePrice(driverRegion);
      await salesExecutiveProvider.fetchPetBottlesAndAccessories(driverRegion);
      salesManProvider.fetchBuildingsRouteWise(driverRegionId,driverRouteNumber);
      salesManProvider.fetchLocationRouteWise(driverRegionId,driverRouteNumber);
      salesManProvider.fetchBuildingsFloorsWise(driverRegionId,driverRouteNumber);
      salesManProvider.fetchBuildingsRoomsWise(driverRegionId,driverRouteNumber);
      // salesExecutiveProvider.freshCoolerIdInDb();
      // salesManProvider.fetchCoupons(driverRegionId,);
      if (driverId != null && driverId.isNotEmpty) {
        salesManProvider.fetchCouponsStaff(driverId);
      }
      salesManProvider.fetchPetBottlesAndTissue();
      salesManProvider.getAllProducts();
      // Initialize necessary data for the driver
      bool loginSuccess = await driverProvider.checkDriverLogin(context, driverPhone);

      if (loginSuccess) {
        final currentRouteId = staffRouteId.isNotEmpty ? staffRouteId.first : "";
        if(fromWhere=="SALESMAN"){
          if (context.mounted) Navigator.of(context).pop();
          callNext(NavBarScreen_Driver(
            userPhone: driverPhone,
            userId: driverId,
            userName: driverName, userRouteNumber:driverRouteNumber, userRegionId: driverRegionId, userRegion: driverRegion, userDesignation: staffDesignation, userRouteId: currentRouteId,
          ), context);

          print("entered to driver from salesman");


        }else{

          pushAndRemoveUntil(NavBarScreen_Driver(
            userPhone: driverPhone,
            userId: driverId,
            userName: driverName, userRouteNumber:driverRouteNumber, userRegionId: driverRegionId, userRegion: driverRegion, userDesignation: staffDesignation, userRouteId: currentRouteId,
          ), context);
        }
        return true;

      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Driver details not found!"),
              backgroundColor: Colors.red,
            ),
          );
        }
        return false;
      }
    }else{
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.clear();
      if (context.mounted) {
        callNextReplacement(const LoginScreenForDriver(addedById: '', addedByName: '', addedByPhone: '',), context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Mobile number not found or You are not a Driver"),
            backgroundColor: Colors.red,
          ),
        );
      }
      return false;
    }
  }

  void startSmsListener() async {
    final permission = await Permission.sms.request();
    if (permission.isGranted) {
      try {
        _smsTimer?.cancel(); // Cancel any existing timer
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

  // Show logout confirmation dialog
  logOutAlert(BuildContext context) {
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
                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      String? staffId = prefs.getString('userId') ??
                          prefs.getString('id') ??
                          prefs.getString('staffId') ??
                          prefs.getString('driverId');

                      if (staffId != null && staffId.isNotEmpty) {
                        FirebaseFirestore.instance
                            .collection('STAFF_DETAILS')
                            .doc(staffId)
                            .set({'FCM_ID': ''}, SetOptions(merge: true))
                            .then((_) {
                          print(
                              "✅ Cleared FCM_ID in STAFF_DETAILS for Driver: $staffId");
                        }).catchError((e) {
                          print(
                              "⚠️ Error clearing FCM_ID on Driver logout: $e");
                        });
                      }

                      mobileController.clear();
                      otpController.clear();
                      _mobileNumber = '';

                      try {
                        AuthProviderForRiviere authProviderForSalesMan =
                            Provider.of<AuthProviderForRiviere>(context,
                                listen: false);
                        authProviderForSalesMan.mobileController.clear();
                        authProviderForSalesMan.clearLoginControllers();
                      } catch (_) {}

                      await prefs.clear();

                      if (context.mounted) {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                              builder: (context) =>
                                  const LoginScreenForRiviere()),
                          (Route<dynamic> route) => false,
                        );
                      }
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

  // Check for app lock settings
  void lockApp() {
    // Implementation for app lock functionality
    // Can be expanded as needed
  }
}
