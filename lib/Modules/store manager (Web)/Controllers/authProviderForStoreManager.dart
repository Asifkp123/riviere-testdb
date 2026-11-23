import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/homeScreen/home_screen.dart';

import '../../Branch Manager (web)/views/Accounts/DashboardScreen/widgets/sideBar.dart';
import 'store_manager_web_controller.dart';

class AuthProviderForStoreManager with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  StreamSubscription? _fixedOtpSubscription;

  AuthProviderForStoreManager() {
    FirebaseDatabase.instance.databaseURL =
        "https://riviere-a1ff4-default-rtdb.firebaseio.com";
    fixedOtpChecking();
  }
  bool _isOtpSent = false;

  bool get isOtpSent => _isOtpSent;
  String _mobileNumber = '';
  String adminId =
      'StMgrLogin${DateTime.now().microsecondsSinceEpoch.toString()}';
  String _otp = '';
  int _otpValidity = 30; // OTP expiry in seconds
  Timer? _timer;

  bool _canResendOtp = true;
  bool _isLoading = false;

  bool get canResendOtp => _canResendOtp;
  bool get isLoading => _isLoading;

  String get mobileNumber => _mobileNumber;
  String get formattedTime => _otpValidity.toString();

  void updateMobileNumber(String number) {
    _mobileNumber = number;
    notifyListeners();
  }

  void updateOTP(String otpValue) {
    otpController.text = otpValue;
    notifyListeners();
  }

  // Modified _startTimer method
  void _startTimer() {
    _otpValidity = 30;
    _canResendOtp = false;
    notifyListeners();

    _timer?.cancel();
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

  // 🔹 Generate a random 6-digit OTP
  String _generateOTP() {
    final Random random = Random();
    return (100000 + random.nextInt(900000)).toString(); // 6-digit OTP
  }

  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();

  /// for fixed otp
  List<String> fixedOtpList = [];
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
  // }

  void fixedOtpChecking() {
    try {
      // Cancel existing subscription if any
      _fixedOtpSubscription?.cancel();

      fixedOtpList.clear();
      _fixedOtpSubscription =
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
      }, onError: (error) {
        print("Firebase error: $error");
      });
    } catch (e) {
      print("Error in fixedOtpChecking: $e");
    }
  }

  // Modified sendOTP method
  Future<void> sendOTP(BuildContext context) async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      if (!_canResendOtp) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                "Please wait $_otpValidity seconds before requesting new OTP"),
            backgroundColor: Colors.orange,
          ),
        );
        return;
      }

      if (_mobileNumber.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please enter your mobile number"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // 🔹 Check if the number exists in AdminUsers collection and has ADMIN designation
      final QuerySnapshot adminSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_PHONE_NUMBER", isEqualTo: _mobileNumber)
          .where("STAFF_JOB_ROLE", isEqualTo: "Store Manager")
          .get();

      if (adminSnapshot.docs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Mobile number not found or not an Store Manager"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final staffData = adminSnapshot.docs.first.data() as Map<String, dynamic>;
      if (staffData["STATUS"] == "INACTIVE" ||
          staffData["ACTIVE_CUSTOMER"] == "NO" ||
          staffData["IS_DEACTIVATED"] == true ||
          staffData["isDeactivated"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Your account has been deactivated. Please contact admin."),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (!fixedOtpList.contains(_mobileNumber)) {
        // 🔹 Generate OTP
        String generatedOTP = _generateOTP();
        _otp = generatedOTP;
        print("Generated OTP: $_otp"); // Debugging

        // 🔹 Clear OTP fields
        otpController.clear();
        notifyListeners(); // 🔹 Refresh UI

        _startTimer();

        try {
          final dio = Dio();
          String formattedPhone = _mobileNumber.trim();
          if (!formattedPhone.startsWith("+") && !formattedPhone.startsWith("91") && formattedPhone.length == 10) {
            formattedPhone = "91$formattedPhone";
          } else if (formattedPhone.startsWith("+")) {
            formattedPhone = formattedPhone.substring(1);
          }

          final response = await dio.post(
            "https://otp-backend-riviere-286707382981.us-central1.run.app/whatsapp-otp",
            data: {
              "mobileNumber": formattedPhone,
              "projectName": "riviere",
              "otp": _otp,
            },
            options: Options(
              headers: {
                "Content-Type": "application/json",
              },
            ),
          );

          if (response.statusCode == 200) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("OTP sent successfully!"),
                backgroundColor: Colors.green,
              ),
            );
            print("OTP Sent: $generatedOTP");
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Failed to send OTP"),
                backgroundColor: Colors.red,
              ),
            );
            print("Failed to send OTP via API");
          }
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Error sending OTP: $e"),
              backgroundColor: Colors.red,
            ),
          );
          print("Error sending OTP: $e");
        }
      }

      _isOtpSent = true;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 🔹 Validate OTP & Navigate to Next Screen

  bool routeListLoader = false;
  void setRouteListLoader(bool value) {
    routeListLoader = value;
    notifyListeners();
  }

  /// Call this on logout to fully reset authentication state.
  void resetState() {
    _timer?.cancel();
    _timer = null;
    _isOtpSent = false;
    _mobileNumber = '';
    _otp = '';
    _isLoading = false;
    _canResendOtp = true;
    _otpValidity = 30;
    routeListLoader = false;
    mobileController.clear();
    otpController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    _fixedOtpSubscription?.cancel();
    mobileController.dispose();
    otpController.dispose();
    super.dispose();
  }

  Future<void> login(BuildContext context) async {
    if (_mobileNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your mobile number"),
          backgroundColor: Colors.red,
        ),
      );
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
      return;
    }

    try {
      if (fixedOtpList.contains(_mobileNumber)) {
        // ⚡ Fetch only the specific OTP instead of the entire node
        final DataSnapshot snapshot =
            (await mRoot.child("FIXED_OTP").child(_mobileNumber).once())
                .snapshot;

        String? correctOtp;

        if (snapshot.exists) {
          correctOtp = snapshot.value.toString();
        }

        if (correctOtp != null && correctOtp == enteredOTP) {
          await db.collection("LOGINS").doc(adminId).set({
            'MOBILE': _mobileNumber,
            'OTP': correctOtp,
            'DESIGNATION': 'Store Manager',
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Login successful!"),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
            ),
          );

          await Future.delayed(const Duration(milliseconds: 500));

          if (context.mounted) {
            // Verify store manager and load data
            final storeManagerProvider =
                Provider.of<StoreManagerWebProvider>(context, listen: false);
            bool loginSuccess =
                await storeManagerProvider.checkStoreManger(context);

            if (loginSuccess) {
              final staffDetails = storeManagerProvider.currentStaffDetails;
              final String staffFirstName = staffDetails?.staffName ?? '';
              final String mobileNumber = staffDetails?.staffPhoneNumber ?? _mobileNumber;
              final String staffImage = staffDetails?.staffImage ?? '';
              final String staffJobRole = staffDetails?.staffJobRole ?? '';
              final String staffId = staffDetails?.staffId ?? '';

              final prefs = await SharedPreferences.getInstance();
              if (staffId.isNotEmpty) {
                await prefs.setString('userId', staffId);
                await prefs.setString('staffId', staffId);
              }
              await prefs.setString('staffFirstName', staffFirstName);
              await prefs.setString('STAFF_FIRST_NAME', staffFirstName);
              await prefs.setString('staffName', staffFirstName);
              await prefs.setString('STAFF_NAME', staffFirstName);
              await prefs.setString('staffPhoneNumber', mobileNumber);
              await prefs.setString('STAFF_PHONE_NUMBER', mobileNumber);
              await prefs.setString('staffImage', staffImage);
              await prefs.setString('STAFF_IMAGE', staffImage);
              await prefs.setString('staffJobRole', staffJobRole);
              await prefs.setString('STAFF_JOB_ROLE', staffJobRole);

              setRouteListLoader(true);
              await storeManagerProvider.loadSavedStaffDetails();
              setRouteListLoader(false);

              if (context.mounted) {
                final staff = storeManagerProvider.currentStaffDetails;
                final regionId = staff?.staffRegionId ?? prefs.getString('staffRegionId');
                final routeList = staff?.staffRouteId ?? prefs.getStringList('staffRouteId');
                final routeId = (routeList != null && routeList.isNotEmpty) ? routeList.first : null;

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => HomeScreenForStoreManagerWeb(
                        regionId: regionId,
                        routeId: routeId,
                      )),
                );
              }
            } else {
              setRouteListLoader(false);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Failed to verify Store Manager account"),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            }
          }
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
      } else {
        if (enteredOTP == _otp) {
          await db.collection("LOGINS").doc(adminId).set({
            'MOBILE': _mobileNumber,
            'OTP': _otp,
            'DESIGNATION': 'Store Manager',
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Login successful!"),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
            ),
          );

          await Future.delayed(const Duration(milliseconds: 500));

          if (context.mounted) {
            // Verify store manager and load data
            final storeManagerProvider =
                Provider.of<StoreManagerWebProvider>(context, listen: false);
            bool loginSuccess =
                await storeManagerProvider.checkStoreManger(context);

            if (loginSuccess) {
              final staffDetails = storeManagerProvider.currentStaffDetails;
              final String staffFirstName = staffDetails?.staffName ?? '';
              final String mobileNumber = staffDetails?.staffPhoneNumber ?? _mobileNumber;
              final String staffImage = staffDetails?.staffImage ?? '';
              final String staffJobRole = staffDetails?.staffJobRole ?? '';
              final String staffId = staffDetails?.staffId ?? '';

              final prefs = await SharedPreferences.getInstance();
              if (staffId.isNotEmpty) {
                await prefs.setString('userId', staffId);
                await prefs.setString('staffId', staffId);
              }
              await prefs.setString('staffFirstName', staffFirstName);
              await prefs.setString('STAFF_FIRST_NAME', staffFirstName);
              await prefs.setString('STAFF_NAME', staffFirstName);
              await prefs.setString('STAFF_PHONE_NUMBER', mobileNumber);
              await prefs.setString('STAFF_IMAGE', staffImage);
              await prefs.setString('STAFF_JOB_ROLE', staffJobRole);

              setRouteListLoader(true);
              await storeManagerProvider.loadSavedStaffDetails();
              setRouteListLoader(false);

              if (context.mounted) {
                final staff = storeManagerProvider.currentStaffDetails;
                final regionId = staff?.staffRegionId ?? prefs.getString('staffRegionId');
                final routeList = staff?.staffRouteId ?? prefs.getStringList('staffRouteId');
                final routeId = (routeList != null && routeList.isNotEmpty) ? routeList.first : null;

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => HomeScreenForStoreManagerWeb(
                        regionId: regionId,
                        routeId: routeId,
                      )),
                );
              }
            } else {
              setRouteListLoader(false);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Failed to verify Store Manager account"),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            }
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Invalid OTP. Please try again."),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      print("Login error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error validating OTP: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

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
  //   if(fixedOtpList.contains(_mobileNumber)){
  //     mRoot.child("FIXED_OTP").onValue.listen((databaseEvent) {
  //       if (databaseEvent.snapshot.exists) {
  //         Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;
  //
  //         map.forEach((key, value) async {
  //           debugPrint("entered to collection sales man");
  //           String keyControllerValue = key.toString();
  //           String valueControllerValue = value.toString();
  //
  //           if (keyControllerValue == _mobileNumber) {
  //             debugPrint("entered to targetKey");
  //             if (valueControllerValue == enteredOTP) {
  //               try {
  //                 // 🔹 Save OTP and login timestamp to Firestore
  //                 await db.collection("LOGINS").doc(adminId).set(
  //                     {
  //                       'MOBILE': _mobileNumber,
  //                       'OTP': _otp,
  //                       'DESIGNATION': 'Store Manager',
  //                       'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
  //                     },
  //                     SetOptions(
  //                         merge: true)); // 🔹 Ensures existing data is not overwritten
  //
  //                 // Show success message with duration and behavior
  //                 ScaffoldMessenger.of(context).showSnackBar(
  //                   const SnackBar(
  //                     content: Text("Login successful!"),
  //                     backgroundColor: Colors.green,
  //                     duration: Duration(seconds: 2),
  //                     behavior: SnackBarBehavior.floating,
  //                   ),
  //                 );
  //
  //                 // Add delay before navigation
  //                 await Future.delayed(const Duration(milliseconds: 500));
  //
  //                 // Navigate with mounted check
  //                 if (context.mounted) {
  //                   // Navigator.pushReplacement(
  //                   //   context,
  //                   //   MaterialPageRoute(
  //                   //       builder: (context) => HomeScreenHorStoreManagerWeb()),
  //                   // );
  //                 }
  //               } catch (e) {
  //                 print("Error updating login data: $e");
  //               }
  //             }else{
  //               ScaffoldMessenger.of(context).showSnackBar(
  //                 const SnackBar(
  //                   backgroundColor: Colors.red,
  //                   content: Text("Invalid OTP. Please check your entered code"),
  //                 ),
  //               );
  //               _isLoading = false;
  //               otpController.clear();
  //               notifyListeners();
  //             }
  //           }
  //         });
  //       }
  //     });
  //   }
  //   else{
  //     // 🔹 Compare entered OTP with stored OTP
  //     if (enteredOTP == _otp) {
  //       try {
  //         // 🔹 Save OTP and login timestamp to Firestore
  //         await db.collection("LOGINS").doc(adminId).set(
  //             {
  //               'MOBILE': _mobileNumber,
  //               'OTP': _otp,
  //               'DESIGNATION': 'Store Manager',
  //               'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
  //             },
  //             SetOptions(
  //                 merge: true)); // 🔹 Ensures existing data is not overwritten
  //
  //         // Show success message with duration and behavior
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(
  //             content: Text("Login successful!"),
  //             backgroundColor: Colors.green,
  //             duration: Duration(seconds: 2),
  //             behavior: SnackBarBehavior.floating,
  //           ),
  //         );
  //
  //         // Add delay before navigation
  //         await Future.delayed(const Duration(milliseconds: 500));
  //
  //         // Navigate with mounted check
  //         if (context.mounted) {
  //           // Navigator.pushReplacement(
  //           //   context,
  //           //   MaterialPageRoute(
  //           //       builder: (context) => HomeScreenHorStoreManagerWeb()),
  //           // );
  //         }
  //       } catch (e) {
  //         print("Error updating login data: $e");
  //       }
  //     }
  //     else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("Invalid OTP. Please try again."),
  //           backgroundColor: Colors.red,
  //         ),
  //       );
  //     }
  //   }
  //
  // }
}
