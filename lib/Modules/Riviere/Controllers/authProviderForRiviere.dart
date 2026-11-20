import 'dart:async';
import 'dart:math';
import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/loginScreen/otpVerificationForSalesMan.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/myColors.dart';
import '../../Driver/Provider/authProviderForDriver.dart';
import '../../Sales Executive/controller/authProviderForSE.dart';
import '../../SalesManager/controllers/authProviderForSalesManager.dart';
import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../Salesman/views/loginScreen/loginScreenForSalesMan.dart';
import '../../Service Technician/controllers/authProviderForServiceTechnician.dart';
import '../../Store Operator/Provider/authProviderForStoreOperator.dart';
import '../Views/loginScreenForRiviere.dart';
import '../Views/otpVerificationForRiviere.dart';
import '../Views/driver_inspection_screen.dart';

class AuthProviderForRiviere with ChangeNotifier {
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

  AuthProviderForRiviere() {
    getPackageName();
    // lockApp();
    // getAppVersion();
    otpController = TextEditingController();
    // initConnectivity();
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
              await authorizeStaffByRole(mobileController.text, context);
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

  void clearLoginControllers(){
    mobileController.clear();
    isLoading = false;
    notifyListeners();
  }

  String staffId="";
  String staffName="";
  String staffPhone= "";
  String staffRegion= "";
  String staffRegionId="";
  String staffRoute = "";
  List<String> staffRouteId = [];
  String staffEmployeeId="";
  String staffDesignation="";
  Future<void> refreshUserDataInBackground(String phoneNumber, BuildContext context) async {
    try {
      print("Background refresh started for phone: $phoneNumber");

      await authorizeStaffByRole(phoneNumber, context);

      print("Background refresh completed successfully");
    } catch (e) {
      print('Background refresh failed: $e');
    }
  }

  Future<bool> authorizeStaffByRole(
      String phoneNumber,
      BuildContext context,
      )
  async {
    print("hellow");
    AuthProviderForDriver driverAuthPro = Provider.of<AuthProviderForDriver>(context, listen: false);
    AuthProviderForSE seAuthPro = Provider.of<AuthProviderForSE>(context, listen: false);
    AuthProviderForSalesManager salesManagerAuthPro = Provider.of<AuthProviderForSalesManager>(context, listen: false);
    AuthProviderForStoreOperator storeOperatorAuthPro = Provider.of<AuthProviderForStoreOperator>(context, listen: false);
    AuthProviderForServiceTechnician serviceTechAuthPro = Provider.of<AuthProviderForServiceTechnician>(context, listen: false);
    AuthProviderForSalesMan salesManPro = Provider.of<AuthProviderForSalesMan>(context, listen: false);
    final prefs = await SharedPreferences.getInstance();
    print(phoneNumber);
    print("phoneNumber");
    final staffSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .limit(1)
        .get();

    if (staffSnapshot.docs.isEmpty) {
      if (context.mounted) {
        callNextReplacement(const LoginScreenForRiviere(), context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Mobile number not found or You are not a Staff"),
            backgroundColor: Colors.red,
          ),
        );
      }
      return false;
    }
    print("hhajsdasodaod");
    if (!context.mounted) return false;
    final staffDoc = staffSnapshot.docs.first;
    final staffData = staffDoc.data();
    if (staffData["STATUS"] == "INACTIVE" ||
        staffData["ACTIVE_CUSTOMER"] == "NO" ||
        staffData["IS_DEACTIVATED"] == true) {
      callNextReplacement(const LoginScreenForRiviere(), context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Your account has been deactivated. Please contact admin."),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }
    final jobRole = staffData["STAFF_JOB_ROLE"] ?? "";

    List<String> mobileRoles = [
      "Salesman",
      "Driver",
      "Sales Executive",
      "Sales Manager",
      "Store Operator"
    ];

    if (mobileRoles.contains(jobRole)) {
      try {
        String? fcmToken = await FirebaseMessaging.instance.getToken();
        if (fcmToken != null && fcmToken.isNotEmpty) {
          await db.collection("STAFF_DETAILS").doc(staffDoc.id).update({
            "FCM_ID": fcmToken,
            "FCM_ID_UPDATED_AT": DateTime.now(),
          });
          print("FCM Token updated successfully for $phoneNumber: $fcmToken");
        }
      } catch (e) {
        print("Failed to update FCM ID in STAFF_DETAILS: $e");
      }
    }

    switch (jobRole) {
      case "Salesman":
        prefs.setString('commonPhoneNumber', phoneNumber);
        FirestoreLogger.I.setLocalContext(
          moduleName: 'Salesman',
          screenName: 'Salesman Home Screen',
        );
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? phoneNumber,
          userName: prefs.getString('userName'),
          userRole: 'Salesman',
          route: prefs.getString('route'),
          jobRole: jobRole,
          region: prefs.getString('region'),
          deviceInfo: 'Mobile',
        );
        await salesManPro.userAuthorizedForSalesMan(phoneNumber, context);
        break;

      case "Driver":
        prefs.setString('commonPhoneNumber', phoneNumber);
        FirestoreLogger.I.setLocalContext(
          moduleName: 'Driver',
          screenName: 'Driver Home Screen',
        );
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? phoneNumber,
          userName: prefs.getString('userName'),
          userRole: 'Driver',
          route: prefs.getString('route'),
          jobRole: jobRole,
          region: prefs.getString('region'),
          deviceInfo: 'Mobile',
        );
        // call inspection method after authorize driver for daily vehicle inspection in ROUTE base 
        await checkDriverVehicleInspection(
          context: context,
          staffId: staffDoc.id,
        );
        break;

      case "Sales Executive":
        prefs.setString('commonPhoneNumber', phoneNumber);
        FirestoreLogger.I.setLocalContext(
          moduleName: 'SalesExecutive',
          screenName: 'SE Home Screen',
        );
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? phoneNumber,
          userName: prefs.getString('userName'),
          userRole: 'Sales Executive',
          route: prefs.getString('route'),
          jobRole: jobRole,
          region: prefs.getString('region'),
          deviceInfo: 'Mobile',
        );
        await seAuthPro.userAuthorizedForSE(phoneNumber, context);
        break;

      case "Sales Manager":
        prefs.setString('commonPhoneNumber', phoneNumber);
        FirestoreLogger.I.setLocalContext(
          moduleName: 'SalesManager',
          screenName: 'SalesManager Home Screen',
        );
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? phoneNumber,
          userName: prefs.getString('userName'),
          userRole: 'Sales Manager',
          jobRole: jobRole,
          region: prefs.getString('region'),
          deviceInfo: 'Mobile',
        );
        await salesManagerAuthPro.userAuthorizedForSalesManager(phoneNumber, context);
        break;

