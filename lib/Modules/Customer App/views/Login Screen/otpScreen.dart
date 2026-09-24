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
import 'getOtpScreen.dart';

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
      return PopScope(
        canPop: Navigator.canPop(context),
        onPopInvoked: (didPop) {
          if (didPop) return;
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          } else {
            callNextReplacement(Getotpscreen(), context);
          }
        },
        child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/CustomerApp/Register.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          if (Navigator.canPop(context)) {
                            finish(context);
                          } else {
                            callNextReplacement(Getotpscreen(), context);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle, color: clFFFFFF),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 18,
                            color: cl000000,
                          ),
                        ),
                      ),
                      Image.asset(
                          "assets/CustomerApp/customerAppHomeTopRiviereIcon.png",
                          height: 25),
                      const SizedBox(width: 40),
                    ],
                  ),
                  sizedBoxHT45,
                  Text(
                    'Enter OTP',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: wt700,
                      color: black0000,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'OTP Sent to ${widget.phoneNumber}',
                    style: GoogleFonts.poppins(
                      fontSize: font14,
                      color: grey9B9B,
                      fontWeight: wt400,
                    ),
                  ),
                  sizedBoxHT30,
                  Pinput(
                    controller: value.otpControllerCA,
                    length: 6,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    defaultPinTheme: PinTheme(
                      width: 52,
                      height: 56,
                      textStyle: GoogleFonts.poppins(
                          fontSize: font18,
                          color: black0000,
                          fontWeight: wt500),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        border: Border.all(color: greyEBEB),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    focusedPinTheme: PinTheme(
                      width: 52,
                      height: 56,
                      textStyle: GoogleFonts.poppins(
                          fontSize: font18,
                          color: black0000,
                          fontWeight: wt500),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        border: Border.all(color: blue2C3F, width: 1.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                    showCursor: true,
                    onCompleted: (pin) => {
                    loginProvider.verifyApi(value.otpControllerCA.text,
                    context, widget.customerId, widget.customerName, from: widget.from),
                    },
                  ),
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
            ),
            )],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 15),
                  Consumer<LoginProvider>(builder: (context, logPro, _) {
                    return SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          if (logPro.otpLoader) {
                            return;
                          }
                          if (loginProvider.verifyFixedOtp(
                              widget.phoneNumber, value.otpControllerCA.text)) {
                            loginProvider.otpLoader = true;
                            value.notifyListeners();
                            if (widget.from == 'editProfile') {
                              loginProvider.updateCustomerData(context);
                            } else {
                              callNext(
                                  BottomNavigationBarForLoginCustomer(
                                    userId: widget.customerId,
                                    userName: widget.phoneNumber,
                                  ),
                                  context);
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(const SnackBar(
                                backgroundColor: Colors.green,
                                content: Text("Login Success"),
                                duration: Duration(milliseconds: 3000),
                              ));
                            }
                          } else {
                            loginProvider.verifyApi(value.otpControllerCA.text,
                                context, widget.customerId, widget.customerName, from: widget.from);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue2C3F,
                          foregroundColor: whiteFFFF,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: logPro.otpLoader
                            ? const CircularProgressIndicator(color: whiteFFFF)
                            : Text(
                                'Verify',
                                style: GoogleFonts.poppins(
                                  fontSize: font16,
                                  fontWeight: wt600,
                                  color: whiteFFFF,
                                ),
                              ),
                      ),
                    );
                  }),
                  sizedBoxHT10,
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     if (loginProvider.isResending)
                  //       Container(
                  //         width: 20,
                  //         height: 20,
                  //         margin: const EdgeInsets.only(right: 10),
                  //         child: const CircularProgressIndicator(
                  //           strokeWidth: 2,
                  //           color: blue2C3F,
                  //         ),
                  //       ),
                  //     if (loginProvider.countdown > 0)
                  //     // Show countdown timer when active
                  //       Text(
                  //         'Resend OTP in ${loginProvider.countdown}s',
                  //         style: GoogleFonts.poppins(
                  //           fontSize: font14,
                  //           fontWeight: wt600,
                  //           color: blue2C3F.withOpacity(0.5),
                  //         ),
                  //       )
                  //     else
                  //       GestureDetector(
                  //         onTap: loginProvider.canResendOtp
                  //             ? () => loginProvider.resendOtp(
                  //             widget.phoneNumber,
                  //             widget.customerId,
                  //             widget.customerName,
                  //             context)
                  //             : null,
                  //         child: Text(
                  //           'Resend OTP',
                  //           style: GoogleFonts.poppins(
                  //             fontSize: font14,
                  //             fontWeight: wt600,
                  //             color: blue2C3F,
                  //             decoration: TextDecoration.underline,
                  //           ),
                  //         ),
                  //       ),
                  //   ],
                  // ),
                  const SizedBox(height: 15),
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
