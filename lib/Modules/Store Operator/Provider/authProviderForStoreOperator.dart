import 'dart:async';
import 'dart:math';
import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';

import 'package:riviere/Modules/Store%20Operator/views/loginScreen/otpVerification_Screen.dart';
import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/updateScreen.dart';

import '../../Riviere/Controllers/authProviderForRiviere.dart';
import '../../Riviere/Views/loginScreenForRiviere.dart';
import '../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../Salesman/views/loginScreen/loginScreenForSalesMan.dart';

class AuthProviderForStoreOperator with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  // Store Operator data
  String operatorEmployeeId = "";
  String operatorName = "";
  String operatorPhone = "";
  String operatorRegion = "";
  String operatorRegionId = "";
  String operatorStoreId = "";
  String operatorStoreName = "";
  String operatorFirstName = "";

  // Authentication state
  String _mobileNumber = '';
  String _otp = '';
  int _otpValidity = 60;
  String operatorId =
      'StoreOperatorLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String loginLogId =
      'SOlogin${DateTime.now().microsecondsSinceEpoch.toString()}';

  // App information
  String? packageName;
  String currentVersion = '';
  String buildNumber = "";

  // State flags
  bool _canResendOtp = true;
  bool _isLoading = false;
  bool _isConnected = true;
  bool get isConnected => _isConnected;

  // Timers
  Timer? _timer;
  Timer? _smsTimer;
  Timer? _connectivityTimer;

  // Connectivity
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  // SMS
  SmsQuery query = SmsQuery();

  // Fixed OTP list
  List<String> fixedOtpList = [];

  AuthProviderForStoreOperator() {
    _selectedDate = DateTime.now();
    lockApp();
    getPackageName();
    getAppVersion();
    // fixedOtpChecking();
    otpController = TextEditingController();
    // initConnectivity();
  }

  // Getters
  String get mobileNumber => _mobileNumber;
  String get formattedTime => _otpValidity.toString();
  bool get canResendOtp => _canResendOtp;
  bool get isLoading => _isLoading;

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

  // // Initialize connectivity monitoring
  // void initConnectivity() {
  //   _connectivitySubscription =
  //       _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
  //     _checkConnectivity();
  //   });
  //
  //   // Check connectivity every 30 seconds
  //   _connectivityTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
  //     _checkConnectivity();
  //   });
  // }

  // Check internet connectivity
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

  // Update mobile number
  void updateMobileNumber(String number) {
    _mobileNumber = number;
    notifyListeners();
  }

  // Update OTP field
  void updateOTP(String otpValue) {
    otpController.text = otpValue;
    notifyListeners();
  }

  // Start OTP validity timer
  void _startTimer() {
    print("Starting timer..."); // Debug print
    _otpValidity = 60;
    _canResendOtp = false;
    notifyListeners();

    _timer?.cancel(); // Cancel any existing timer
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

  // Generate a random 6-digit OTP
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

  // Send OTP to the provided mobile number


  Future<void> sendOTP(BuildContext context, String addedById,
      String addedByName, String addedByPhone) async {
    if (_isLoading) return;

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
          content: Text(
              "Please enter your mobile number or You are not a Store Operator"),
          backgroundColor: Colors.red,
        ),
      );
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      final QuerySnapshot operatorSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
          .where("STAFF_JOB_ROLE", isEqualTo: "Store Operator")
          .get();

      if (operatorSnapshot.docs.isEmpty) {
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

      final staffData = operatorSnapshot.docs.first.data() as Map<String, dynamic>;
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

      String operatorDocId = operatorSnapshot.docs.first.id;

      // For fixed OTP users, skip SMS sending
      if (fixedOtpList.contains(_mobileNumber)) {
        await db.collection("LOGIN_LOGS").doc(loginLogId).set({
          'ADMIN_STAFF_ID': operatorDocId,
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
      } else {
        // Generate and send OTP via SMS for regular users
        String generatedOTP = _generateOTP();
        _otp = generatedOTP;
        print("Generated OTP: $_otp"); // Debug print

        String template = "OTP+for+your+mobile+number+verification+is+$_otp.Spinecodes";

        final uri = Uri.parse('https://m1.sarv.com/api/v2.0/sms_campaign.php''?token=140634824266559c35cb5aa4.81948085'
            '&user_id=76595417'
            '&route=TR'
            '&template_id=13908'
            '&sender_id=SPINEO'
            '&language=EN'
            '&template=$template'
            '&contact_numbers=$_mobileNumber');

        final response = await http.get(uri);
        print("API Response: ${response.body}"); // Debug print

        if (response.statusCode == 200) {
          // Start timer immediately after successful OTP send
          _startTimer();

          await db.collection("LOGIN_LOGS").doc(loginLogId).set({
            'ADMIN_STAFF_ID': operatorDocId,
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

  // Verify OTP and login
  Future<void> login(BuildContext context, String addedById, String addedByName,
      String addedByPhone) async {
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
          content: Text(
              "Please enter your mobile number Or You are not a Store Operator"),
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
            'DESIGNATION': "Store Operator",
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

          // Save the user data and proceed to home screen
          await userAuthorizedForStoreOperator(_mobileNumber, context);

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
      } else {
        // For regular users, verify against the OTP sent via SMS
        if (enteredOTP == _otp) {
          await db.collection("LOGIN_LOGS").doc(loginLogId).set({
            'ADMIN_DOC_ID': loginLogId,
            'MOBILE': _mobileNumber,
            'OTP': _otp,
            'DESIGNATION': "Store Operator",
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

          // Save the user data and proceed to home screen
          await userAuthorizedForStoreOperator(_mobileNumber, context);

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

  // Listen for SMS containing OTP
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
                  print("SMS OTP matched: $otp");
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

  // Extract OTP from SMS message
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

  // Authorize store operator and load their data
  // Future<void> userAuthorizedForStoreOperator(String? phoneNumber, BuildContext context)
  // async {
  //   operatorEmployeeId = "";
  //   operatorId = "";
  //   operatorName = "";
  //   operatorPhone = "";
  //   operatorRegion = "";
  //   operatorRegionId = "";
  //   operatorStoreId = "";
  //   operatorStoreName = "";
  //
  //   debugPrint("Authorizing store operator with phone: $phoneNumber");
  //   DbProviderForStoreOperator storeOperatorProvider =
  //       Provider.of<DbProviderForStoreOperator>(context, listen: false);
  //
  //   final QuerySnapshot operatorSnapshot = await db
  //       .collection("STAFF_DETAILS")
  //       .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
  //       .where("STAFF_JOB_ROLE", isEqualTo: "Store Operator")
  //       .get();
  //
  //   if (operatorSnapshot.docs.isNotEmpty) {
  //     print("Found store operator record");
  //     Map<dynamic, dynamic> map = operatorSnapshot.docs.first.data() as Map;
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //
  //     operatorId = map["STAFF_ID"] ?? "";
  //     operatorName = map["STAFF_NAME"] ?? "";
  //     operatorPhone = map["STAFF_PHONE_NUMBER"] ?? "";
  //     operatorRegion = map["STAFF_REGION"] ?? "";
  //     operatorRegionId = map["STAFF_REGION_ID"] ?? "";
  //     operatorEmployeeId = map["STAFF_EMPLOYEE_ID"] ?? "";
  //     operatorStoreId = map["STAFF_STORE_ID"] ?? "";
  //     operatorStoreName = map["STAFF_STORE_NAME"] ?? "";
  //     print("Loaded operator data:");
  //     print("ID: $operatorId");
  //     print("Name: $operatorName");
  //     print("Phone: $operatorPhone");
  //     print("Region: $operatorRegion");
  //     print("Region ID: $operatorRegionId");
  //     print("Employee ID: $operatorEmployeeId");
  //     print("Store ID: $operatorStoreId");
  //     print("Store Name: $operatorStoreName");
  //     // Save all relevant operator data to SharedPreferences
  //     await prefs.setBool('isLoggedIn', true);
  //     prefs.setString('operatorEmployeeId', operatorEmployeeId);
  //     prefs.setString('operatorPhoneNumber', phoneNumber!);
  //     prefs.setString('operatorRegion', operatorRegion);
  //     prefs.setString('operatorRegionId', operatorRegionId);
  //     prefs.setString('operatorId', operatorId);
  //     prefs.setString('operatorName', operatorName);
  //     prefs.setString('operatorStoreId', operatorStoreId);
  //     prefs.setString('operatorStoreName', operatorStoreName);
  //
  //     //if (packageName == "com.spine.storeoperator") {
  //     // Initialize necessary data for the store operator
  //     storeOperatorProvider.checkStoreOperatorExists(context, operatorPhone);
  //     storeOperatorProvider.getNotification();
  //
  //     Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(
  //             builder: (context) => NavBar_storeOparator(
  //                   addedById: operatorId,
  //                   addedByName: operatorName,
  //                   addedByPhone: operatorPhone,
  //               regionId: operatorRegionId,
  //                 )));
  //     // }
  //   }
  // }


  Future<void> userAuthorizedForStoreOperator(String? phoneNumber, BuildContext context) async {
    operatorEmployeeId = "";
    operatorId = "";
    operatorName = "";
    operatorFirstName = "";
    operatorPhone = "";
    operatorRegion = "";
    operatorRegionId = "";
    operatorStoreId = "";
    operatorStoreName = "";

    // debugPrint("⏳ Authorizing store operator with phone: $phoneNumber at ${DateTime.now()}");

    DbProviderForStoreOperator storeOperatorProvider =
    Provider.of<DbProviderForStoreOperator>(context, listen: false);

    final startQuery = DateTime.now();
    debugPrint("📡 Starting Firestore query at $startQuery");

    final QuerySnapshot operatorSnapshot = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
        .where("STAFF_JOB_ROLE", isEqualTo: "Store Operator")
        .get();

    final endQuery = DateTime.now();
    // debugPrint("✅ Firestore query finished at $endQuery , took: ${endQuery.difference(startQuery).inMilliseconds} ms");

    if (operatorSnapshot.docs.isNotEmpty) {
      // debugPrint("📌 Found operator record at ${DateTime.now()}");

      Map<dynamic, dynamic> map = operatorSnapshot.docs.first.data() as Map;
      if (map["STATUS"] == "INACTIVE" ||
          map["ACTIVE_CUSTOMER"] == "NO" ||
          map["IS_DEACTIVATED"] == true) {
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
      SharedPreferences prefs = await SharedPreferences.getInstance();

      final startPrefs = DateTime.now();
      // debugPrint("💾 Writing SharedPreferences at $startPrefs");

      operatorId = map["STAFF_ID"] ?? "";
      operatorName = map["STAFF_NAME"] ?? "";
      operatorPhone = map["STAFF_PHONE_NUMBER"] ?? "";
      operatorRegion = map["STAFF_REGION"] ?? "";
      operatorRegionId = map["STAFF_REGION_ID"] ?? "";
      operatorEmployeeId = map["STAFF_EMPLOYEE_ID"] ?? "";
      operatorStoreId = map["STAFF_STORE_ID"] ?? "";
      operatorStoreName = map["STAFF_STORE_NAME"] ?? "";
      operatorFirstName = map["FIRST_NAME"]?.toString().trim() ?? "";

      await prefs.setBool('isLoggedIn', true);
      prefs.setString('operatorEmployeeId', operatorEmployeeId);
      prefs.setString('operatorPhoneNumber', phoneNumber!);
      prefs.setString('commonPhoneNumber', phoneNumber);
      prefs.setString('operatorRegion', operatorRegion);
      prefs.setString('operatorRegionId', operatorRegionId);
      prefs.setString('operatorId', operatorId);
      prefs.setString('operatorName', operatorName);
      prefs.setString('operatorStoreId', operatorStoreId);
      prefs.setString('operatorStoreName', operatorStoreName);
      prefs.setString('operatorFirstName', operatorFirstName);
print("region.........."+operatorRegion);
      final endPrefs = DateTime.now();
      // debugPrint("✅ SharedPreferences saved at $endPrefs , took: ${endPrefs.difference(startPrefs).inMilliseconds} ms");

      final startProvider = DateTime.now();
      // debugPrint("📲 Calling provider methods at $startProvider");

      storeOperatorProvider.checkStoreOperatorExists(context, operatorPhone);
      storeOperatorProvider.getNotification();
      storeOperatorProvider.loadRoutesForRegion(operatorRegion);
      final endProvider = DateTime.now();
      // debugPrint("✅ Provider methods done at $endProvider , took: ${endProvider.difference(startProvider).inMilliseconds} ms");

      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => NavBar_storeOparator(
                addedById: operatorId,
                addedByName: operatorName,
                addedByPhone: operatorPhone,
                regionId: operatorRegionId,
                regionName: operatorRegion,
              )));

      // debugPrint("🚀 Navigation started at ${DateTime.now()}");
    }
  }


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
                      finish(context);
                    }),
              ),
              Container(
                height: 35,
                width: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: violet3F9D),
                  color: violet3F9D,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextButton(
                    child: const Text(
                      'Yes',
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: () async {SharedPreferences prefs = await SharedPreferences.getInstance();prefs.clear();
                    AuthProviderForRiviere authProviderForSalesMan=Provider.of<AuthProviderForRiviere>(context,listen: false);

                    Provider.of<DbProviderForStoreOperator>(context, listen: false).clearFirebaseCache();
                    FirebaseFirestore.instance.terminate();
                    await FirebaseFirestore.instance.clearPersistence();
                    FirebaseFirestore.instance.settings = Settings(persistenceEnabled: false);

                      mobileController.clear();
                      _mobileNumber = '';
                    authProviderForSalesMan.clearLoginControllers();
                      Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                              builder: (context) => LoginScreenForRiviere()),
                          // MaterialPageRoute(
                          //     builder: (context) => LoginScreenForStoreOperator(
                          //           addedById: operatorId,
                          //           addedByName: operatorName,
                          //           addedByPhone: operatorPhone,
                          //         )),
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


  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;

  void updateSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }



  // Check for app lock settings
  void lockApp() {
    // Implementation for app lock functionality
    // Can be expanded as needed
  }
}
