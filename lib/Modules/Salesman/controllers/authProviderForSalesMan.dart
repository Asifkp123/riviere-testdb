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
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/loginScreen/otpVerificationForSalesMan.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/myColors.dart';
import '../../../updateScreen.dart';
import '../../Driver/Provider/authProviderForDriver.dart';
import '../../Riviere/Controllers/authProviderForRiviere.dart';
import '../../Riviere/Views/loginScreenForRiviere.dart';
import '../../Sales Executive/controller/authProviderForSE.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../SalesManager/controllers/authProviderForSalesManager.dart';
import '../../Service Technician/controllers/authProviderForServiceTechnician.dart';
import '../../Store Operator/Provider/authProviderForStoreOperator.dart';
import '../views/loginScreen/loginScreenForSalesMan.dart';
import 'ServiceRequestControllers.dart';

class AuthProviderForSalesMan with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  String _mobileNumber = '';
  String adminId = 'SMlogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String _otp = '';
  int _otpValidity = 60;
  Timer? _timer;
  SmsQuery query = SmsQuery();
  Timer? _smsTimer;
  bool _canResendOtp = true;
  bool isLoading = false;
  bool _isConnected = true;
  bool get isConnected => _isConnected;
  Timer? _connectivityTimer;
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  AuthProviderForSalesMan() {
    getPackageName();
    // lockApp();
    // getAppVersion();
    otpController = TextEditingController();
    // initConnectivity();
  }

  // void initConnectivity() {
  //   _connectivitySubscription =
  //       _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
  //     _checkConnectivity();
  //   });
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
    otpSub?.cancel();
    otpSub = null;
    super.dispose();
  }

  String get mobileNumber => _mobileNumber;
  String get formattedTime => _otpValidity.toString();
  bool get canResendOtp => _canResendOtp;
  // bool get isLoading => _isLoading;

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

  StreamSubscription<DatabaseEvent>? otpSub;

  void checkValueForKey(String targetKey, String pin, BuildContext context) {
    isLoading = true;
    notifyListeners();

    // Cancel any old subscription before starting a new one
    otpSub?.cancel();
    otpSub = null;

    otpSub = mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) async {
      if (!context.mounted) return; // ✅ prevents crash if widget is gone

      if (databaseEvent.snapshot.exists) {
        final map = Map<dynamic, dynamic>.from(
          databaseEvent.snapshot.value as Map,
        );

        for (final entry in map.entries) {
          final keyControllerValue = entry.key.toString();
          final valueControllerValue = entry.value.toString();

          if (keyControllerValue == targetKey) {
            if (valueControllerValue == pin) {
              await userAuthorizedForSalesMan(mobileController.text, context);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: Colors.red,
                  content: Text("Invalid OTP. Please check your entered code"),
                ),
              );
              isLoading = false;
              otpController.clear();
              notifyListeners();
            }

            // ✅ safely cancel after one use
            if (otpSub != null) {
              await otpSub!.cancel();
              otpSub = null;
            }
            break; // stop looping once found
          }
        }
      }
    });
  }

  String? packageName;
  Future<void> getPackageName() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    packageName = packageInfo.packageName;
    notifyListeners();
    print("${packageName}  packagenameee");
  }

  void clearLoginControllers() {
    mobileController.clear();
    isLoading = false;
    notifyListeners();
  }

  String staffId = "";
  String staffName = "";
  String staffFirstName = "";
  String staffPhone = "";
  String staffRegion = "";
  String staffRegionId = "";
  String staffRoute = "";
  List<String> staffRouteId = [];
  String staffEmployeeId = "";
  String staffDesignation = "";
  Future<void> refreshUserDataInBackground(
      String phoneNumber, BuildContext context) async {
    try {
      print("Background refresh started for phone: $phoneNumber");

      await userAuthorizedForSalesMan(phoneNumber, context);

      print("Background refresh completed successfully");
    } catch (e) {
      print('Background refresh failed: $e');
    }
  }
  // Future<void> userAuthorizedForSalesMan(String? phoneNumber, BuildContext context) async {
  //   print("salesman phone ${phoneNumber!}");
  //    staffId="";
  //    staffName="";
  //    staffPhone= "";
  //    staffRegion= "";
  //    staffRegionId="";
  //    staffRoute = "";
  //   staffRouteId = [];
  //   staffEmployeeId = "";
  //   staffDesignation = "";
  //
  //   SalesManProvider salesManProvider=Provider.of<SalesManProvider>(context,listen: false);
  //   Servicerequestcontrollers salesManRequestProvider=Provider.of<Servicerequestcontrollers>(context,listen: false);
  //   SalesmenHomescreenProvider salesmanHomeProvider=Provider.of<SalesmenHomescreenProvider>(context,listen: false);
  //   SalesExecutiveProvider salesExecutiveProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.clear();
  //   final QuerySnapshot staffSnapshot = await db
  //       .collection("STAFF_DETAILS")
  //       .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
  //       .where("STAFF_JOB_ROLE", isEqualTo: "Salesman")
  //       .where("STATUS", isEqualTo: "ACTIVE")
  //       .get();
  //   if (staffSnapshot.docs.isNotEmpty) {
  //     debugPrint("exist data $phoneNumber");
  //     Map<dynamic,dynamic>map=staffSnapshot.docs.first.data() as Map;
  //
  //     prefs.setString('phoneNumber', phoneNumber);
  //      staffId= map["STAFF_ID"]??"";
  //      staffName= map["STAFF_NAME"]??"";
  //      staffPhone= map["STAFF_PHONE_NUMBER"]??"";
  //      staffRegion= map["STAFF_REGION"]??"";
  //      staffRegionId= map["STAFF_REGION_ID"]??"";
  //     staffRouteId = List<String>.from(map["STAFF_ROUTE_ID"] ?? []);
  //     staffEmployeeId= map["STAFF_EMPLOYEE_ID"]??"";
  //    String staffSection= map["SECTION"]??"";
  //    print("salesman section : $staffSection");
  //     prefs.setString('userId', staffId);
  //     prefs.setString('userName', staffName);
  //     prefs.setString('region', staffRegion);
  //     prefs.setString('regionId', staffRegionId);
  //     prefs.setString('section', staffSection);
  //     await prefs.setStringList('routeId', staffRouteId);
  //     prefs.setString('job_role', map["STAFF_JOB_ROLE"]??"");
  //
  //     if (map.containsKey('STAFF_ROUTE')) {
  //       List<dynamic> staffRouteList = map['STAFF_ROUTE'] as List<dynamic>;
  //       if (staffRouteList.isNotEmpty) {
  //         staffRoute = staffRouteList.first.toString();
  //       }
  //     }
  //     prefs.setString('route', staffRoute);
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
  //         await db.collection("STAFF_DETAILS").doc(staffId).update({
  //           "STAFF_LATITUDE": position.latitude,
  //           "STAFF_LONGITUDE": position.longitude,
  //         });
  //       } else {
  //         debugPrint("Location permission not granted");
  //       }
  //     } catch (e) {
  //       debugPrint("Error getting location: $e");
  //     }
  //
  //     // switch(packageName){
  //     //   case "com.spine.salesman":
  //         // salesExecutiveProvider.fetchSalesExecutiveRoutes(staffId);
  //              print(staffId+"idddd");
  //         DateTime day = DateTime.now();
  //         DateTime firstDate = DateTime(day.year, day.month, day.day);
  //         DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
  //         // salesExecutiveProvider.fetchEnquiries(staffId,"SAVED",firstDate,endDate);
  //     // salesManProvider.section!=staffSection;
  //     salesManProvider.clearCachedSection();
  //          salesExecutiveProvider.fetchDeliveryDays();
  //     salesManProvider.fetchSaleBuildings('pending',firstDate,endDate,staffRouteId.first,staffRoute,staffRegionId,staffSection);
  //     salesExecutiveProvider.fetchNotificationForSalesMan(staffRegionId,staffRoute);
  //     pushAndRemoveUntil(NavBarScreenForSaleMan(userId: staffId, userName: staffName, userPhone: staffPhone, region: staffRegion, regionId: staffRegionId, route: staffRoute,
  //       userDesignation: staffDesignation, routeId: staffRouteId.first,), context);
  //         salesExecutiveProvider.fetchFiveGallonBottlePrice(staffRegion);
  //         await salesExecutiveProvider.fetchPetBottlesAndAccessories(staffRegion);
  //          salesExecutiveProvider.couponPlusCoolerInDb();
  //          salesExecutiveProvider.freshCoolerIdInDb();
  //         salesmanHomeProvider.toggleModeBuildingList();
  //        await salesManProvider.fetchPetBottlesAndTissue();
  //         salesManProvider.fetchCoupons(staffRegionId);
  //         salesManProvider.fetchBuildingsRouteWise(staffRegionId,staffRoute);
  //         salesManProvider.fetchBuildingsFloorsWise(staffRegionId,staffRoute);
  //         salesManProvider.fetchBuildingsRoomsWise(staffRegionId,staffRoute);
  //     salesManRequestProvider.fetchPendingServiceRequests(staffRoute);
  //
  //
  //
  //     dismissLoginBool();
  //       //   break;
  //       // default:
  //       //   break;
  //     // }
  //
  //
  //
  //   }else{
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     prefs.clear();
  //     callNextReplacement(const LoginScreenForSalesMan(), context);
  //     debugPrint("not exist  "+phoneNumber);
  //   }
  //
  // }

  Future<void> clearPrefsExcept(String keyToKeep) async {
    final prefs = await SharedPreferences.getInstance();

    final valueToKeep = prefs.get(keyToKeep);

    // Keep all keys starting with SM_
    final Map<String, dynamic> smBackups = {};
    for (final key in prefs.getKeys()) {
      if (key.startsWith("SM_")) {
        smBackups[key] = prefs.get(key);
      }
    }

    await prefs.clear();

    if (valueToKeep != null) {
      if (valueToKeep is String) {
        await prefs.setString(keyToKeep, valueToKeep);
      }
    }

    for (final entry in smBackups.entries) {
      final key = entry.key;
      final val = entry.value;
      if (val is String) {
        await prefs.setString(key, val);
      } else if (val is List) {
        await prefs.setStringList(key, val.map((e) => e.toString()).toList());
      } else if (val is bool) {
        await prefs.setBool(key, val);
      } else if (val is int) {
        await prefs.setInt(key, val);
      } else if (val is double) {
        await prefs.setDouble(key, val);
      }
    }
    notifyListeners();
  }

  Future<bool> userAuthorizedForSalesMan(
      String? phoneNumber, BuildContext context) async {
    print("salesman phone ${phoneNumber!}");
    staffId = staffName = staffFirstName = staffPhone =
        staffRegion = staffRegionId = staffEmployeeId = staffDesignation = "";
    staffRoute = "";
    staffRouteId = [];

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    final staffSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Salesman")
        .limit(1)
        .get();

    if (staffSnapshot.docs.isEmpty) {
      if (context.mounted) {
        callNextReplacement(const LoginScreenForSalesMan(), context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Mobile number not found or You are not a Salesman"),
            backgroundColor: Colors.red,
          ),
        );
      }
      debugPrint("not exisdsst $phoneNumber");
      return false;
    }

    final map = staffSnapshot.docs.first.data();
    if (map["STATUS"] == "INACTIVE" ||
        map["ACTIVE_CUSTOMER"] == "NO" ||
        map["IS_DEACTIVATED"] == true) {
      if (context.mounted) {
        callNextReplacement(const LoginScreenForSalesMan(), context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Your account has been deactivated. Please contact admin."),
            backgroundColor: Colors.red,
          ),
        );
      }
      return false;
    }

    staffId = map["STAFF_ID"] ?? "";
    staffName = map["STAFF_NAME"] ?? "";
    staffFirstName = map["FIRST_NAME"]?.toString().trim() ?? "";
    staffPhone = map["STAFF_PHONE_NUMBER"] ?? "";
    staffRegion = map["STAFF_REGION"] ?? "";
    staffRegionId = map["STAFF_REGION_ID"] ?? "";
    staffRouteId = List<String>.from(map["STAFF_ROUTE_ID"] ?? []);
    staffEmployeeId = map["STAFF_EMPLOYEE_ID"] ?? "";
    final staffSection = map["SECTION"] ?? "";

    List<String> staffRouteList = [];
    if (map.containsKey('STAFF_ROUTE')) {
      final routeList = map['STAFF_ROUTE'] as List<dynamic>;
      if (routeList.isNotEmpty) {
        staffRoute = routeList.first.toString();
        staffRouteList = routeList.map((e) => e.toString()).toList();
      }
    }
    print(staffRoute);
    print("staffRout12222e");

    await Future.wait([
      prefs.setString('phoneNumber', phoneNumber),
      prefs.setString('commonPhoneNumber', phoneNumber),
      prefs.setString('userId', staffId),
      prefs.setString('userName', staffName),
      prefs.setString('firstName', staffFirstName),
      prefs.setString('region', staffRegion),
      prefs.setString('regionId', staffRegionId),
      prefs.setString('section', staffSection),
      prefs.setStringList('routeId', staffRouteId),
      prefs.setStringList('routeString', staffRouteList),
      prefs.setString('job_role', map["STAFF_JOB_ROLE"] ?? ""),
      prefs.setString('route', staffRoute),
      prefs.setString('staffRouteNew', staffRoute),
    ]);

    String routeDriverId = "";
    if (staffRoute.isNotEmpty) {
      final driverSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_ROUTE", arrayContains: staffRoute)
          .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
          .where("STATUS", isEqualTo: "ACTIVE")
          .limit(1)
          .get();

      if (driverSnapshot.docs.isNotEmpty) {
        routeDriverId = driverSnapshot.docs.first.data()["STAFF_ID"] ?? "";
      }
    }

    await prefs.setString('routeDriverId', routeDriverId);
    print("routeDriverIdsdddddddddddddddddddddddd: $routeDriverId");
    // Run location update in background
    () async {}();

    final salesManProvider =
        Provider.of<SalesManProvider>(context, listen: false);
    final salesmanHomeProvider =
        Provider.of<SalesmenHomescreenProvider>(context, listen: false);
    final salesExecutiveProvider =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    AuthProviderForSalesMan authProviderForSalesMan =
        Provider.of<AuthProviderForSalesMan>(context, listen: false);
    authProviderForSalesMan.fixedOtpChecking();
    final now = DateTime.now();
    final firstDate = DateTime(now.year, now.month, now.day);
    final endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    salesManProvider.clearCachedSection();
    salesmanHomeProvider.toggleModeBuildingList();
    final currentRouteId = staffRouteId.isNotEmpty ? staffRouteId.first : "";
    print('$currentRouteId uuuuuu $staffRoute $staffRegionId ' +
        staffSection);
    await Future.wait([
      salesManProvider.fetchSaleBuildings('pending', firstDate, endDate,
          currentRouteId, staffRoute, staffRegionId, staffSection),
      salesManProvider.fetchBuildingsRouteWise(staffRegionId, staffRoute),
      salesManProvider.fetchLocationRouteWise(staffRegionId, staffRoute),
      // salesManProvider.fetchBuildingsFloorsWise(staffRegionId, staffRoute),
      // salesManProvider.fetchBuildingsRoomsWise(staffRegionId, staffRoute),
      salesExecutiveProvider.fetchDeliveryDays(),
      // salesManRequestProvider.fetchPendingServiceRequests(staffRoute,staffRegionId),
    ]);

    ///16-03 commented
    // salesExecutiveProvider.fetchDeliveryDays();

    salesExecutiveProvider.fetchWaterPriceByRegion();
    await salesExecutiveProvider.fetchCouponRegionWise(staffRegion);

    // salesExecutiveProvider.fetchNotificationForSalesMan(staffRegionId, staffRoute);
    salesExecutiveProvider.fetchFiveGallonBottlePrice(staffRegion);
    await salesExecutiveProvider.fetchPetBottlesAndAccessories(staffRegion);
    await salesManProvider.fetchPetBottlesAndTissue();
    salesManProvider.fetchCouponsStaff(staffId);
