import 'dart:async';
import 'dart:math';
import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;

import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/loginScreen/loginScreenForSalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'package:riviere/Modules/Sales%20Manager%20(web)/views/HomeScreen/homeScreenForSMWeb.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../updateScreen.dart';
import '../../Riviere/Views/loginScreenForRiviere.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Salesman/views/loginScreen/loginScreenForSalesMan.dart';
import '../modalClass/staffModel.dart';

class AuthProviderForSalesManager with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();

  String _mobileNumber = '';
  String adminId =
      'Mgrlogin${DateTime.now().microsecondsSinceEpoch.toString()}';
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
  String staffId = "";
  String staffName = "";
  String staffPhone = "";
  String salesManagerFirstName = "";
  AuthProviderForSalesManager() {
    getAppVersion();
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
  String? packageName;

  Future<void> getPackageName() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    packageName = packageInfo.packageName;
    notifyListeners();
    print("${packageName}  packagenameee");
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

  void setLoading(bool value) {
    _isLoading = value;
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

  void checkValueForKey(String targetKey, String pin, BuildContext context) {
    _isLoading = true;
    notifyListeners();
    mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
      if (databaseEvent.snapshot.exists) {
        Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;

        map.forEach((key, value) {
          String keyControllerValue = key.toString();
          String valueControllerValue = value.toString();

          if (keyControllerValue == targetKey) {
            if (valueControllerValue == pin) {
              userAuthorizedForSalesManager(mobileController.text, context);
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
          }
        });
      }
    });
  }

  Future<void> sendOTP(BuildContext context) async {
    if (_isLoading) return;

    // if (!_isConnected) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text("No internet connection. Please check and try again."),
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

    try {
      // 🔍 Fetch matching sales manager using mobile number
      final QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: _mobileNumber)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Manager')
          .get();

      if (snapshot.docs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content:
                Text("Mobile number not found or You are not a Sales Manager"),
            backgroundColor: Colors.red,
          ),
        );
        _isLoading = false;
        notifyListeners();
        return;
      }

      // ✅ Extract staff data
      final data = snapshot.docs.first.data() as Map<String, dynamic>;
      if (data["STATUS"] == "INACTIVE" ||
          data["ACTIVE_CUSTOMER"] == "NO" ||
          data["IS_DEACTIVATED"] == true) {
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
      final staff = StaffModel.fromMap(data);

      // 🔐 Generate and send OTP
      String generatedOTP = _generateOTP();
      _otp = generatedOTP;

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

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        _startTimer();
        print("generate otp $generatedOTP");
        await db.collection("LOGINS").doc(staff.id).set({
          'MOBILE': _mobileNumber,
          'OTP': generatedOTP,
          'DESIGNATION': 'Sales Manager',
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        });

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
            builder: (context) => OtpVerificationScreenSalesManager(
              addedById: staff.id,
              addedByName: staff.name,
              addedByPhone: staff.phoneNumber,
              salesmanregion: staff.region,
            ),
          ),
        );
      } else {
        throw Exception('HTTP Error: ${response.statusCode}');
      }
    } catch (e) {
      print("Error sending OTP: $e");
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
      String addedByPhone, String salesmanregion) async {
    if (_isLoading) return; // Prevent multiple taps
    //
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

    if (enteredOTP == _otp) {
      try {
        await db.collection("LOGINS").doc(adminId).set({
          'MOBILE': _mobileNumber,
          'OTP': _otp,
          'DESIGNATION': 'Sales Manager',
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        userAuthorizedForSalesManager(addedByPhone, context);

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

  Future<void> userAuthorizedForSalesManager(
      String? phoneNumber, BuildContext context) async {
    final QuerySnapshot staffSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Manager')
        .get();
    if (staffSnapshot.docs.isNotEmpty) {
      Map<dynamic, dynamic> map = staffSnapshot.docs.first.data() as Map;
      if (map["STATUS"] == "INACTIVE" ||
          map["ACTIVE_CUSTOMER"] == "NO" ||
          map["IS_DEACTIVATED"] == true) {
        callNextReplacement(LoginScreenForRiviere(), context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Your account has been deactivated. Please contact administrator."),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String staffId = map["STAFF_ID"] ?? "";
      String staffName = map["STAFF_NAME"] ?? "";
      String staffPhone = map["STAFF_PHONE_NUMBER"] ?? "";
      String staffRegion = map["STAFF_REGION"] ?? "";
      String staffRegionId = map["STAFF_REGION_ID"] ?? "";
      salesManagerFirstName = map["FIRST_NAME"]?.toString().trim() ?? "";

      String staffJobRole = map["STAFF_JOB_ROLE"] ?? "";
      String staffEmployeeId = map["STAFF_EMPLOYEE_ID"] ?? "";

      await prefs.setStringList(
          'routeNo', List<String>.from(map["STAFF_ROUTE"] ?? []));

      List<String> routeNo = prefs.getStringList('routeNo') ?? [];

      prefs.setString('userName', staffName);
      prefs.setString('userId', staffId);
      prefs.setString('employeeId', staffEmployeeId);
      prefs.setString('phoneNumber', phoneNumber!);
      prefs.setString('commonPhoneNumber', phoneNumber!);
      prefs.setString('region', staffRegion);
      prefs.setString('regionId', staffRegionId);
      prefs.setString('job_role', staffJobRole);
      prefs.setString('salesManagerFirstName', salesManagerFirstName);
      if (kIsWeb) {
        callNextReplacement(
            HomeScreenForSalesManagerWeb(
              addedById: staffId,
              addedByName: staffName,
              addedByPhone: staffPhone,
              addedRegion: staffRegion,
              regionId: staffRegionId,
            ),
            context);
        return;
      }

      SalesManagerMainProvider smMainPro =
          Provider.of<SalesManagerMainProvider>(context, listen: false);
      SalesManagerHomeScreenProvider smHomePro =
          Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
      SalesExecutiveProvider exePro =
          Provider.of<SalesExecutiveProvider>(context, listen: false);
      exePro.fetchSalesExecutiveRoutes(staffRegionId, userJobRole: staffJobRole);
      print("$staffRegion heeeeee $staffRegionId");
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      // smHomePro.fetchTodayDeliveriesCount(staffRegionId,firstDate,endDate);
      // await smMainPro.getSalesManagerRoutes(staffRegionId);
      smHomePro.updateSelectedDate(day);

      smHomePro.fetchAllTabsCount(staffId, staffRegionId, firstDate, endDate);
      // smMainPro.fetchProductSalesReportForSm(regionId: staffRegionId, regionName: staffRegion, startDate: firstDate, endDate: endDate);
      smMainPro.finalTotalProductSales(
          staffRegionId, staffRegion, firstDate, endDate);
      // smMainPro.fetchSalesManagerRoutes(staffRegionId);
      // smMainPro.getRouteNumbersForChange(staffRegionId);
      smMainPro.activateOnVacationStaff(staffRegionId);
      // await smHomePro.fetchAllTabsCount(addedById, regionId, firstDate, endDate);
      // smMainPro.fetchFOCData(staffRegion);
      // smMainPro.fetchEnquiries(staffRegion,firstDate, endDate);
      smMainPro.setCurrentDate(day);
      smMainPro.setCurrentMonth(day);
      // await smMainPro.getBuildingSettings(staffRegionId);

      callNextReplacement(
          SalesManagerNavBarScreen(
            addedById: staffId,
            addedByName: staffName,
            addedByPhone: staffPhone,
            salesmanRegion: staffRegion,
            sMRegionId: staffRegionId,
          ),
          context);
    } else {
      showSnackbar(context, "Sales Manager not exist  ${phoneNumber!}");
      // callNextReplacement(LoginScreenForSalesManager(addedById: '',addedByName:'' ,addedByPhone:'' ,), context);
      callNextReplacement(LoginScreenForRiviere(), context);
      debugPrint("Sales Manager not exist  ${phoneNumber!}");
    }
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

  logOutAlertSM(BuildContext context) {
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
                          prefs.getString('staffId');
                      if (staffId != null && staffId.isNotEmpty) {
                        FirebaseFirestore.instance
                            .collection('STAFF_DETAILS')
                            .doc(staffId)
                            .set({'FCM_ID': ''}, SetOptions(merge: true))
                            .then((_) {
                          print("✅ Cleared FCM_ID in STAFF_DETAILS for Sales Manager: $staffId");
                        }).catchError((e) {
                          print("⚠️ Error clearing FCM_ID on Sales Manager logout: $e");
                        });
                      }
                      await prefs.clear();

                      mobileController.clear();
                      _mobileNumber = '';

                      if (context.mounted) {
                        Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                                builder: (context) => LoginScreenForRiviere()),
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
}
