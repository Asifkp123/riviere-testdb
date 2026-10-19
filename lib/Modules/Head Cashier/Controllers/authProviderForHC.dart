import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/homeScreenForHeadCashier.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:universal_html/js.dart';

import '../../../Services/firestore_logger.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../Cashier(Web)/Controllers/cashierSettlementProvider.dart';
import 'HeadCashierMainProvider.dart';
import 'headCashierDashboardScreenController.dart';

class AuthProviderForHC with ChangeNotifier {

  // final FirebaseFirestore db = FirebaseFirestore.instance;
  // final TextEditingController mobileController = TextEditingController();
  // TextEditingController otpController = TextEditingController();
  // bool _isOtpSent = false;
  //
  // bool get isOtpSent => _isOtpSent;
  // String _mobileNumber = '';
  // String adminId = 'HCLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  // String _otp = '';
  // int _otpValidity = 30; // OTP expiry in seconds
  // Timer? _timer;
  //
  // bool _canResendOtp = true;
  // bool _isLoading = false;
  //
  // bool get canResendOtp => _canResendOtp;
  // bool get isLoading => _isLoading;
  //
  // String get mobileNumber => _mobileNumber;
  // String get formattedTime => _otpValidity.toString();
  //
  // void updateMobileNumber(String number) {
  //   _mobileNumber = number;
  //   notifyListeners();
  // }
  //
  // void updateOTP(String otpValue) {
  //   otpController.text = otpValue;
  //   notifyListeners();
  // }
  //
  // // Modified _startTimer method
  // void _startTimer() {
  //   _otpValidity = 30;
  //   _canResendOtp = false;
  //   notifyListeners();
  //
  //   _timer?.cancel();
  //   _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
  //     if (_otpValidity > 0) {
  //       _otpValidity--;
  //       notifyListeners();
  //     } else {
  //       _canResendOtp = true;
  //       timer.cancel();
  //       notifyListeners();
  //     }
  //   });
  // }
  //
  // // 🔹 Generate a random 6-digit OTP
  // String _generateOTP() {
  //   final Random random = Random();
  //   return (100000 + random.nextInt(900000)).toString(); // 6-digit OTP
  // }
  //
  // // Modified sendOTP method
  // Future<void> sendOTP(BuildContext context) async {
  //   if (_isLoading) return;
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
  //   // 🔹 Check if the number exists in AdminUsers collection and has ADMIN designation
  //   final QuerySnapshot adminSnapshot = await db
  //       .collection("STAFF_DETAILS")
  //       .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
  //       .where("STAFF_JOB_ROLE", isEqualTo: "Head Cashier")
  //       .get();
  //
  //   if (adminSnapshot.docs.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Mobile number not found or not an Head Cashier"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     _isLoading = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   // 🔹 Generate OTP
  //   String generatedOTP = _generateOTP();
  //   _otp = generatedOTP;
  //   print("Generated OTP: $_otp"); // Debugging
  //
  //   // 🔹 Clear OTP fields
  //   otpController.clear();
  //   notifyListeners(); // 🔹 Refresh UI
  //
  //   _startTimer();
  //
  //   try {
  //     String apiUrl =
  //         'https://m1.sarv.com/api/v2.0/sms_campaign.php?token=140634824266559c35cb5aa4.81948085&user_id=76595417&route=TR&template_id=13908&sender_id=SPINEO&language=EN&template=OTP+for+your+mobile+number+verification+is+$_otp.Spinecodes&contact_numbers=$_mobileNumber';
  //
  //     final dio = Dio();
  //     // final response = await dio.get(apiUrl);
  //     final response = await dio
  //         .get("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$apiUrl");
  //
  //     if (response.statusCode == 200) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("OTP sent successfully!"),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //       print("OTP Sent: $generatedOTP"); // Debugging
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("Failed to send OTP"),
  //           backgroundColor: Colors.red,
  //         ),
  //       );
  //       print("Failed to send OTP via API");
  //     }
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text("Error sending OTP: $e"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     print("Error sending OTP: $e");
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  //   _isOtpSent = true;
  //   notifyListeners();
  // }
  //
  // // 🔹 Validate OTP & Navigate to Next Screen
  // Future<void> login(BuildContext context) async {
  //   if (_mobileNumber.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please enter your mobile number"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   // 🔹 Get OTP entered by the user
  //   String enteredOTP = otpController.text;
  //
  //   if (enteredOTP.length < 6) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please enter the full 6-digit OTP"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   // 🔹 Compare entered OTP with stored OTP
  //   if (enteredOTP == _otp) {
  //     try {
  //       // 🔹 Save OTP and login timestamp to Firestore
  //       await db.collection("LOGINS").doc(adminId).set(
  //           {
  //             'MOBILE': _mobileNumber,
  //             'OTP': _otp,
  //             'DESIGNATION': 'Head Cashier',
  //             'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
  //           },
  //           SetOptions(
  //               merge: true)); // 🔹 Ensures existing data is not overwritten
  //
  //       // Show success message with duration and behavior
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("Login successful!"),
  //           backgroundColor: Colors.green,
  //           duration: Duration(seconds: 2),
  //           behavior: SnackBarBehavior.floating,
  //         ),
  //       );
  //
  //       // Add delay before navigation
  //       await Future.delayed(const Duration(milliseconds: 500));
  //
  //       // Navigate with mounted check
  //       if (context.mounted) {
  //         Navigator.pushReplacement(
  //           context,
  //           MaterialPageRoute(builder: (context) => HomeScreenForHeadCashier()),
  //         );
  //       }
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
  // }
  //
  // @override
  // void dispose() {
  //   _timer?.cancel();
  //   otpController.dispose();
  //   super.dispose();
  // }
  //
  // // user old data .............
  //
  // final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  // List<String> fixedOtpList = [];
  // void fixedOtpChecking() {
  //   fixedOtpList.clear();
  //   mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
  //     if (databaseEvent.snapshot.exists) {
  //       fixedOtpList.clear();
  //       Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;
  //       map.forEach((key, value) {
  //         fixedOtpList.add(key.toString());
  //       });
  //       notifyListeners();
  //     }
  //     notifyListeners();
  //   });
  //
  // }


  // final TextEditingController mobileController = TextEditingController();
  // final TextEditingController otpController = TextEditingController();
  //
  // bool isHeadCashier = false;
  // final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  //
  // List<String> fixedOtpList = [];
  //
  // String enteredMobile = '';
  // String enteredOtp = '';
  //
  // AuthProviderForHC() {
  //   fixedOtpChecking();
  // }
  //
  // void fixedOtpChecking() {
  //   fixedOtpList.clear();
  //   mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
  //     if (databaseEvent.snapshot.exists) {
  //       fixedOtpList.clear();
  //       Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;
  //       map.forEach((key, value) {
  //         fixedOtpList.add(value.toString());
  //       });
  //       notifyListeners();
  //     }
  //     notifyListeners();
  //   });
  // }
  //
  // void updateMobileNumber(String value) {
  //   enteredMobile = value;
  //   notifyListeners();
  // }
  //
  // // Update OTP
  // void updateOTP(String value) {
  //   enteredOtp = value;
  //   notifyListeners();
  // }
  //
  // Future<bool> validateHeadCashier(String phoneNumber) async {
  //   try {
  //     final snapshot = await FirebaseFirestore.instance.collection("STAFF_DETAILS").get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       for (var doc in snapshot.docs) {
  //         if (doc.data().containsKey("STAFF_PHONE_NUMBER") &&
  //             doc.data()["STAFF_PHONE_NUMBER"] == phoneNumber &&
  //             doc.data().containsKey("STAFF_JOB_ROLE") &&
  //             doc.data()["STAFF_JOB_ROLE"] == "Head Cashier") {
  //           return true;
  //         }
  //       }
  //       return false;
  //     } else {
  //       return false;
  //     }
  //   } catch (e) {
  //     print("Error validating head cashier: $e");
  //     return false;
  //   }
  // }
  //
  //
  // Future<void> saveUserDetailsToPrefs(String phoneNumber) async {
  //   try {
  //     final snapshot = await FirebaseFirestore.instance
  //         .collection("STAFF_DETAILS")
  //         .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
  //         .where("STAFF_JOB_ROLE", isEqualTo: "Head Cashier")
  //         .get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       Map<String, dynamic> userData =
  //       snapshot.docs.first.data() as Map<String, dynamic>;
  //
  //       SharedPreferences prefs = await SharedPreferences.getInstance();
  //
  //       prefs.setString('staffPhoneNumber', phoneNumber);
  //       prefs.setString('staffId', userData["STAFF_ID"] ?? "");
  //       prefs.setString('staffName', userData["STAFF_NAME"] ?? "");
  //       prefs.setString('staffRegionId', userData["STAFF_REGION_ID"] ?? "");
  //       prefs.setString('staffRegion', userData["STAFF_REGION"] ?? "");
  //       prefs.setString('staffJobRole', userData["STAFF_JOB_ROLE"] ?? "");
  //       prefs.setString('staffEmployeeId', userData["STAFF_EMPLOYEE_ID"] ?? "");
  //
  //       print("User details saved to SharedPreferences");
  //     }
  //   } catch (e) {
  //     print("Error saving user details: $e");
  //   }
  // }
  //
  // void login(BuildContext context) async {
  //   if (mobileController.text.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Please enter mobile number'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   if (otpController.text.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Please enter OTP'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   // Validate if the user is a Head Cashier
  //   isHeadCashier = await validateHeadCashier(mobileController.text.trim());
  //
  //   if (!isHeadCashier) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('You are not the head cashier! You are not authorized to use this app.'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   if (fixedOtpList.contains(otpController.text)) {
  //     // Store user data in Firebase for logging
  //     storeUserDataInFirebase();
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Login successful'),
  //         backgroundColor: Colors.green,
  //       ),
  //     );
  //
  //     callNextReplacement(HomeScreenForHeadCashier(), context);
  //   } else {
  //     // Login failed
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Incorrect OTP. Please try again.'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }
  // }
  //
  // void storeUserDataInFirebase() {
  //   final userRef = mRoot.child('users').child(mobileController.text);
  //
  //   userRef.set({
  //     'mobile': mobileController.text,
  //     'timestamp': DateTime.now().toString(),
  //   });
  // }
  //
  // @override
  // void dispose() {
  //   mobileController.dispose();
  //   otpController.dispose();
  //   super.dispose();
  // }

  final TextEditingController mobileController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  bool isHeadCashier = false;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();

  List<String> fixedOtpList = [];

  String enteredMobile = '';
  String enteredOtp = '';

  AuthProviderForHC() {
    fixedOtpChecking();
  }

  void fixedOtpChecking() {
    fixedOtpList.clear();
    mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
      if (databaseEvent.snapshot.exists) {
        fixedOtpList.clear();
        Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;
        map.forEach((key, value) {
          fixedOtpList.add(value.toString());
        });
        notifyListeners();
      }
      notifyListeners();
    });
  }

  void updateMobileNumber(String value) {
    enteredMobile = value;
    notifyListeners();
  }

  // Update OTP
  void updateOTP(String value) {
    enteredOtp = value;
    notifyListeners();
  }

  Future<bool> validateHeadCashier(String phoneNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'validateHeadCashier',
    );
    print("🔥 [HC Telemetry] validateHeadCashier started (phoneNumber=$phoneNumber)");
    try {
      session.trackQuery('STAFF_DETAILS', 'phone: $phoneNumber, jobRole: Head Cashier');
      final snapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
          .where("STAFF_JOB_ROLE", isEqualTo: "Head Cashier")
          .get();

      if (snapshot.docs.isEmpty) return false;
      final staffData = snapshot.docs.first.data();
      if (staffData["STATUS"] == "INACTIVE" ||
          staffData["ACTIVE_CUSTOMER"] == "NO" ||
          staffData["IS_DEACTIVATED"] == true) {
        return false;
      }

      final isValid = snapshot.docs.isNotEmpty;
      print("✅ [HC Telemetry] validateHeadCashier completed: isValid=$isValid");
      return isValid;
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error validating head cashier: $e");
      return false;
    } finally {
      session.end();
    }
  }

  Future<void> saveUserDetailsToPrefs(String phoneNumber, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'saveHeadCashierUserDetailsToPrefs',
    );
    print("🔥 [HC Telemetry] saveHeadCashierUserDetailsToPrefs started (phone=$phoneNumber)");
    try {
      session.trackQuery('STAFF_DETAILS', 'phone: $phoneNumber');
      final snapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: phoneNumber)
          .where("STAFF_JOB_ROLE", isEqualTo: "Head Cashier")
          .get();

      if (snapshot.docs.isNotEmpty) {
        Map<String, dynamic> userData =
            snapshot.docs.first.data() as Map<String, dynamic>;

        List<String> staffRegionList = [];
        if (userData["STAFF_REGION"] is List) {
          staffRegionList = List<String>.from(
              (userData["STAFF_REGION"] as List).map((e) => e.toString().trim()).where((e) => e.isNotEmpty));
        } else if (userData["STAFF_REGION"] is String &&
            (userData["STAFF_REGION"] as String).trim().isNotEmpty) {
          staffRegionList = [userData["STAFF_REGION"].toString().trim()];
        }

        List<String> staffRegionIdList = [];
        if (userData["STAFF_REGION_ID"] is List) {
          staffRegionIdList = List<String>.from(
              (userData["STAFF_REGION_ID"] as List).map((e) => e.toString().trim()).where((e) => e.isNotEmpty));
        } else if (userData["STAFF_REGION_ID"] is String &&
            (userData["STAFF_REGION_ID"] as String).trim().isNotEmpty) {
          staffRegionIdList = [userData["STAFF_REGION_ID"].toString().trim()];
        }

        // Fallback: If region IDs are missing, query REGIONS collection by name
        if (staffRegionList.isNotEmpty &&
            (staffRegionIdList.isEmpty || staffRegionIdList.length != staffRegionList.length)) {
          try {
            final regionsSnap = await FirebaseFirestore.instance.collection('REGIONS').get();
            Map<String, String> nameToId = {};
            for (var doc in regionsSnap.docs) {
              final rData = doc.data();
              final rName = (rData['REGION_NAME'] ?? doc.id).toString().trim().toLowerCase();
              final rId = (rData['REGION_ID'] ?? doc.id).toString().trim();
              nameToId[rName] = rId;
            }
            staffRegionIdList = staffRegionList
                .map((name) => nameToId[name.toLowerCase()] ?? name)
                .toList();
          } catch (e) {
            print("Error fetching regions map during login: $e");
          }
        }

        SharedPreferences prefs = await SharedPreferences.getInstance();

        prefs.setString('staffPhoneNumber', phoneNumber);
        prefs.setString('staffId', userData["STAFF_ID"] ?? "");
        prefs.setString('staffName', userData["STAFF_NAME"] ?? "");
        prefs.setStringList('staffRegionList', staffRegionList);
        prefs.setStringList('staffRegionIdList', staffRegionIdList);
        prefs.setString('staffRegionId', staffRegionIdList.join(', '));
        prefs.setString('staffRegion', staffRegionList.join(', '));
        prefs.setString('staffJobRole', userData["STAFF_JOB_ROLE"] ?? "");
        prefs.setString('staffEmployeeId', userData["STAFF_EMPLOYEE_ID"] ?? "");

        HeadCashierMainProvider head =
            Provider.of<HeadCashierMainProvider>(context, listen: false);
        await head.initAccessibleRegions(
          regionNames: staffRegionList,
          regionIds: staffRegionIdList,
        );
        await head.loadCurrentUserHeadCashierData();
      }
      print("✅ [HC Telemetry] saveHeadCashierUserDetailsToPrefs completed successfully");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error saving user details: $e");
    } finally {
      session.end();
    }
  }

  void login(BuildContext context) async {

    if (mobileController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter mobile number'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (otpController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter OTP'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    isHeadCashier = await validateHeadCashier(mobileController.text.trim());

    if (!isHeadCashier) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You are not the head cashier! You are not authorized to use this app.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }


    if (fixedOtpList.contains(otpController.text)) {

      await saveUserDetailsToPrefs(mobileController.text.trim(),context);

      storeUserDataInFirebase();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login successful..'),
          backgroundColor: Colors.green,
        ),
      );
      SharedPreferences prefs = await SharedPreferences.getInstance();


      List<String> staffRegionList = prefs.getStringList('staffRegionList') ?? [];
      List<String> staffRegionIdList = prefs.getStringList('staffRegionIdList') ?? [];
      String? staffRegion = prefs.getString('staffRegion');
      String? staffRegionId = prefs.getString('staffRegionId');
      String? staffName = prefs.getString('staffName');

      DateTime today = DateTime.now();
      DateTime startDate = DateTime(today.year, today.month, today.day); // Start of today
      DateTime endDate = DateTime(today.year, today.month, today.day, 23, 59, 59, 999);
      final pro = Provider.of<CashierProvider>(context, listen: false);

      String effectiveRegionIds = staffRegionIdList.isNotEmpty
          ? staffRegionIdList.join(',')
          : (staffRegionId ?? '');

      await pro.fetchSalesExecutive(effectiveRegionIds);

      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      String staffPhone = prefs.getString('staffPhoneNumber') ?? mobileController.text.trim();
      if (staffPhone.isNotEmpty) {
        try {
          await adminPro.fetchAuthenticatedAdminPermissions(staffPhone);
        } catch (e) {
          print("Error fetching head cashier permissions in login: $e");
        }
      }

      final headCashierDashboardProvider =
          Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
      const List<MapEntry<int, String>> moduleTabs = [
        MapEntry(0, 'dashboard'),
        MapEntry(2, 'settlement_report'),
        MapEntry(3, 'credit_settlement_report'),
        MapEntry(4, 'corporate_customers'),
        MapEntry(5, 'credit_sheet'),
        MapEntry(6, 'bank_transfer'),
        MapEntry(7, 'payment_link'),
      ];

      int initialIndex = 0;
      if (!adminPro.canView('dashboard')) {
        for (var entry in moduleTabs) {
          if (adminPro.canView(entry.value)) {
            initialIndex = entry.key;
            break;
          }
        }
      }
      headCashierDashboardProvider.setSelectedIndex(initialIndex);

      callNextReplacement(HomeScreenForHeadCashier(adminName: staffName.toString(), adminRegion: staffRegion.toString(), adminRegionId: effectiveRegionIds,), context);
    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Incorrect OTP. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void storeUserDataInFirebase() {
    final userRef = mRoot.child('users').child(mobileController.text);

    userRef.set({
      'mobile': mobileController.text,
      'timestamp': DateTime.now().toString(),
    });
  }


  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  @override
  void dispose() {
    mobileController.dispose();
    otpController.dispose();
    super.dispose();
  }



}