// Call void-returning methods separately
    salesExecutiveProvider.couponPlusCoolerInDb();
    // salesExecutiveProvider.freshCoolerIdInDb();
    ///16-03 commented

    // salesManProvider.getAllProducts();
    // salesManProvider.getAllCoupons();
    ///16-03 commented

    pushAndRemoveUntil(
      NavBarScreenForSaleMan(
        userId: staffId,
        userName: staffName,
        userPhone: staffPhone,
        region: staffRegion,
        regionId: staffRegionId,
        route: staffRoute,
        userDesignation: staffDesignation,
        routeId: currentRouteId,
      ),
      context,
    );

    dismissLoginBool();
    return true;
  }

  Future<void> sendOTP(BuildContext context, String mobileNumber) async {
    if (isLoading) return; // Prevent multiple taps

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

    isLoading = true;
    notifyListeners();

    if (!_canResendOtp) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "Please wait $_otpValidity seconds before requesting new OTP"),
          backgroundColor: Colors.orange,
        ),
      );
      isLoading = false;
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
      isLoading = false;
      notifyListeners();
      return;
    }

    final QuerySnapshot adminSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: mobileNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Salesman")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or You are not a Salesman"),
          backgroundColor: Colors.red,
        ),
      );
      isLoading = false;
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
      isLoading = false;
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
          '&contact_numbers=$mobileNumber');

      print("API URL: $uri"); // Debug print

      final response = await http.get(uri);
      print("API Response: ${response.body}"); // Debug print

      if (response.statusCode == 200) {
        // Start timer immediately after successful OTP send
        _startTimer();

        await db.collection("LOGINS").doc(adminId).set({
          'MOBILE': mobileNumber,
          'OTP': generatedOTP,
          'DESIGNATION': 'Salesman',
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
        callNextReplacement(
            OtpVerificationScreenSalesMan(
              phone: mobileNumber,
            ),
            context);
        dismissLoginBool();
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
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> verifyOtp(BuildContext context, String mobileNumber) async {
    if (isLoading) return; // Prevent multiple taps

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

    isLoading = true;
    notifyListeners();

    if (mobileNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your mobile number"),
          backgroundColor: Colors.red,
        ),
      );
      isLoading = false;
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
      isLoading = false;
      notifyListeners();
      return;
    }

    if (enteredOTP == _otp) {
      try {
        await db.collection("LOGINS").doc(adminId).set({
          'MOBILE': mobileNumber,
          'OTP': _otp,
          'DESIGNATION': 'Salesman',
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        bool authorized = await userAuthorizedForSalesMan(mobileNumber, context);

        if (authorized && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Login successful!"),
              backgroundColor: Colors.green,
            ),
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
    isLoading = false;
    notifyListeners();
  }

  isLoadingLogin() {
    isLoading = true;
    notifyListeners();
  }

  dismissLoginBool() {
    isLoading = false;
    notifyListeners();
  }

  logOutAlert(
    BuildContext context,
  ) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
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
                  borderRadius: BorderRadius.circular(
                    10,
                  ),
                ),
                child: TextButton(
                    child:
                        const Text('No', style: TextStyle(color: Colors.black)),
                    onPressed: () {
                      finish(context);
                      // finish(context);
                    }),
              ),
              Consumer2<SalesManProvider, AuthProviderForRiviere>(
                  builder: (context32, salesmanPro, authPro, child) {
                return Container(
                  height: 35,
                  width: 100,
                  decoration: BoxDecoration(
                    border: Border.all(color: violet3F9D),
                    color: violet3F9D,
                    borderRadius: BorderRadius.circular(
                      10,
                    ),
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
                            prefs.getString('staffId');
                        if (staffId != null && staffId.isNotEmpty) {
                          FirebaseFirestore.instance
                              .collection('STAFF_DETAILS')
                              .doc(staffId)
                              .set({'FCM_ID': ''},
                                  SetOptions(merge: true)).then((_) {
                            print(
                                "✅ Cleared FCM_ID in STAFF_DETAILS for Salesman: $staffId");
                          }).catchError((e) {
                            print(
                                "⚠️ Error clearing FCM_ID on Salesman logout: $e");
                          });
                        }
                        await prefs.clear();
                        mobileController.clear();
                        otpController.clear();
                        authPro.clearLoginControllers();
                        salesmanPro.clearCachedSection();
                        if (context.mounted) {
                          Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const LoginScreenForRiviere()),
                              (Route<dynamic> route) => false);
                        }
                        notifyListeners();
                      }),
                );
              }),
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

  // void lockApp() {
  //   mRoot.child("0").onValue.listen((event) {
  //     if (event.snapshot.value != null) {
  //       Map<dynamic, dynamic> map = event.snapshot.value as Map;
  //       List<String> versions = map[!Platform.isIOS ? 'AppVersion' : 'iOSVersion'].toString().split(',');
  //       print(versions);
  //       print(appVersion.toString()+"app version");
  //       if (!versions.contains(appVersion)) {
  //         String ADDRESS = map[!Platform.isIOS ?'ADDRESS':'ADDRESS_iOS'].toString();
  //         String button = map['BUTTON'].toString();
  //         String text = map['TEXT'].toString();
  //         runApp(MaterialApp(
  //           debugShowCheckedModeBanner: false,
  //           home: Update(
  //             ADDRESS: ADDRESS,
  //             button: button,
  //             text: text,
  //           ),
  //         ));
  //       }
  //     }
  //   });
  // }
  String? appVersion;
  String currentVersion = '';
  String buildNumber = "";
  Future<void> getAppVersion() async {
    PackageInfo.fromPlatform().then((value) {
      currentVersion = value.version;
      buildNumber = value.buildNumber;
      appVersion = buildNumber;

      print(appVersion.toString() + "edfesappversion");

      notifyListeners();
    });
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