      case "Store Operator":
        prefs.setString('commonPhoneNumber', phoneNumber);
        FirestoreLogger.I.setLocalContext(
          moduleName: 'StoreOperator',
          screenName: 'Store Operator Home Screen',
        );
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('operatorPhone') ?? phoneNumber,
          userName: prefs.getString('operatorName'),
          userRole: 'Store Operator',
          jobRole: jobRole,
          region: prefs.getString('operatorRegion'),
          deviceInfo: 'Mobile',
        );
        await storeOperatorAuthPro.userAuthorizedForStoreOperator(phoneNumber, context);
        break;

      case "Service Technician":
        prefs.setString('commonPhoneNumber', phoneNumber);
        FirestoreLogger.I.setLocalContext(
          moduleName: 'ServiceTechnician',
          screenName: 'Service Technician Home Screen',
        );
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? phoneNumber,
          userName: prefs.getString('userName'),
          userRole: 'Service Technician',
          route: prefs.getString('route'),
          jobRole: jobRole,
          region: prefs.getString('region'),
          deviceInfo: 'Mobile',
        );
        await serviceTechAuthPro.userAuthorizedForServiceTechnician(phoneNumber, context);
        break;

      default:
        prefs.setString('commonPhoneNumber', phoneNumber);
        await salesManPro.userAuthorizedForSalesMan(phoneNumber, context);
    }
    return true;
  }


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


  Future<void> sendOTP(BuildContext context,String mobileNumber) async {
    if (isLoading) return;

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

    final QuerySnapshot adminSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: mobileNumber)
        // .where("STAFF_JOB_ROLE", isEqualTo: "Salesman")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or You are not a Staff"),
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
          'MOBILE': mobileNumber,
          'OTP': generatedOTP,
          'DESIGNATION':'Salesman',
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
        callNextReplacement(OtpVerificationScreenRiviere(phone: mobileNumber,), context);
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
  Future<void> verifyOtp(BuildContext context,String mobileNumber) async {
    if (isLoading) return;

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
          'DESIGNATION':'Salesman',
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        bool authorized = await authorizeStaffByRole(mobileNumber, context);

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

  isLoadingLogin(){
    isLoading = true;
    notifyListeners();
  }
  dismissLoginBool(){
    isLoading = false;
    notifyListeners();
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
              Consumer2<SalesManProvider,AuthProviderForRiviere>(
                  builder: (context32,salesmanPro,authPro,child) {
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
                            prefs.clear();
                            mobileController.clear();
                            otpController.clear();
                            authPro.clearLoginControllers();
                            salesmanPro.clearCachedSection();
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(builder: (context) => const LoginScreenForRiviere()),
                                    (Route<dynamic> route) => false);
                            notifyListeners();
                          }),
                    );
                  }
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
