import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:ant_design_flutter/ant_design_flutter.dart' hide Colors;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:ant_design_flutter/src/style/color.dart' as AntColors;
import 'package:flutter/material.dart' as MaterialColors;
import 'package:riviere/Constants/myColors.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../updateScreen.dart';
import '../../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../../Admin(web)/controllers/admin_web_controller.dart';
import '../../../../../Admin(web)/views/LoginScreen/loginScreen.dart';
import '../../../../../Admin(web)/views/homeScreen/home_screen.dart';
import '../../../../../Admin(web)/widgets/sideBar.dart';
import '../../../../../Sales Executive/controller/authProviderForSE.dart';
import '../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../Login Screen/getOtpScreen.dart';
import '../../../Login Screen/otpScreen.dart';
import '../../../SubscriberCustomer/BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import '../BottomNavigationBar For LogIn Customer/BottomNavigationBarForLoginCustomer.dart';


class LoginProvider extends ChangeNotifier {
  //LogIn home screen coupon expiry change container
  FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final DatabaseReference mRootReference = FirebaseDatabase.instance.ref();

LoginProvider(){
  lockApp();
  getPackageName();
  getAppVersion();
  fixedOtpChecking();
  // firbaseOtpHeader();
}

  void lockApp() {
    mRootReference.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        List<String> versions = map[!Platform.isIOS ? 'SALES_EXECUTIVE_VERSION' : 'iOSVersion'].toString().split(',');
        print(versions);
        print(appVersion.toString()+"app version");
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

  String? packageName;

  Future<void> getPackageName() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    packageName = packageInfo.packageName;
    notifyListeners();
    print("${packageName}  packagenameee");

  }

  int number = 25;

  void updateNumber(int newValue) {
    number = newValue;
    notifyListeners();
  }

  //for increment and decrement for operations

  int _quantity = 1;

  int get quantity => _quantity;

  void increment() {
    _quantity++;
    notifyListeners();
  }

