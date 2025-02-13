import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Modules/Admin(web)/views/homeScreen/home_screen.dart';
import 'package:http/http.dart' as http;

class AuthProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController _mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  List<TextEditingController> otpControllers =
      List.generate(6, (_) => TextEditingController());

  String _mobileNumber = '';
  String adminId = 'login${DateTime.now().microsecondsSinceEpoch.toString()}';
  String _otp = '';
  int _otpValidity = 60; // OTP expiry in seconds
  Timer? _timer;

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

  // 🔹 Start OTP timer
  void _startTimer() {
    _otpValidity = 60;
    notifyListeners();
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_otpValidity > 0) {
        _otpValidity--;
        notifyListeners();
      } else {
        timer.cancel();
      }
    });
  }

  // 🔹 Generate a random 6-digit OTP
  String _generateOTP() {
    final Random random = Random();
    return (100000 + random.nextInt(900000)).toString(); // 6-digit OTP
  }

  // 🔹 Send OTP via API
  Future<void> sendOTP(BuildContext context) async {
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
        .collection("AdminUsers")
        .where("PHONE_NUMBER", isEqualTo: _mobileNumber)
        .where("DESIGNATION", isEqualTo: "Admin")
        .get();

    if (adminSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mobile number not found or not an ADMIN"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 🔹 Generate OTP
    String generatedOTP = _generateOTP();
    _otp = generatedOTP;
    print("Generated OTP: $_otp"); // Debugging

    // 🔹 Clear OTP fields
    for (var controller in otpControllers) {
      controller.clear();
    }
    notifyListeners(); // 🔹 Refresh UI

    _startTimer();

    try {
      String apiUrl =
          'https://m1.sarv.com/api/v2.0/sms_campaign.php?token=140634824266559c35cb5aa4.81948085&user_id=76595417&route=TR&template_id=13908&sender_id=SPINEO&language=EN&template=OTP+for+your+mobile+number+verification+is+$_otp.Spinecodes&contact_numbers=$_mobileNumber';

      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        await db.collection("Logins").doc(adminId).set({
          'mobile': _mobileNumber,
          'otp': generatedOTP,
          'timestamp': FieldValue.serverTimestamp(),
        });

        // 🔹 Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("OTP sent successfully!"),
            backgroundColor: Colors.green,
          ),
        );

        print("OTP Sent: $generatedOTP"); // Debugging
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

  // 🔹 Validate OTP & Navigate to Next Screen
  // 🔹 Validate OTP & Navigate to Next Screen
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

    // 🔹 Get OTP entered by the user
    String enteredOTP =
        otpControllers.map((controller) => controller.text).join();

    if (enteredOTP.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter the full 6-digit OTP"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 🔹 Compare entered OTP with stored OTP
    if (enteredOTP == _otp) {
      try {
        // 🔹 Save OTP and login timestamp to Firestore
        await db.collection("Logins").doc(adminId).set(
            {
              'mobile': _mobileNumber,
              'otp': _otp, // Store the OTP used at login time
              'login_timestamp': FieldValue.serverTimestamp(),
            },
            SetOptions(
                merge: true)); // 🔹 Ensures existing data is not overwritten

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreenForAdmin()),
        );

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
  }
}


// Future<void> sentOtp(String phoneNumber) async {
//     int otp = generateOtp();

//     final uri = Uri.parse("https://www.fast2sms.com/dev/bulkV2");

//     // HTTP Post Request
//     final response = await http.post(uri, headers: {
//       'authorization': apiKey,
//     }, body: {
//       'sender_id': 'FSTSMS',
//       'message': 'Your OTP is $otp',
//       'language': 'english',
//       'route': '4',
//       'numbers': phoneNumber,
//     });
//     if (response.statusCode == 200) {
//       print('OTP sent successfully!');
//     } else {
//       print('Failed to send OTP: ${response.body}');
//     }
//   }

// getOtpApi(String phone, BuildContext context, String from,String loginUserType,String alertFrom,String collectionFrom,  bool fromPackage,PackageModel item) async {
//     print("sdyhudsh");
//     randomOtp = "";
//     showLoading = true;
//     showOtpWidForAdmin = true;
//     notifyListeners();
//     loginPhone = phone;
//     String loginUsername = '';
//     // MainProvider mainpro = Provider.of<MainProvider>(context, listen: false);
//     try {
//       TimerProvider timeProvider =
//       Provider.of<TimerProvider>(context, listen: false);
//       // Check if the phone number exists in the database
//       final userRef = db.collection(collectionFrom);
//       final querySnapshot = await userRef.where('PHONE', isEqualTo: phone).get();

//       // final querySnapshot = await userRef.where('PHONE', isEqualTo: phone).where("CUSTOMER_STATUS",isEqualTo: "ACTIVE").get();

//       if (querySnapshot.docs.isNotEmpty) {
//         final userData = querySnapshot.docs.first.data();
//         print(collectionFrom+"jfhjehje");

