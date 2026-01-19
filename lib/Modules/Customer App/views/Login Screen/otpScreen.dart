import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../LoginCustomer/Views/BottomNavigationBar For LogIn Customer/BottomNavigationBarForLoginCustomer.dart';

class OtpScreenCA extends StatefulWidget {
  String customerId;
  String customerName;
  String phoneNumber;
  String from;
  final String otp;
  OtpScreenCA({super.key,required this.customerId,required this.customerName,required this.phoneNumber,required this.from, this.otp = "",});

  @override
  State<OtpScreenCA> createState() => _OtpScreenCAState();
}

class _OtpScreenCAState extends State<OtpScreenCA> {

  @override
  void initState() {
    super.initState();

    // if (widget.otp.isNotEmpty) {
    //   Future.delayed(const Duration(milliseconds: 500), () {
    //     final provider = Provider.of<CustomerProvider>(context, listen: false);
    //     provider.otpControllerCA.setText(widget.otp);
    //   });
    // }
  }

  @override
  Widget build(BuildContext context) {



    final defaultPinTheme = PinTheme(
      width: 52,
      height: 56,
      textStyle:
          TextStyle(fontSize: font16, color: black0000, fontWeight: wt400),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: const Color.fromRGBO(114, 178, 238, 1)),
      borderRadius: BorderRadius.circular(8),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        color: const Color.fromRGBO(234, 239, 243, 1),
      ),
    );

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer2<CustomerProvider,LoginProvider>(builder: (context, value, loginProvider,child) {
      return Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  'assets/gif/customerapploginbg-1_sOfxvCRi (2).gif'),
              fit: BoxFit.fill,
            ),
          ),
          child: SafeArea(
            child: Container(
              decoration: const BoxDecoration(
                  gradient: LinearGradient(
                colors: [black0000, transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              )),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: width / 30),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text_Widget(
                                text: "Please enter ",
                                fontSize: font24,
                                fontweight: wt700,
                                color: blue8ED0,
                              ),
                              Text_Widget(
                                text: "OTP",
                                fontSize: font24,
                                fontweight: wt900,
                                color: whiteFFFF,
                              ),
                            ],
                          ),
                          sizedBoxHT3,
                          Row(
                            children: [
                              Text_Widget(
                                text: "Sent to ",
                                fontSize: font14,
                                color: whiteFFFF,
                              ),
                              Text_Widget(
                                text: " +91 ${widget.phoneNumber}",
                                fontSize: font14,
                                color: whiteFFFF,
                              ),
                            ],
                          ),
                          sizedBoxHT20,
                        ],
                      ),
                    ),
                    Pinput(
                      controller: value.otpControllerCA,
                      length: 6,
                      defaultPinTheme: defaultPinTheme.copyWith(
                        height: 56,
                        width: 52,
                        decoration: BoxDecoration(
                          color: whiteEEEE,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
            
                      focusedPinTheme: defaultPinTheme.copyWith(
                          decoration: const BoxDecoration(
                              color: whiteFFFF,
                              shape: BoxShape.rectangle,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)))),
                      // validator: (s) {
                      //   return s == '111111' ? null : 'Pin is incorrect';
                      // },
                      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                      showCursor: true,
                      onCompleted: (pin) => print(pin),
                    ),
                    sizedBoxHT25,
                    Consumer<LoginProvider>(
                      builder: (context,logPro,_) {
                        return PrimaryButton_Widget(
                            text: 'Verify',
                            fontSize: font16,
                            height: height / 15.6,
                            width: width,
                            showLoader: logPro.otpLoader,
                            onPressed: () {
                              // if (value.otpControllerCA.text.isNotEmpty) {
                              //   // ScaffoldMessenger.of(context).showSnackBar(
                              //   //   SnackBar(
                              //   //     content: Text('Please enter the required value.'),
                              //   //     duration: Duration(seconds: 2),
                              //   //   ),
                              //   // );
                              // }
                              // value.pageNavigationForCustomerApp(context);
                              // callNext(BottomBar(), context);
                              if(logPro.otpLoader){
                                return;
                              }
                              if(loginProvider.verifyFixedOtp(widget.phoneNumber,widget.otp)){
                                // value.userAuthorized(phoneNumber,context);
                                // callNextReplacement(WardHomeScreen(), context);
            
                                loginProvider.otpLoader = true;
                                print("Entered OTP: ${widget.otp}");
            
                                // mainPro.fetchCreditClients();
                                // mainPro.fetchMissedServices();
                                // mainPro.generateWeeksForYear();
                                value.notifyListeners();
                                callNext(BottomNavigationBarForLoginCustomer(userId: widget.customerId, userName: widget.phoneNumber,), context);
                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                                  backgroundColor: Colors.green,
                                  content: Text("Login Success"),
                                  duration: Duration(milliseconds: 3000),
                                ));
                              }
                              else {
                                loginProvider.verifyApi(
                                    value.otpControllerCA.text, context,
                                    widget.customerId, widget.customerName);
                              }
                            });
                      }
                    ),
                    sizedBoxHT45,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (loginProvider.isResending)
                          Container(
                            width: 20,
                            height: 20,
                            margin: const EdgeInsets.only(right: 10),
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: blue8ED0,
                            ),
                          ),
            
                        TextButton(
                          onPressed: loginProvider.canResendOtp
                              ? () => loginProvider.resendOtp(
                              widget.phoneNumber,
                              widget.customerId,
                              widget.customerName,
                              context)
                              : null,
                          child: Text(
                            'Resend OTP',
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: font16,
                                fontWeight: wt500,
                                color: loginProvider.canResendOtp
                                    ? blue8ED0
                                    : blue8ED0.withOpacity(0.5),
                                decoration: TextDecoration.underline,
                                decorationColor: loginProvider.canResendOtp
                                    ? blue8ED0
                                    : blue8ED0.withOpacity(0.5),
                                decorationThickness: 2,
                                decorationStyle: TextDecorationStyle.solid,
                              ),
                            ),
                          ),
                        ),
            
                        // if (loginProvider.countdown > 0)
                        //   Padding(
                        //     padding: const EdgeInsets.only(left: 8.0),
                        //     child: Text(
                        //       "(${loginProvider.countdown}s)",
                        //       style: GoogleFonts.poppins(
                        //         textStyle: TextStyle(
                        //           fontSize: font14,
                        //           fontWeight: wt400,
                        //           color: whiteFFFF.withOpacity(0.7),
                        //         ),
                        //       ),
                        //     ),
                        //   ),
                      ],
                    ),
                    sizedBoxHT25,
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