  void decrement() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }

  // loginx app day selection...
  String _selectedDay = '';

  String get selectedDay => _selectedDay;

  void selectDay(String day) {
    _selectedDay = day;
    notifyListeners();
  }

  // sub app day selection...
  String _selectedDaySubApp = '';

  String get selectedDaySubApp => _selectedDaySubApp;

  void selectDaySubApp(String day) {
    _selectedDaySubApp = day;
    notifyListeners();
  }

  bool isSameAsMobileCA = false;

  void toggleSameAsMobileNumber(bool value) {
    isSameAsMobileCA = value;
    if (isSameAsMobileCA && mobileNumberController.text.isNotEmpty) {
      whatsappNumberController.text = mobileNumberController.text;
    } else {
      whatsappNumberController.clear();
    }

    notifyListeners();
  }

  void updateWhatsAppNumber(String value) {
    whatsappNumberController.text = value;
    notifyListeners();
  }

  ///registerCustomer

  final customerNameController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final whatsappNumberController = TextEditingController();
  final regionController = TextEditingController();
  final buildingNameController = TextEditingController();
  final floorController = TextEditingController();
  final roomNumberController = TextEditingController();
  final referralCodeController = TextEditingController();


  bool registerLoad = false;

  void setRegisterLoad(bool value) {
    registerLoad = value;
    notifyListeners();
  }

  void clearCARegistration(BuildContext context){
    final custPro = Provider.of<CustomerProvider>(context, listen: false);
    customerNameController.clear();
    mobileNumberController.clear();
    whatsappNumberController.clear();
    regionController.clear();
    buildingNameController.clear();
    floorController.clear();
    roomNumberController.clear();
    referralCodeController.clear();
    referralCodeController.clear();
    isSameAsMobileCA = false;
    custPro.selectedRegionId = "";
    notifyListeners();
  }

  Future<void> registerCustomer(BuildContext context) async {
    final custPro = Provider.of<CustomerProvider>(context, listen: false);

    String customerName = customerNameController.text.trim();
    String mobileNumber = mobileNumberController.text.trim();
    String whatsappNumber = isSameAsMobileCA
        ? mobileNumber
        : whatsappNumberController.text.trim();
    String region = custPro.regionController.text.trim();
    String buildingName = buildingNameController.text.trim();
    String floor = floorController.text.trim();
    String roomNumber = roomNumberController.text.trim();
    String referralCode = referralCodeController.text.trim();
    String regionId = custPro.selectedRegionId;


    Future<bool> checkNumberExist(String mobileNumber) async {
      final snapshot = await db
          .collection('CUSTOMERS')
          .where('CUSTOMER_PHONE', isEqualTo: mobileNumber)
          .get();
      return snapshot.docs.isNotEmpty;
    }

    // Check if number already exists
    bool numberExists = await checkNumberExist(mobileNumber);
    if (numberExists) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.red,
        content: Text("Phone number already registered. Please log in."),
        duration: Duration(milliseconds: 3000),
      ));
      return;
    }

    // Set loading state
    setRegisterLoad(true);

    try {
      // Generate a unique customer ID
      String customerId = DateTime
          .now()
          .millisecondsSinceEpoch
          .toString();

      // Create customer data map
      Map<String, dynamic> customerMap = {
        "CUSTOMER_ID": customerId,
        "CUSTOMER_STATUS": "ACTIVE",
        "ADDED_DATE": Timestamp.now(), // Use Firestore's Timestamp
        "ADDED_DATE_MILLIS": DateTime
            .now()
            .millisecondsSinceEpoch,

        // User info
        "CUSTOMER_NAME": customerName,
        "NAME_SEARCH": customerName.toLowerCase(),
        "CUSTOMER_PHONE": mobileNumber,
        "SAME_AS_MOBILE": isSameAsMobileCA,
        "WHATSAPP_NUMBER": whatsappNumber,
        "CUSTOMER_WHATSAPP_NUMBERS": [whatsappNumber],

        // Location info
        "REGION": region,
        "REGION_ID": regionId,
        "BUILDING_NAME": buildingName,
        "BUILDING_NAME_SEARCH": buildingName.toLowerCase(),
        "FLOOR": floor,
        "ROOM_NUMBER": roomNumber,

        // Additional info
        "REFERRAL_CODE": referralCode,
        'LOGIN_USER_TYPE':'CUSTOMER'

      };

      // Add data to Firestore
      await FirebaseFirestore.instance
          .collection("CUSTOMERS")
          .doc(customerId)
          .set(customerMap, SetOptions(merge: true));

      // Success message
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.green,
        content: Text("Registration successful! Sending OTP..."),
        duration: Duration(milliseconds: 3000),
      ));

      // Call the OTP function
      await getOtpApi(mobileNumber, customerId, customerName, context);
    } catch (e) {
      print("Error during registration: $e");
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          backgroundColor: MaterialColors.Colors.red,
          content: Text("Registration failed. Please try again."),
        duration: Duration(milliseconds: 3000),
      ));
    } finally {
    // Hide loading indicator
    setRegisterLoad(false); // Reset loading state using provider
    }
  }


  String VerificationId = "";
  String apiHeaderLock = "";
  String firbaseOtp = "";
  String randomOtp = "";

  String loginUserid='';

  String loginName='';
  String loginAddress='';
  String loginPhone='';


  bool loader = false;
  bool otpLoader = false;
  bool showLoading = false;
  bool _isResending = false;

  TextEditingController Loginphnnumber=TextEditingController();
  TextEditingController LoginUserName=TextEditingController();
  TextEditingController LoginUserAddress=TextEditingController();
  TextEditingController otpverifycontroller = TextEditingController();
  String currentOtp = "";

  bool get isResending => _isResending;



  // Future<bool> getOtpApi(String phone, String loginUserId, String loginUserName, BuildContext context, {bool isResend = false}) async {
  //   if (isResend) {
  //     _isResending = true;
  //     notifyListeners();
  //   }
  //
  //   randomOtp = "";
  //   currentOtp = randomOtp;
  //   showLoading = true;
  //   notifyListeners();
  //   loginPhone = phone;
  //
  //   try {
  //     // Check if user exists in database
  //     var querySnapshot = await db.collection('CUSTOMERS')
  //         .where('CUSTOMER_PHONE', isEqualTo: loginPhone)
  //         .get();
  //
  //     if (querySnapshot.docs.isEmpty) {
  //       showLoading = false;
  //       otpLoader = false;
  //       _isResending = false;
  //       notifyListeners();
  //
  //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  //         backgroundColor: MaterialColors.Colors.red,
  //         content: Center(
  //           child: Text(
  //             "No User Found In this Number, Please Register".trim(),
  //             style: TextStyle(color: MaterialColors.Colors.white),
  //           ),
  //         ),
  //         duration: Duration(milliseconds: 3000),
  //       ));
  //
  //       return false;
  //     }
  //
  //     // Generate random OTP
  //     final dio = Dio();
  //     int min = 100000; // 6-digit range
  //     int max = 999999;
  //     var randomizer = Random();
  //     var rNum = min + randomizer.nextInt(max - min);
  //     String headerName = "";
  //
  //     randomOtp = rNum.toString();
  //     currentOtp = randomOtp; // Store the OTP
  //
  //     // Choose API endpoint based on configuration
  //     if (apiHeaderLock == "ON") {
  //       headerName = 'https://m1.sarv.com/api/v2.0/sms_campaign.php?token=140634824266559c35cb5aa4.81948085&user_id=76595417&route=TR&template_id=13908&sender_id=SPINEO&language=EN&template=OTP+for+your+mobile+number+verification+is+$randomOtp.Spinecodes&contact_numbers=$phone';
  //     } else {
  //       headerName = 'http://sapteleservices.com/SMS_API/sendsms.php?username=spinecodes&password=1210212102&mobile=$phone&message=OTP for your mobile number verification is $randomOtp \nSpinecodes&sendername=SPINEO&UC=U&routetype=1 &tid=1707170693815254163';
  //     }
  //
  //     // Send OTP request
  //     final response = await dio.get(headerName);
  //
  //     if (response.statusCode == 200) {
  //       // Update OTP count in Firestore
  //       await db.collection("OTP_COUNT").doc("OTP_COUNT").set(
  //           {"OTP_COUNT": FieldValue.increment(1)},
  //           SetOptions(merge: true)
  //       );
  //
  //       // Reset UI state
  //       showLoading = false;
  //       otpLoader = false;
  //
  //       // Start countdown timer for resend
  //       resetCountdown();
  //       startCountdown();
  //
  //       _isResending = false;
  //       notifyListeners();
  //
  //       // Show success message
  //       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
  //         backgroundColor: MaterialColors.Colors.green,
  //         content: Text("OTP sent to phone successfully"),
  //         duration: Duration(milliseconds: 3000),
  //       ));
  //
  //       // Only navigate to OTP screen if this is not a resend
  //       if (!isResend) {
  //         callNextReplacement(
  //             OtpScreenCA(
  //               phoneNumber: loginPhone,
  //               from: '',
  //               customerId: loginUserId,
  //               customerName: loginUserName,
  //               otp: currentOtp,
  //             ),
  //             context
  //         );
  //       }
  //
  //       return true;
  //     } else {
  //       showLoading = false;
  //       otpLoader = false;
  //       _isResending = false;
  //       notifyListeners();
  //
  //       // Show error message
  //       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
  //         backgroundColor: MaterialColors.Colors.red,
  //         content: Text("Failed to send OTP. Please try again."),
  //         duration: Duration(milliseconds: 3000),
  //       ));
  //
  //       return false;
  //     }
  //   } catch (e) {
  //     // Handle exceptions
  //     print('Error: $e');
  //
  //     showLoading = false;
  //     otpLoader = false;
  //     _isResending = false;
  //     notifyListeners();
  //
  //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  //       backgroundColor: MaterialColors.Colors.red,
  //       content: Text("Failed to send OTP: ${e.toString()}"),
  //       duration: Duration(milliseconds: 3000),
  //     ));
  //
  //     return false;
  //   }
  // }

  String hashedOtp="";

  Future<bool> getOtpApi(
      String phone,
      String loginUserId,
      String loginUserName,
      BuildContext context,
      {bool isResend = false}
      ) async {

    if (isResend) {
      _isResending = true;
      notifyListeners();
    }

    randomOtp = "";
    currentOtp = "";
    showLoading = true;
    notifyListeners();

    loginPhone = phone;

    try {
      // Check user exists
      var querySnapshot = await db
          .collection('CUSTOMERS')
          .where('CUSTOMER_PHONE', isEqualTo: loginPhone)
          .get();

      if (querySnapshot.docs.isEmpty) {
        showLoading = false;
        otpLoader = false;
        _isResending = false;
        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: MaterialColors.Colors.red,
            content: Center(
              child: Text(
                "No User Found In this Number, Please Register",
                style: TextStyle(color: MaterialColors.Colors.white),
              ),
            ),
            duration: Duration(milliseconds: 3000),
          ),
        );
        return false;
      }

      Random random = Random();
      int otpNumber = 100000 + random.nextInt(900000);

      randomOtp = otpNumber.toString();
      currentOtp = randomOtp; // store OTP

      final Dio dio = Dio();

      /// SEND WHATSAPP OTP (YOUR API)

      final response = await dio.post(
        "https://otpmaxco-395736832032.us-central1.run.app/whatsapp-otp",
        data: {
          "mobileNumber": "+91$phone",
          "projectName": "riviere",
          "otp": randomOtp,
        },
        options: Options(headers: {
          "Content-Type": "application/json",
        }),
      );

      if (response.statusCode == 200) {

        hashedOtp = response.data["hashedOtp"] ?? "";

        /// Update OTP count in Firestore
        await db.collection("OTP_COUNT").doc("OTP_COUNT").set(
          {"OTP_COUNT": FieldValue.increment(1)},
          SetOptions(merge: true),
        );

        /// Reset UI
        showLoading = false;
        otpLoader = false;
        _isResending = false;

        resetCountdown();
        startCountdown();

        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          backgroundColor: MaterialColors.Colors.green,
          content: Text("OTP sent to phone successfully"),
        ));

        /// First time → go to OTP screen
        if (!isResend) {
          callNextReplacement(
            OtpScreenCA(
              phoneNumber: phone,
              from: '',
              customerId: loginUserId,
              customerName: loginUserName,
              otp: currentOtp,
            ),
            context,
          );
        }

        return true;
      }

      // API FAILED
      showLoading = false;
      otpLoader = false;
      _isResending = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: MaterialColors.Colors.red,
        content: Text("Failed to send OTP. Please try again."),
      ));

      return false;

    } catch (e) {
      print("Error sending OTP: $e");

      showLoading = false;
      otpLoader = false;
      _isResending = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: MaterialColors.Colors.red,
          content: Text("Failed to send OTP: $e"),
        ),
      );

      return false;
    }
  }


  int _countdown = 60;
  Timer? _timer;

  int get countdown => _countdown;

  bool get canResendOtp => _countdown <= 0 && !_isResending && !showLoading;

  void startCountdown() {
    if (kDebugMode) {
      print('Countdown started: $_countdown seconds');
    }

    // Cancel existing timer if any
    _timer?.cancel();

    // Reset countdown to initial value
    _countdown = 60;

    // Start new timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 0) {
        _countdown--;
        notifyListeners();
      } else {
        _timer?.cancel();
        _timer = null;
      }
    });

    // Notify listeners to update UI
    notifyListeners();
  }

  void resetCountdown() {
    _timer?.cancel();
    _timer = null;
    _countdown = 60;
    notifyListeners();
  }

  Future<bool> resendOtp(String phone, String loginUserId, String loginUserName, BuildContext context) async {
    // Only allow resend if countdown is complete
    if (_countdown > 0 || _isResending) {
      return false;
    }

    return await getOtpApi(phone, loginUserId, loginUserName, context, isResend: true);
  }

  // Future<void> verifyApi(String pin, BuildContext context,String userId,String userName) async {
  //   notifyListeners();
  //   otpLoader = true;
  //   MainProvider mainpro =
  //   Provider.of<MainProvider>(context, listen: false);
  //   try {
  //     // LoginProvider loginProvider = LoginProvider();
  //     // var phone = phonenum!.substring(3, 13);
  //     var phone = loginPhone.trim();
  //     if (pin == randomOtp) {
  //       print("Expected OTP: $randomOtp");
  //       userAuthorized(phone,context);
  //       // callNextReplacement(WardHomeScreen(), context);
  //
  //       otpLoader = true;
  //
  //       notifyListeners();
  //       callNext(BottomNavigationBarForLoginCustomer(userId: userId, userName: userName,), context);
  //       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
  //         backgroundColor: MaterialColors.Colors.green,
  //         content: Text("Login Success"),
  //         duration: Duration(milliseconds: 3000),
  //       ));
  //     }
  //     else {
  //
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           backgroundColor: MaterialColors.Colors.red,
  //           content: Text("Invalid OTP. Please check your entered code"),
  //         ),
  //       );
  //       otpverifycontroller.clear();
  //     }
  //     otpLoader = false;
  //     notifyListeners();
  //
  //
  //     if (kDebugMode) {
  //       print("Login Success");
  //     }
  //   } catch (e) {
  //     otpLoader = false;
  //     notifyListeners();
  //     const snackBar = SnackBar(
  //       content: Text('Otp failed'),
  //     );
  //
  //     ScaffoldMessenger.of(context).showSnackBar(snackBar);
  //   }
  // }
  Future<int> verifyOtp({
    required String hashedOtp,
    required String otp,
  }) async {
    final Dio dio = Dio();

    const String apiUrl = "https://otpmaxco-395736832032.us-central1.run.app/verify-otp";

    try {
      final response = await dio.post(
        apiUrl,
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

      print("OTP Verification API Response: ${response.data}");

      return response.statusCode ?? 0;
    } on DioException catch (e) {
      print("OTP Verification Failed: ${e.response?.data ?? e.message}");
      return e.response?.statusCode ?? 0;
    } catch (e) {
      print("Unexpected OTP Verification Error: $e");
      return 0;
    }
  }

  Future<void> verifyApi(
      String pin,
      BuildContext context,
      String userId,
      String userName
      ) async {

    otpLoader = true;
    notifyListeners();

    try {
      final dio = Dio();
      String phone = loginPhone.trim();

     /// CASE 1: INTERNATIONAL NUMBER → VERIFY VIA API

      if (!phone.startsWith("91") && !phone.startsWith("+91")) {

        int status = await verifyOtp(
          hashedOtp: hashedOtp,
          otp: pin,
        );

        if (status == 200) {
          /// Success login
          userAuthorized(phone, context);

          otpLoader = false;
          notifyListeners();

          callNext(
            BottomNavigationBarForLoginCustomer(
              userId: userId,
              userName: userName,
            ),
            context,
          );

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: MaterialColors.Colors.green,
              content: Text("Login Success"),
              duration: Duration(milliseconds: 3000),
            ),
          );
        } else {
          otpLoader = false;
          notifyListeners();

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: MaterialColors.Colors.red,
              content: Text("Invalid OTP. Please check your entered code"),
            ),
          );
        }

        return;
      }

      /// -------------------------------------------------------
      /// CASE 2: INDIA (+91) → NORMAL MATCH WITH randomOtp
      /// -------------------------------------------------------
      if (pin == randomOtp) {
        print("Expected OTP: $randomOtp");

        userAuthorized(phone, context);

        otpLoader = false;
        notifyListeners();

        callNext(
          BottomNavigationBarForLoginCustomer(
            userId: userId,
            userName: userName,
          ),
          context,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: MaterialColors.Colors.green,
            content: Text("Login Success"),
            duration: Duration(milliseconds: 3000),
          ),
        );
      } else {
        otpLoader = false;
        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: MaterialColors.Colors.red,
            content: Text("Invalid OTP. Please check your entered code"),
          ),
        );
      }

    } catch (e) {
      otpLoader = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: MaterialColors.Colors.red,
          content: Text("OTP verification failed"),
        ),
      );
    }
  }



  Map<dynamic, dynamic>? fixedOtpMap;
  Future<void> fetchFixedOtpData() async {
    try {
      DatabaseEvent event = await mRootReference.child('FIXED_OTP').once();
      fixedOtpMap = event.snapshot.value as Map<dynamic, dynamic>?;
      notifyListeners();
    } catch (e) {
      print('An error occurred while fetching data: $e');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    super.dispose();
  }


  bool isFixedMobileNumber(String mobileNumber) {
    print(fixedOtpMap);
    return fixedOtpMap?.containsKey(mobileNumber) ?? false;
  }

  bool verifyFixedOtp(String mobileNumber, String enteredOtp) {
    final correctOtp = fixedOtpMap?[mobileNumber];
    return correctOtp == enteredOtp;
  }
  List<String> fixedOtpList = [];
  void fixedOtpChecking() {
    fixedOtpList.clear();
    mRootReference.child("FIXED_OTP").onValue.listen((databaseEvent) {
      if (databaseEvent.snapshot.exists) {
        fixedOtpList.clear();
        Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;
        map.forEach((key, value) {
          fixedOtpList.add(key.toString());
        });
      }
      notifyListeners();
    });
  }
  void checkValueForKey(
      String targetKey,
      String pin,
      BuildContext context,

      ) {
    AdminProvider adminProvider = Provider.of<AdminProvider>(
      context,
      listen: false,
    );
    otpLoader = true;
    notifyListeners();
    mRootReference.child("FIXED_OTP").onValue.listen((databaseEvent) {
      if (databaseEvent.snapshot.exists) {
        Map<dynamic, dynamic> map = databaseEvent.snapshot.value as Map;

        map.forEach((key, value) {
          String keyControllerValue = key.toString();
          String valueControllerValue = value.toString();

          if (keyControllerValue == targetKey) {
            // The targetKey exists in the database
            // Do something with the corresponding value
            print("Value for key $targetKey is $valueControllerValue");

            if (valueControllerValue == pin) {

                adminAuthorized(
               loginPhoneController.text,
                  context,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: blueDBF3FF,
                    content: Text(
                       "Login Success",
                    ),
                    duration: const Duration(milliseconds: 3000),
                  ),
                );

            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: Colors.red,
                  content: Text("Invalid OTP. Please check your entered code"),
                ),
              );
              otpLoader = false;
              // otpverifycontroller.clear();
              // adminProvider.otpController.clear();
              // adminProvider.showOtpWidForAdmin = false;
              adminProvider.notifyListeners();
              notifyListeners();
            }
          }
        });
      }
    });
  }
  void firbaseOtpHeader() {
    print("fvkjfnvjkfv");
    mRootReference.child('0').child('CURRENT_OTP').onValue.listen((event) {
      if (event.snapshot.exists) {
        firbaseOtp = event.snapshot.value.toString();
        print("fvnkfjvf");
      }
    });
    notifyListeners();
  }

  // Future<void> userAuthorized(String? phoneNumber, BuildContext context) async {
  //   if (phoneNumber == null || phoneNumber.isEmpty) {
  //     throw Exception("Phone number is null or empty");
  //   }
  //   var querySnapshot = await db
  //       .collection("CUSTOMERS")
  //       .where("PHONE", isEqualTo: phoneNumber.toString())
  //       .get();
  //   // print(packageName.toString()+"jhfvnjksnjdf");
  //
  //   if (querySnapshot.docs.isNotEmpty) {
  //     // startLoad();
  //     final SharedPreferences pref = await SharedPreferences.getInstance();
  //     await pref.setString("PHONE",phoneNumber);
  //
  //     print(phoneNumber.toString() + ' DIWOJDIOJD23');
  //     for (var element in querySnapshot.docs) {
  //       Map<dynamic, dynamic> map = element.data();
  //       String name = map['NAME'].toString();
  //       String id = element.id;
  //       String phone = map['PHONE'].toString();
  //       String type = map['LOGIN_USER_TYPE'].toString();
  //
  //       if (!kIsWeb) {
  //         final provider = Provider.of<AuthProviderForSE>(context, listen: false);
  //         if (provider.packageName.toString() == "com.spine.pest_control") {
  //           print("khrfdkjeknj");
  //           final SharedPreferences pref = await SharedPreferences.getInstance();
  //           await pref.setString("PHONE", phoneNumber);
  //           print(id + 'LSALDMLASD ' + type);
  //           if (type == "CUSTOMER") {
  //             MainProvider mainpro =
  //             Provider.of<MainProvider>(context, listen: false);
  //             print("asdfasdf");
  //             print("asdfasdf2323");
  //             // mainpro.getProductsAll(id);
  //             // mainpro.getCategories(id);
  //             // mainpro.setLastSaleNumber();
  //             // mainpro.getSavedBillList(id);
  //             callNextReplacement(
  //               BottomNavigationBarForLoginCustomer(userId: id, userName: name,),
  //               context,
  //             );
  //           }
  //           else{}
  //         }
  //         else{}
  //       }
  //     }
  //     // stopLoad();
  //   } else {
  //     // stopLoad();
  //     SharedPreferences prefs =
  //     await SharedPreferences.getInstance();
  //     prefs.clear();
  //     Navigator.of(context).pushAndRemoveUntil(
  //         MaterialPageRoute(
  //             builder: (context) =>
  //             LoginScreen()),
  //             (Route<dynamic> route) => false);
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("User Not Found!"),
  //           duration: Duration(milliseconds: 3000),));
  //     Loginphnnumber.clear();
  //     otpverifycontroller.clear();
  //
  //   }
  // }

  Future<void> userAuthorized(String? phoneNumber, BuildContext context) async {

    if (phoneNumber == null || phoneNumber.isEmpty) {
      throw Exception("Phone number is null or empty");
    }

    try {
      var querySnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_PHONE", isEqualTo: phoneNumber)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final SharedPreferences pref = await SharedPreferences.getInstance();
        await pref.setString("CUSTOMER_PHONE", phoneNumber);


        for (var element in querySnapshot.docs) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          Map<String, dynamic> map = element.data ();
          String name = map['CUSTOMER_NAME'] ?? '';
          String id = element.id;
          String custId = map['CUSTOMER_ID'] ?? '';
          String phone = map['CUSTOMER_PHONE'] ?? '';
          String type = map['LOGIN_USER_TYPE'] ?? '';
          prefs.setString('customerId', custId);
          prefs.setString('customerPhone', phoneNumber);
          prefs.setString('customerName', name);

          if (!kIsWeb) {
            final provider = Provider.of<AuthProviderForSE>(context, listen: false);

            await pref.setString("CUSTOMER_PHONE", phone);

            if (type == "CUSTOMER") {
              CustomerProvider custPro = Provider.of<CustomerProvider>(context, listen: false);
                 custPro.fetchCustDetails(id);
              await custPro.getCurrentLocationDetails();
              custPro.fetchBanners();
              custPro.fetchCoupons();
              custPro.fetchPetBottlesAndAccessories("Al Barsha");
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) =>
                    BottomNavigationBarForSubscriberCustomer(customerId: custId,),
                ),
                    (route) => false,
              );
            }
          }
        }
      } else {
        // User not found scenario
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.clear();

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => LoginScreenAdmin()),
              (Route<dynamic> route) => false,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("User Not Found!"),
            duration: Duration(milliseconds: 3000),
          ),
        );

        Loginphnnumber.clear();
        otpverifycontroller.clear();
      }
    } catch (e) {
      print("Error in userAuthorized: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("An error occurred. Please try again."),
          duration: Duration(milliseconds: 3000),
        ),
      );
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
                    onPressed: () async{
                      Navigator.pop(context);
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.clear();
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
                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      mobileNumberController.clear();
                      otpController.clear();
                      pushAndRemoveUntil(Getotpscreen(), context);
                      prefs.clear();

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


  ///admin authorized
  TextEditingController loginPhoneController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  bool showOtpWidForAdmin = false;
  bool sendOtpLoading = false;

  Future<void> adminAuthorized(
      String? phoneNumber,
      BuildContext context,
      ) async {
    var adWebPro = Provider.of<AdminWebProvider>(
      context,
      listen: false,
    );
    //
    try {
      if (phoneNumber == null || phoneNumber.trim().isEmpty) {
        throw Exception("Phone number is null or empty.");
      }
      var phone = phoneNumber.trim();
          String adminName='';
          String adminPhone='';
          String adminId='';
      var adminDoc =
      await db.collection("ADMINS").where("ADMIN_PHONE", isEqualTo: phone).get();
      if (adminDoc.docs.isNotEmpty && kIsWeb) {
        debugPrint("dfghj");
        // Handle admin login for web
        var adminDoc =
        await db
            .collection("ADMINS")
            .where("ADMIN_PHONE", isEqualTo: phone)
            .get();
        if (adminDoc.docs.isNotEmpty) {
          print("Admin found for phone: $phone");
          var userDatas = adminDoc.docs.first.data();
          adminPhone = phone;
          adminName = userDatas['ADMIN_NAME']?.toString() ?? "";
          adminId = adminDoc.docs.first.id.toString();
          debugPrint(
            "Admin Username: $adminName, Phone: $adminPhone, ID: $adminId",
          );
          notifyListeners();

          final SharedPreferences pref = await SharedPreferences.getInstance();
          await pref.setString("adminPhone", phone);
          await pref.setString('adminName', adminPhone);
          await pref.setString('adminId', adminId);
          adWebPro.fetchInitialEnquiriesAlgolia(
              fromDate: adWebPro.fromEnquiryDate ??  DateTime.now().subtract(Duration(hours: DateTime.now().hour, minutes: DateTime.now().minute, seconds: DateTime.now().second)),
              toDate: adWebPro.toEnquiryDate ?? DateTime.now(),
              statusQuery:'SAVED'
          );
          if (kIsWeb && context.mounted) {
            try {

              // callNextReplacement(
                callNextReplacement(
                  HomeScreenForAdmin(
                    addedByName: adminName,
                    addedById: adminId,
                    addedByPhone: adminPhone,
                  ),
                  context,
                );
              //   (
              //     // adminId: adminPhone,
              //     adminName: adminName,
              //     // adminPhone: loginNumber,
              //   ),
              //   context,
              // );
            } catch (e) {
              debugPrint("Error in admin web flow: $e");
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  // backgroundColor,
                  duration: Duration(milliseconds: 3000),
                  content: Text(
                    "Failed to load admin dashboard: $e",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Amikosemi',
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            }
          } else if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.transparent,
                duration: Duration(milliseconds: 3000),
                content: Text(
                  "Sorry, admin access is only available on the web platform",
                  textAlign: TextAlign.center,
                  softWrap: true,
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'Amikosemi',
                    color: Colors.black,
                  ),
                ),
              ),
            );
          }
        } else {
          throw Exception(
            "No user or admin found for the provided phone number",
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        debugPrint("Error in userAuthorized: $e");

        String errorMessage = "Sorry, Some Error Occurred: $e";

        // Existing error handling for network and Firebase
        if (e is SocketException) {
          errorMessage = "No Internet Connection. Please check your network.";
        } else if (e is FirebaseException && e.code == 'unavailable') {
          errorMessage = "Cannot connect to Firebase. Please try again later.";
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              errorMessage,
              textAlign: TextAlign.center,
              softWrap: true,
              style: TextStyle(
                fontSize: 15,
                fontFamily: 'Amikosemi',
                color: Colors.white,
              ),
            ),
          ),
        );
      }
    }
  }
}


