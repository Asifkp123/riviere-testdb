import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/authProviderForSalesManager.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:sms_autofill/sms_autofill.dart';

class OtpVerificationScreenSalesManager extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String salesmanregion;
  OtpVerificationScreenSalesManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.salesmanregion});

  @override
  State<OtpVerificationScreenSalesManager> createState() =>
      _OtpVerificationScreenSalesManagerState();
}

class _OtpVerificationScreenSalesManagerState
    extends State<OtpVerificationScreenSalesManager> with CodeAutoFill {
  TextEditingController otpController = TextEditingController();
  String? appSignature;
  bool isListening = false;

  @override
  void initState() {
    super.initState();
    _listenOtp();
  }

  void _listenOtp() async {
    appSignature = await SmsAutoFill().getAppSignature;
    await SmsAutoFill().listenForCode();
    print("APP SIGNATURE: $appSignature");
    setState(() {
      isListening = true;
    });
  }

  @override
  void dispose() {
    SmsAutoFill().unregisterListener();
    super.dispose();
  }

  @override
  void codeUpdated() {
    if (code != null) {
      final authProvider =
          Provider.of<AuthProviderForSalesManager>(context, listen: false);
      authProvider.updateOTP(code!);
      // Automatically verify when OTP is received

      // authProvider.login(context,widget.addedById,widget.addedByName,widget.addedByPhone,widget.salesmanregion);
    }
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 45,
      height: 45,
      textStyle:
      TextStyle(fontSize: font16, color: black0000, fontWeight: wt400),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(25),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: const Color.fromRGBO(114, 178, 238, 1)),
      borderRadius: BorderRadius.circular(25),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        color: const Color.fromRGBO(234, 239, 243, 1),
      ),
    );
    final authProvider = Provider.of<AuthProviderForSalesManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50.0),
        child: AppBar(
          backgroundColor: whiteFFFF,
        ),
      ),
      body: Column(
        children: [
          if (!authProvider.isConnected)
            Container(
              color: Colors.orange,
              padding: const EdgeInsets.all(8),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.warning, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    "No internet connection",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          Expanded(
            child: Container(
              width: width,
              height: height,
              color: whiteFFFF,
              child: ListView(
                physics: const NeverScrollableScrollPhysics(),

                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  sizedBoxHT35,
                  Image(
                    image: const AssetImage("assets/riviere.png"),
                    height: height / 14.12,
                  ),
                  sizedBoxHT87,
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: width / 30),
                    child: Column(
                      children: [
                        Text_Widget(
                          text: "Detecting OTP (${authProvider.formattedTime})",
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                        sizedBoxHT25,
                        Text_Widget(
                          text:
                              "We have sent 6-digit password on your mobile number",
                          fontSize: font12,
                        ),
                        Text_Widget(
                          text: " ${authProvider.mobileNumber}",
                          fontSize: font12,
                        ),
                        sizedBoxHT25,
                      ],
                    ),
                  ),
                  Consumer<AuthProviderForSalesManager>(
                    builder: (context25,authProvider,child) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Pinput(
                          length: 6,
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: focusedPinTheme,
                          submittedPinTheme: submittedPinTheme,
                          controller: authProvider.otpController,
                          pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                          showCursor: true,
                          onCompleted: (pin) {
                            authProvider.updateOTP(pin);
                            //authProvider.login(context);
                          },
                          onChanged: (pin) {
                            if (pin.length == 6) {
                              print("mcjskknvcjsdnvj "+widget.addedByPhone);
                              if (authProvider.fixedOtpList.contains(widget.addedByPhone)) {
                                authProvider.checkValueForKey(widget.addedByPhone, pin, context);
                                print("if work   "+widget.addedByPhone);
                              } else {
                                print("else work "+widget.addedByPhone);
                                authProvider.login(context,widget.addedById,widget.addedByName,widget.addedByPhone,widget.salesmanregion);
                              }
                              authProvider.updateOTP(pin);
                            }
                          },
                        ),
                      );
                    }
                  ),
                  sizedBoxHT25,
                  // TextButton(
                  //   onPressed: authProvider.canResendOtp
                  //       ? () => authProvider.sendOTP(context)
                  //       : null,
                  //   child: Text('Resend OTP',
                  //       style: GoogleFonts.poppins(
                  //         textStyle: TextStyle(
                  //           fontSize: font14,
                  //           fontWeight: wt500,
                  //           color: authProvider.canResendOtp
                  //               ? blue8ED0
                  //               : Colors.grey,
                  //           decoration: TextDecoration.underline,
                  //           decorationColor: authProvider.canResendOtp
                  //               ? blue8ED0
                  //               : Colors.grey,
                  //           decorationThickness: 2,
                  //           decorationStyle: TextDecorationStyle.solid,
                  //         ),
                  //       )),
                  // ),
                  sizedBoxHT25,
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 25.0, left: 25, right: 25),
          child: PrimaryButton_Widget_AddProduct(
            text: "Verify",
            fontSize: 16,
            width: double.infinity,
            height: 50,
            onPressed: authProvider.isLoading
                ? null
                : () {
                    // authProvider.login(context,widget.addedById,widget.addedByName,widget.addedByPhone,widget.salesmanregion);
                  },
            child: authProvider.isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.blueAccent,
                      strokeWidth: 2,
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
