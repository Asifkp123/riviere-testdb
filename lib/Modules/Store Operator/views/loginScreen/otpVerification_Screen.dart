import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';

import 'package:sms_autofill/sms_autofill.dart';

// Import your necessary constants and provider
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class OtpVerificationScreenStoreOperator extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   OtpVerificationScreenStoreOperator({Key? key,required this.addedById,required this.addedByName,required this.addedByPhone}) : super(key: key);

  @override
  _OtpVerificationScreenStoreOperatorState createState() =>
      _OtpVerificationScreenStoreOperatorState();
}

class _OtpVerificationScreenStoreOperatorState
    extends State<OtpVerificationScreenStoreOperator> with CodeAutoFill {
  @override
  void initState() {
    super.initState();

    // Start listening for SMS code
    _startListeningForCode();
  }

  void _startListeningForCode() async {
    // Get app signature (optional but can help in SMS retrieval)
    String? appSignature = await SmsAutoFill().getAppSignature;
    print("App Signature: $appSignature");

    // Listen for SMS code
    await SmsAutoFill().listenForCode();
  }

  @override
  void codeUpdated() {
    // This method is called when an SMS code is detected
    if (code != null) {
      final authProvider =
          Provider.of<AuthProviderForStoreOperator>(context, listen: false);

      // Automatically update OTP and attempt login
      authProvider.updateOTP(code!);
      authProvider.login(context,widget.addedById,widget.addedByName,widget.addedByPhone);
    }
  }

  @override
  void dispose() {
    // Always unregister the SMS listener to prevent memory leaks
    SmsAutoFill().unregisterListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Pinput theming
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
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

    // Get the auth provider
    final authProvider = Provider.of<AuthProviderForStoreOperator>(context);

    // Get screen dimensions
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            children: [
              // Internet connection status indicator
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
                        )
                      ),

                      // Pinput OTP Input Field
                      Pinput(
                        length: 6,
                        defaultPinTheme: defaultPinTheme,
                        focusedPinTheme: focusedPinTheme,
                        submittedPinTheme: submittedPinTheme,
                        controller: authProvider.otpController,
                        pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                        showCursor: true,
                        onCompleted: (pin) {
                          authProvider.updateOTP(pin);
                          authProvider.login(context,widget.addedById,widget.addedByName,widget.addedByPhone);
                        },
                        onChanged: (pin) {
                          if (pin.length == 6) {
                            authProvider.updateOTP(pin);
                            authProvider.login(context,widget.addedById,widget.addedByName,widget.addedByPhone);
                          }
                        },
                      ),

                      sizedBoxHT25,

                      // Resend OTP Button
                      // TextButton(
                      //   onPressed: authProvider.canResendOtp
                      //       ? () => authProvider.sendOTP(context,widget.addedById,widget.addedByName,widget.addedByPhone)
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
        ),
      ),

      // Verify Button
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 25.0, left: 25, right: 25),
          child: Consumer<DbProviderForStoreOperator>(
            builder: (context1,value3,child) {
              return PrimaryButton_Widget_AddProduct(
                text: "Verify",
                fontSize: 16,
                width: double.infinity,
                height: 50,
                onPressed: authProvider.isLoading
                    ? null
                    : () {
        
                        authProvider.login(context,widget.addedById,widget.addedByName,widget.addedByPhone);
                      },
                child: authProvider.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : null,
              );
            }
          ),
        ),
      ),
    );
  }
}
