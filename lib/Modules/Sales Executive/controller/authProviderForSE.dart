import 'dart:async';
import 'dart:math';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';


import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/otpVerification_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../updateScreen.dart';
import '../../Admin(web)/controllers/pagination_provider.dart';
import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../Salesman/controllers/serviceAgreementController.dart';
import '../loginScreen.dart';
import 'package:geolocator/geolocator.dart';

class AuthProviderForSE with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  AuthProviderForSE(){
    // lockApp();
    getPackageName();
    getAppVersion();
    otpController = TextEditingController();
    initConnectivity();
  }
  String _mobileNumber = '';
  String adminId = 'SElogin${DateTime.now().microsecondsSinceEpoch.toString()}';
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
    _otpSub?.cancel();
    _otpSub = null;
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
        _otp = '';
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

  Future<void> sendOTP(BuildContext context,String mobileNumber) async {
    otpController.clear();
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

    // if (!_canResendOtp) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(
    //       content: Text(
    //           "Please wait $_otpValidity seconds before requesting new OTP"),
    //       backgroundColor: Colors.orange,
    //     ),
    //   );
    //   _isLoading = false;
    //   notifyListeners();
    //   return;
    // }

    if (mobileNumber.isEmpty) {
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
     print("mobail number..........."+mobileNumber);
    final QuerySnapshot adminSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: mobileNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not a Sales Executive"),
          backgroundColor: Colors.red,
        ),
      );
      mobileController.clear();
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      String generatedOTP = _generateOTP();
      _otp = generatedOTP;
      print("Generated OTP: $_otp"); // Debug print

      String template = "OTP+for+your+mobile+number+verification+is+$_otp.Spinecodes";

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
          'MOBILE': _mobileNumber,
          'OTP': generatedOTP,
          'DESIGNATION': "Sales Executive",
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
          MaterialPageRoute(builder: (context) => OtpVerificationScreen(phone: mobileNumber,)),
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

  Future<void> verifyOtp(BuildContext context,String phoneNumber) async {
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

    if (phoneNumber.isEmpty) {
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
        await db.collection("LOGINS").doc(adminId).set({
          'MOBILE': _mobileNumber,
          'OTP': _otp,
          'DESIGNATION': "Sales Executive",
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
userAuthorizedForSE(phoneNumber, context);
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(builder: (context) => BottomNavigation()),
        // );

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

    });

  }
  StreamSubscription<DatabaseEvent>? _otpSub;

  void checkValueForKey(String targetKey, String pin, BuildContext context) {
    _isLoading = true;
    notifyListeners();

    // Cancel any existing subscription before starting a new one
    _otpSub?.cancel();
    _otpSub = null;

    _otpSub = mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) async {
      if (!context.mounted) return; // ✅ prevents crashes if widget unmounted

      if (databaseEvent.snapshot.exists) {
        final map = Map<String, dynamic>.from(
          databaseEvent.snapshot.value as Map,
        );

        for (final entry in map.entries) {
          final keyControllerValue = entry.key.toString();
          final valueControllerValue = entry.value.toString();

          if (keyControllerValue == targetKey) {
            if (valueControllerValue == pin) {
              userAuthorizedForSE(mobileController.text, context);
            } else {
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

            // ✅ Safely cancel the subscription after handling
            if (_otpSub != null) {
              await _otpSub!.cancel();
              _otpSub = null;
            }
            break;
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

  String staffEmployeeId="";
  String staffId= "";
  String addedByIdUser= "";
  String staffName="";
  String staffPhone= "";
  String staffRegion= "";
  String staffRegionId= "";
  List<dynamic> salesExecutiveRouteList=[];
  List<String> salesExecutiveAllRouteList=[];

  Future<void> refreshUserDataInBackground(String phoneNumber, BuildContext context) async {
    try {
      print("Background refresh started for phone: $phoneNumber");

      await userAuthorizedForSE(phoneNumber, context);

      print("Background refresh completed successfully");
    } catch (e) {
      print('Background refresh failed: $e');
    }
  }
  Future<void> userAuthorizedForSE(String? phoneNumber, BuildContext context) async {
     staffEmployeeId="";
     staffId= "";
     addedByIdUser= "";
     staffName="";
     staffPhone= "";
     staffRegion= "";
     staffRegionId= "";
     salesExecutiveRouteList.clear();
    debugPrint("ddddddddddd "+phoneNumber!);
    SalesExecutiveProvider salesExecutiveProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
    SalesManProvider salesManProvider=Provider.of<SalesManProvider>(context,listen: false);
     AuthProviderForSalesMan authProviderForSalesMan=Provider.of<AuthProviderForSalesMan>(context,listen: false);
    final QuerySnapshot staffSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
        .where("STATUS", isEqualTo: "ACTIVE")
        .get();
    if (staffSnapshot.docs.isNotEmpty) {
      Map<dynamic,dynamic>map=staffSnapshot.docs.first.data() as Map;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      print("asdkasdaksd");
      prefs.clear();

           String staffId= map["STAFF_ID"]??"";
           addedByIdUser = map["STAFF_ID"]??"";
           String staffName= map["STAFF_NAME"]??"";
           String staffPhone= map["STAFF_PHONE_NUMBER"]??"";
           String staffRegion= map["STAFF_REGION"]??"";
           String staffRegionId= map["STAFF_REGION_ID"]??"";
           String staffJobRole= map["STAFF_JOB_ROLE"]??"";
            staffEmployeeId= map["STAFF_EMPLOYEE_ID"]??"";
      List<String> staffRouteId = List<String>.from(map["STAFF_ROUTE_ID"] ?? []);
      List<String> staffRouteForSt = List<String>.from(map["STAFF_ROUTE"] ?? []);
      if (map.containsKey('STAFF_ROUTE')) {
        if (staffRouteForSt.isNotEmpty) {
         String staffRoute = staffRouteForSt.first.toString();
          prefs.setString('route', staffRoute);
        }
      }

      prefs.setString('userName', staffName);
      prefs.setString('userId', staffId);
      print("id............... $staffId");
      prefs.setString('employeeId', staffEmployeeId);
      prefs.setString('phoneNumber', phoneNumber);
      prefs.setString('region', staffRegion);
      prefs.setString('regionId', staffRegionId);
      prefs.setString('job_role', staffJobRole);
      prefs.setString('executiveStaffID', addedByIdUser);
      await prefs.setStringList('routeId', List<String>.from(map["STAFF_ROUTE_ID"] ?? []));
      await prefs.setStringList('routeString', List<String>.from(map["STAFF_ROUTE"] ?? []));
      await prefs.setStringList('routeId', staffRouteId);
      await prefs.setStringList('routeString', staffRouteForSt);
      salesExecutiveRouteList = (map['STAFF_ROUTE'] is List)
          ? List<dynamic>.from(map['STAFF_ROUTE']) : [];
      salesExecutiveProvider.newRoutesListForSE= salesExecutiveRouteList;
      salesExecutiveProvider.underSalesExecutiveIdList = (map['UNDER_SALES_EXECUTIVE_ID'] is List)
          ? List<dynamic>.from(map['UNDER_SALES_EXECUTIVE_ID']) : [];
      salesExecutiveRouteList.sort((a, b) => b.toString().compareTo(a.toString()));
      salesExecutiveAllRouteList = List<String>.from(salesExecutiveRouteList);
      String staffRoute=salesExecutiveRouteList.first;
      notifyListeners();
      Position? position;
      try {
        bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
        LocationPermission permission = await Geolocator.checkPermission();

        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }

        if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
          position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

          // 🔁 Update Firestore with lat/lng
          await db.collection("STAFF_DETAILS").doc(staffId).update({
            "STAFF_LATITUDE": position.latitude,
            "STAFF_LONGITUDE": position.longitude,
          });
        } else {
          debugPrint("Location permission not granted");
        }
      } catch (e) {
        debugPrint("Error getting location: $e");
      }

                  // switch(packageName){
                  //  case "com.spine.salesexecutive":
                     salesExecutiveProvider.fetchSalesExecutiveRoutes(staffRegionId);
                     DateTime day = DateTime.now();
                     DateTime firstDate = DateTime(day.year, day.month, day.day);
                     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                     salesExecutiveProvider.fetchFiveGallonBottlePrice(staffRegion);
                     salesExecutiveProvider.selectRouteHome(0);
                     salesExecutiveProvider.setHomeFromDate(day);
                     salesExecutiveProvider.setHomeToDate(day);
                     salesExecutiveProvider.fetchSalesExecutives();
                     salesExecutiveProvider.fetchStockTransfer();
                     salesExecutiveProvider.couponPlusCoolerInDb();
                     salesExecutiveProvider.freshCoolerIdInDb();
                    salesManProvider.fetchCoupons(staffRegionId,);
      salesExecutiveProvider.fetchPetBottlesAndAccessories(staffRegion,);
                     salesExecutiveProvider.fetchEnquiries(staffId,"SAVED",staffRegionId,staffRoute,firstDate,endDate);
                    // await salesExecutiveProvider.fetchNotificationForSalesExecutive(staffRegionId,staffRoute);
                     salesExecutiveProvider.fetchDeliveryDays();
                       authProviderForSalesMan.fixedOtpChecking();
                       salesManProvider.getAllProducts();
                     callNextReplacement(BottomNavigation(userId: staffId, userName: staffName, userPhone: staffPhone, region: staffRegion, regionId: staffRegionId,), context);
                 //     break;
                 //   default:
                 //     break;
                 // }

notifyListeners();

    }else{
ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not a Sales Executive"),
          backgroundColor: Colors.red,
        ),
      );
      mobileController.clear();
      _isLoading = false;
SharedPreferences prefs = await SharedPreferences.getInstance();
prefs.clear();
      notifyListeners();
      callNextReplacement(const LoginScreenForSEApp(), context);
    }

  }
  logOutAlert(BuildContext context,) {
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
              Container(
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

                      final authProvider = Provider.of<AuthProviderForSE>(context, listen: false);
                      authProvider._isLoading = false;
                      authProvider.otpController.clear();
                      authProvider.mobileController.clear();
                      SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                      prefs.clear();
                      Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => LoginScreenForSEApp()),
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

  void lockApp() {
    mRoot.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        List<String> versions = map[!Platform.isIOS ? 'SALES_EXECUTIVE_VERSION' : 'iOSVersion'].toString().split(',');
        print(versions);
        print(appVersion.toString()+"app versionSSSEEEEEE");
        if (!versions.contains(appVersion)) {
          String ADDRESS = map[!Platform.isIOS ?'ADDRESS':'ADDRESS_iOS'].toString();
          String button = map['BUTTON'].toString();
          String text = map['TEXT'].toString();
          runApp(MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Update(
              ADDRESS: ADDRESS,
              button: button,
              text: text,
            ),
          ));
        }
      }
    });
  }



  String? appVersion;
  String currentVersion='';
  String buildNumber="";
  Future<void> getAppVersion() async {
    PackageInfo.fromPlatform().then((value) {
      currentVersion=value.version;
      buildNumber = value.buildNumber;
      appVersion=buildNumber;
      print(appVersion.toString()+"edfesappversion");

      notifyListeners();
    });

  }

  /// whatsapp otp

  String apiOtpHashCode = "";

  Future<int> sendWhatsappOtp(String mobileNumber) async {
    final Dio dio = Dio();

    print("Mobile Number: $mobileNumber");

    const String smsUrl = 'https://otpmaxco-395736832032.us-central1.run.app/whatsapp-otp';

    try {
      final response = await dio.post(
        smsUrl,
        data: {
          "mobileNumber": mobileNumber,
          "projectName": "RIVIERE",
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );
      apiOtpHashCode = response.data['hashedOtp'] ?? '';
      print("OTP Sent Successfully: $apiOtpHashCode");

      return response.statusCode ?? 0;
    } on DioException catch (e) {
      print("Failed to send OTP: ${e.response?.data ?? e.message}");
      return e.response?.statusCode ?? 0;
    } catch (e) {
      print("Unexpected error: $e");
      return 0;
    }
  }

  Future<int> verifyWhatsappOtp({
    required String hashedOtp,
    required String otp,
  }) async {
    final Dio dio = Dio();

    const String smsUrl = 'https://otpmaxco-395736832032.us-central1.run.app/verify-otp';

    try {
      final response = await dio.post(
        smsUrl,
        data: {
          "hashedOtp": hashedOtp,
          "otp": otp,
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );

      print("OTP Verification Response: ${response.data}");

      return response.statusCode ?? 0;
    } on DioException catch (e) {
      print("OTP Verification Failed: ${e.response?.data ?? e.message}");
      return e.response?.statusCode ?? 0;
    } catch (e) {
      print("Unexpected error: $e");
      return 0;
    }
  }




}
