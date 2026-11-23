import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/FORTESTING/ProviderForTest/TestProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/callback_alert_provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/otpVerification_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Service%20Technician/Providers/serviceTechnicianProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Providers/storeManagerProvider.dart';
import '../../../add_customer.dart';
import '../../../updateScreen.dart';
import '../../Admin(web)/controllers/pagination_provider.dart';
import '../../Admin(web)/controllers/reports_provider.dart';
import '../../Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import '../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../Customer Care (Web)/Controllers/pagination_screen_controller.dart';
import '../../Customer Care (Web)/Controllers/pendingTaskProviderNew.dart';
import '../../Riviere/Controllers/authProviderForRiviere.dart';
import '../../Riviere/Views/loginScreenForRiviere.dart';
import '../../SalesManager/controllers/SalesManagerReportController.dart';
import '../../SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../../Salesman/controllers/customerStatusScreenController.dart';
import '../../Salesman/controllers/saleReportScreenController.dart';
import '../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../Salesman/controllers/serviceAgreementController.dart';
import '../../Salesman/views/loginScreen/loginScreenForSalesMan.dart';
import '../loginScreen.dart';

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
    // initConnectivity();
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
        bool authorized = await userAuthorizedForSE(phoneNumber, context);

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
              await userAuthorizedForSE(mobileController.text, context);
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
  String seFirstName="";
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
  Future<bool> userAuthorizedForSE(String? phoneNumber, BuildContext context) async {
     staffEmployeeId="";
     staffId= "";
     addedByIdUser= "";
     staffName="";
     seFirstName="";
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
        .get();
    if (staffSnapshot.docs.isNotEmpty) {
      Map<dynamic,dynamic>map=staffSnapshot.docs.first.data() as Map;
      if (map["STATUS"] == "INACTIVE" ||
          map["ACTIVE_CUSTOMER"] == "NO" ||
          map["IS_DEACTIVATED"] == true) {
        if (context.mounted) {
          callNextReplacement(const LoginScreenForSEApp(), context);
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
      print("asdkasdaksd");
      prefs.clear();

           String staffId= map["STAFF_ID"]??"";
           addedByIdUser = map["STAFF_ID"]??"";
           String staffName= map["STAFF_NAME"]??"";
           seFirstName = map["FIRST_NAME"]?.toString().trim() ?? "";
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
      prefs.setString('firstName', seFirstName);
      prefs.setString('userId', staffId);
      print("id............... $staffId");
      prefs.setString('employeeId', staffEmployeeId);
      prefs.setString('phoneNumber', phoneNumber);
      prefs.setString('commonPhoneNumber', phoneNumber);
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
      debugPrint("DEBUG_AUTH: staffJobRole = '$staffJobRole'");
      debugPrint("DEBUG_AUTH: STAFF_ROUTE from map = ${map['STAFF_ROUTE']}");
      salesExecutiveProvider.newRoutesListForSE= [...salesExecutiveRouteList];
      debugPrint("DEBUG_AUTH: salesExecutiveProvider.newRoutesListForSE initially set to: ${salesExecutiveProvider.newRoutesListForSE}");
      salesExecutiveProvider.underSalesExecutiveIdList = (map['UNDER_SALES_EXECUTIVE_ID'] is List)
          ? List<dynamic>.from(map['UNDER_SALES_EXECUTIVE_ID']) : [];
      salesExecutiveRouteList.sort((a, b) => b.toString().compareTo(a.toString()));
      salesExecutiveAllRouteList = List<String>.from(salesExecutiveRouteList);
      String staffRoute = salesExecutiveRouteList.isNotEmpty
          ? salesExecutiveRouteList.first.toString()
          : "";
      notifyListeners();
      Position? position;
                      salesExecutiveProvider.fetchSalesExecutiveRoutes(staffRegionId, regionName: staffRegion, userJobRole: staffJobRole);
                      DateTime day = DateTime.now();
                     DateTime firstDate = DateTime(day.year, day.month, day.day);
                     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                     salesExecutiveProvider.fetchFiveGallonBottlePrice(staffRegion);
                     if (salesExecutiveProvider.newRoutesListForSE.isNotEmpty) {
                       salesExecutiveProvider.selectRouteHome(0);
                     }
                     salesExecutiveProvider.setHomeFromDate(day);
                     salesExecutiveProvider.setHomeToDate(day);
                     salesExecutiveProvider.fetchSalesExecutives();
                     salesExecutiveProvider.fetchStockTransfer();
                     salesExecutiveProvider.couponPlusCoolerInDb();
                     salesExecutiveProvider.freshCoolerIdInDb();
                     salesExecutiveProvider.fetchBottleProductIds();
      if (staffId != null && staffId.isNotEmpty) {
        salesManProvider.fetchCouponsStaff(staffId);
      }
      salesExecutiveProvider.fetchRoutesByRegion(staffRegion);
      salesExecutiveProvider.fetchPetBottlesAndAccessories(staffRegion,);
      salesExecutiveProvider.fetchSalesmanByRegion(staffRegionId,);
                     salesExecutiveProvider.fetchEnquiries(staffId,"SAVED",staffRegionId,staffRoute,firstDate,endDate);
                    // await salesExecutiveProvider.fetchNotificationForSalesExecutive(staffRegionId,staffRoute);
                     salesExecutiveProvider.fetchDeliveryDays();
                       authProviderForSalesMan.fixedOtpChecking();
                       salesManProvider.getAllProducts();
      salesExecutiveProvider.  checkTodayClosingData();
    salesExecutiveProvider.getAllProducts();
    salesExecutiveProvider. fetchSuppliers();
    salesExecutiveProvider.  fetchAllProductForFilter();
                     callNextReplacement(BottomNavigation(userId: staffId, userName: staffName, userPhone: staffPhone, region: staffRegion, regionId: staffRegionId,), context);
notifyListeners();
return true;

    }else{
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Mobile number not found or not a Sales Executive"),
            backgroundColor: Colors.red,
          ),
        );
      }
      mobileController.clear();
      _isLoading = false;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.clear();
      notifyListeners();
      if (context.mounted) {
        callNextReplacement(const LoginScreenForSEApp(), context);
      }
      return false;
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
                      AuthProviderForRiviere authProviderForSalesMan=Provider.of<AuthProviderForRiviere>(context,listen: false);

                      final authProvider = Provider.of<AuthProviderForSE>(context, listen: false);
                      authProvider._isLoading = false;
                      authProvider.otpController.clear();
                      authProvider.mobileController.clear();
                      authProviderForSalesMan.clearLoginControllers();
                      SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                      String? staffId = prefs.getString('userId') ??
                          prefs.getString('id') ??
                          prefs.getString('staffId');
                      if (staffId != null && staffId.isNotEmpty) {
                        FirebaseFirestore.instance
                            .collection('STAFF_DETAILS')
                            .doc(staffId)
                            .set({'FCM_ID': ''}, SetOptions(merge: true))
                            .then((_) {
                          print("✅ Cleared FCM_ID in STAFF_DETAILS for Sales Executive: $staffId");
                        }).catchError((e) {
                          print("⚠️ Error clearing FCM_ID on Sales Executive logout: $e");
                        });
                      }
                      await prefs.clear();
                      if (context.mounted) {
                        Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => LoginScreenForRiviere()),
                                (Route<dynamic> route) => false);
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

  void lockAppExecutive() {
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
  void lockAppServiceTech() {
    mRoot.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        List<String> versions = map[!Platform.isIOS ? 'SERVICE_TECHNICIAN_VERSION' : 'iOSVersion'].toString().split(',');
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
  void lockAppSalesMan() {
    mRoot.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        List<String> versions = map[!Platform.isIOS ? 'SALES_MAN_VERSION' : 'iOSVersion'].toString().split(',');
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
  void lockAppRiviere() {
    mRoot.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        List<String> versions = map[!Platform.isIOS ? 'RIVIERE_VERSION' : 'iOSVersion'].toString().split(',');
        print(versions);
        debugPrint(appVersion.toString()+"app versionSSSEEEEEE");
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
  void lockAppOperator() {
    mRoot.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        List<String> versions = map[!Platform.isIOS ? 'STORE_OPERATOR_VERSION' : 'iOSVersion'].toString().split(',');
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
  void lockAppSalesManager() {
    mRoot.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        List<String> versions = map[!Platform.isIOS ? 'SALES_MANAGER_VERSION' : 'iOSVersion'].toString().split(',');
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
  void lockAppDriver() {
    mRoot.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        List<String> versions = map[!Platform.isIOS ? 'DRIVER_VERSION' : 'iOSVersion'].toString().split(',');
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
  // void lockAppOperator() {
  //   mRoot.child("0").onValue.listen((event) {
  //     if (event.snapshot.value != null) {
  //       Map<dynamic, dynamic> map = event.snapshot.value as Map;
  //       List<String> versions = map[!Platform.isIOS ? 'STORE_OPERATOR_VERSION' : 'STORE_OPERATOR_VERSION_iOS']
  //           .toString()
  //           .split(',');
  //
  //       print(versions);
  //       print(appVersion.toString() + " app version STORE OPERATOR");
  //
  //       if (!versions.contains(appVersion)) {
  //         String ADDRESS = map[!Platform.isIOS ? 'ADDRESS' : 'ADDRESS_iOS'].toString();
  //         String button = map['BUTTON'].toString();
  //         String text = map['TEXT'].toString();
  //
  //
  //         runApp(
  //           MultiProvider(
  //             providers: [
  //               ChangeNotifierProvider(create: (context) => PaginationProvider(),),
  //               ChangeNotifierProvider(create: (context) => ReportsProvider(),),
  //               ChangeNotifierProvider(create: (context) => MainProvider(),),
  //               ChangeNotifierProvider(create: (context) => SalesExecutiveProvider(),),
  //               ChangeNotifierProvider(create: (context) => SalesmenHomescreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => ServiceAgreementProviderForSalesMan(),),
  //               ChangeNotifierProvider(create: (context) => SaleReportScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => PaginationScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => StoreManagerProvider(),),
  //               ChangeNotifierProvider(create: (context) => CustomerStatusScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => CustomerDetailsProvider(),),
  //               ChangeNotifierProvider(create: (context) => SalesExecutiveHomeScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => SalesmanProvider_SalesManager(),),
  //               ChangeNotifierProvider(create: (context) => SalesExecutiveScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => RouteProvider(),),
  //               ChangeNotifierProvider(create: (context) => ServiceTechProvider(),),
  //               ChangeNotifierProvider(create: (context) => SalesManagerHomeScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => DriverProviderForSalesManager(),),
  //               ChangeNotifierProvider(create: (context) => NotificationScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => FinanceManagerProvider(),),
  //               ChangeNotifierProvider(create: (context) => DashboardScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => CashierProvider(),),
  //               ChangeNotifierProvider(create: (context) => LoginScreenProviderFM(),),
  //               ChangeNotifierProvider(create: (context) => HeadCashierDashboardScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => HeadCashierProvider(),),
  //               ChangeNotifierProvider(create: (context) => StoreManagerWebProvider(),),
  //               ChangeNotifierProvider(create: (context) => DashboardScreenProviderForStoreManager(),),
  //               ChangeNotifierProvider(create: (context) => InventoryScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => AdminProvider(),),
  //               ChangeNotifierProvider(create: (context) => DashboardScreenProviderForAdmin(),),
  //               ChangeNotifierProvider(create: (context) => AdminWebProvider(),),
  //               ChangeNotifierProvider(create: (context) => AdminProviderTwo(),),
  //               ChangeNotifierProvider(create: (context) => HomeScreenProviderForCC(),),
  //               ChangeNotifierProvider(create: (context) => HomeScreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => BranchProvider(),),
  //               ChangeNotifierProvider(create: (context) => InventoryProvider(),),
  //               ChangeNotifierProvider(create: (context) => ServiceAgreementProviderForSalesMan(),),
  //               ChangeNotifierProvider(create: (context) => DashboardScreenProviderForBM(),),
  //               ChangeNotifierProvider(create: (context) => SideBarProvider(),),
  //               ChangeNotifierProvider(create: (context) => SalesProvider(),),
  //               ChangeNotifierProvider(create: (context) => CRMProvider(),),
  //               ChangeNotifierProvider(create: (context) => CustomerProvider(),),
  //               ChangeNotifierProvider(create: (context) => ServiceArgmntProvider(),),
  //               ChangeNotifierProvider(create: (context) => SubscriberProvider(),), ChangeNotifierProvider(create: (context) => ServiceArgmntProvider(),),
  //               ChangeNotifierProvider(create: (context) => ServiceAgreementSEProvider(),),
  //               ChangeNotifierProvider(create: (context) => GeneralProvider(),),
  //               ChangeNotifierProvider(create: (context) => DashboardScreenProviderForGM(),),
  //               ChangeNotifierProvider(create: (context) => LoginProvider(),),
  //               ChangeNotifierProvider(create: (context) => SalesProviderGM(),),
  //               ChangeNotifierProvider(create: (context) => SideBarProviderForGM(),),
  //               ChangeNotifierProvider(create: (context) => ServiceAgreementProviderGM(),),
  //               ChangeNotifierProvider(create: (context) => CreatephoneorderscreenProvider(),),
  //               ChangeNotifierProvider(create: (context) => DriverProvider(),),
  //               ChangeNotifierProvider(create: (context) => SaleReportScreenProviderForDriver(),),
  //               ChangeNotifierProvider(create: (context) => StoreOperator_provider(),),
  //               ChangeNotifierProvider(create: (context) => ServiceAgreementProviderForSE(),),
  //               ChangeNotifierProvider(create: (context) => PendingTaskProviderNew(),),
  //               // ChangeNotifierProvider(
  //               //   create: (context) => DatabaseFunctionProvider(),
  //               // ),
  //               ChangeNotifierProvider(create: (context) => SalesManagerReportProvider(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForAdmin(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForSE(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForSalesMan(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForDriver(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForServiceTechnician(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForStoreOperator(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForSalesManager(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForBM(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForFM(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForGM(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForHC(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForStoreManager(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForCashier(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForCustomerCare(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForCustomerCareManager(),),
  //               ChangeNotifierProvider(create: (context) => CustomerCareManagerDashboardProvider(),),
  //               ChangeNotifierProvider(create: (context) => CustomerCareWebMainProvider(),),
  //               //copy of customer care web main provider
  //               ChangeNotifierProvider(create: (context) => CustomerCareWebProvider(),),
  //               ChangeNotifierProvider(create: (context) => SalesManagerMainProvider(),),
  //               ChangeNotifierProvider(create: (context) => PaginationProviderTest(),),
  //               ChangeNotifierProxyProvider<SalesExecutiveProvider, SalesManProvider>(create: (context) => SalesManProvider(context.read<SalesExecutiveProvider>()), update: (context, salesExecutiveProvider, previous) => previous!..update(salesExecutiveProvider),),
  //               ChangeNotifierProvider(create: (_) => MobileNumberProvider(),),
  //               ChangeNotifierProvider(create: (context) => DbProviderForStoreOperator(),),
  //               ChangeNotifierProvider(create: (context) => ActivityLogsProvider(),),
  //               ChangeNotifierProvider(create: (context) => DBProviderForStoreManager(),),
  //               ChangeNotifierProvider(create: (context) => PendingTasksProvider(),),
  //               ChangeNotifierProvider(create: (context) => ServiceAgreementProvider(),),
  //               ChangeNotifierProvider(create: (context) => HeadCashierMainProvider(),),
  //               ChangeNotifierProvider(create: (context) => CashierSettlementProvider(),),
  //               ChangeNotifierProvider(create: (context) => AuthProviderForServiceTechnician(),),
  //               ChangeNotifierProvider(create: (context) => MapProvider(),),
  //               ChangeNotifierProvider(create: (context) => Servicerequestcontrollers(),),
  //               ChangeNotifierProvider(create: (context) => FinanaceManagerMainProvider(),),
  //               ChangeNotifierProvider(create: (context) => StoreManagerNotificationProvider(),),
  //               ChangeNotifierProvider(create: (context) => ServiceTechnicianProvider()),
  //               ChangeNotifierProvider(create: (context) => ForTestProvider()),
  //               ChangeNotifierProvider(create: (context) => CallbackAlertProvider()),
  //               ChangeNotifierProvider(create: (context) => BranchManagerProvider()),
  //               ChangeNotifierProvider(create: (context) => BranchManagerSalesProvider()),
  //               // Add ALL your providers here
  //             ],
  //             child: MaterialApp(
  //               debugShowCheckedModeBanner: false,
  //               home: UpdateNewLock(
  //                 ADDRESS: ADDRESS,
  //                 button: button,
  //                 text: text,
  //                 userType: 'STORE_OPERATOR',
  //                 currentVersion: appVersion!,
  //               ),
  //             ),
  //           ),
  //         );
  //       }
  //     }
  //   });
  // }



  String? appVersion;
  String currentVersion='';
  String buildNumber="";
  Future<void> getAppVersion() async {
    PackageInfo.fromPlatform().then((value) {
      currentVersion=value.version;
      buildNumber = value.buildNumber;
      // appVersion=buildNumber;
      appVersion = '${value.version.split('.')[0]}.${value.version.split('.')[1]}';
      print(appVersion.toString()+"edfesappversion");

      notifyListeners();
    });

  }

  /// whatsapp otp

  String apiOtpHashCode = "";

  Future<int> sendWhatsappOtp(String mobileNumber) async {
    final Dio dio = Dio();

    print("Mobile Number: $mobileNumber");

    const String smsUrl = 'https://otp-backend-riviere-286707382981.us-central1.run.app/whatsapp-otp';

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

    const String smsUrl = 'https://otp-backend-riviere-286707382981.us-central1.run.app/verify-otp';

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