//         await _generateOtp(phone, context, from,loginUserType,"login",fromPackage,item);
//         db.collection("OTP_COUNT").doc("OTP_COUNT").set(
//           {"OTP_COUNT": FieldValue.increment(1)},
//           SetOptions(merge: true),
//         );// Generate OTP

//       }

//       timeProvider.resetCountdown();
//       timeProvider. startCountdown();
//       if (alertFrom == "Resend") {
//         resendOtpNot();
//       }
//       notifyListeners();



//     } catch (e) {
//       notifyListeners();
//     }finally{
//       otpLoader = false;
//       showLoading = false;
//       notifyListeners();
//     }
//   }


  // bool showOtpWidForAdmin = false;
  // Future<void> _generateOtp(String phone, BuildContext context, String from,String loginUserType,String loginFrom,  bool fromPackage,PackageModel item) async {
  //   final dio = Dio();
  //   int min = 100000;
  //   int max = 999999;
  //   var randomizer = Random();
  //   var rNum = min + randomizer.nextInt(max - min);
  //   String headerName = "";

  //   randomOtp = rNum.toString();

  //   if (apiHeaderLock == "ON") {
  //     headerName =
  //     'https://m1.sarv.com/api/v2.0/sms_campaign.php?token=140634824266559c35cb5aa4.81948085&user_id=76595417&route=TR&template_id=13908&sender_id=SPINEO&language=EN&template=OTP+for+your+mobile+number+verification+is+$randomOtp.Spinecodes&contact_numbers=$phone';
  //   } else {
  //     headerName =
  //     'http://sapteleservices.com/SMS_API/sendsms.php?username=spinecodes&password=1210212102&mobile=$phone&message=OTP for your mobile number verification is $randomOtp \nSpinecodes&sendername=SPINEO&UC=U&routetype=1 &tid=1707170693815254163';
  //   }

  //   final response = await dio.get(headerName);

  //   if (response.statusCode == 200) {
  //     ScaffoldMessenger.of(context).showSnackBar( SnackBar(
  //       content: Text("OTP sent to phone successfully",style: GoogleFonts.poppins(
  //         fontWeight: FontWeight.w400,
  //         fontSize: 13,
  //         color: whiteFFFF,)),
  //       duration: Duration(milliseconds: 3000),
  //     ));
  //     if(loginUserType=="USER"){

  //       callNextReplacement(OtpScreen(userPhone: phone, loginFrom:loginFrom, fromPackage: fromPackage,item: item,), context,);
  //     }else if(loginUserType=="COORDINATOR"){
  //       callNextReplacement(OtpPage(phonenumber: ""), context);
  //     }
  //     else{
  //       showOtpWidForAdmin = true;
  //     }
  //   }else{
  //       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
  //         content: Text("Failed to send OTP. Please try again."),
  //         duration: Duration(milliseconds: 3000),
  //       ));
  //   }
  // }




  // Future<void> verifyApi(String pin, BuildContext context,String loginFrom,bool fromPackage,PackageModel item) async {
  //   otpLoader = true;
  //   notifyListeners();

  //   try {
  //     MainProvider mp =Provider.of<MainProvider>(context,listen: false);
  //     // var phone = phonenum!.substring(3, 13);
  //     var phone = loginPhone.trim();
  //     if (pin == randomOtp) {
  //       if(loginFrom=="Registration"){
  //         String sId= "${DateTime.now().millisecondsSinceEpoch}";
  //         mp.customerRegistration(context, true, sId);
  //       }


  //       userAuthorized(phone, context,loginFrom,fromPackage,item);
  //       // callNextReplacement(HomeScreenAdmin(), context);

  //       otpLoader = true;
  //       notifyListeners();

  //       ScaffoldMessenger.of(context).showSnackBar( SnackBar(
  //         content: Text("Login Success",style: GoogleFonts.poppins(
  //           fontWeight: FontWeight.w400,
  //           fontSize: 13,
  //           color: whiteFFFF,)),
  //         duration: Duration(milliseconds: 3000),
  //       ));

  //     }
  //     else {

  //       ScaffoldMessenger.of(context).showSnackBar(
  //          SnackBar(
  //           backgroundColor: Colors.red.withOpacity(0.5),
  //           content: Text("Invalid OTP. Please check your entered code",style: GoogleFonts.poppins(
  //             fontWeight: FontWeight.w400,
  //             fontSize: 13,
  //             color: whiteFFFF,)),
  //         ),
  //       );
  //       otpverifycontroller.clear();
  //     }

  //     otpLoader = false;
  //     notifyListeners();


  //     if (kDebugMode) {
  //       print("Login Success");
  //     }
  //   } catch (e) {
  //     otpLoader = false;
  //     notifyListeners();
  //     const snackBar = SnackBar(
  //       content: Text('Otp failed'),
  //     );

  //     ScaffoldMessenger.of(context).showSnackBar(snackBar);
  //   }
  // }