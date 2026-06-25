import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Controllers/authProviderForGM.dart';

class LoginScreenForGM extends StatelessWidget {
  const LoginScreenForGM({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: Center(
        child: Row(
          children: [
            Expanded(child: Image.asset('assets/rivier_new.png')),
            _LoginForm(),
          ],
        ),
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    //_mobileController.text = '';
    return Consumer<AuthProviderForGM>(
      builder: (context56, authProvider, child) {
        return Container(
          height: 550,
          width: 494,
          padding: const EdgeInsets.all(50),
          margin: const EdgeInsets.symmetric(horizontal: 30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 1),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text_Widget(
                text: "Welcome !",
                fontSize: 41,
                fontweight: FontWeight.w300,
              ),
              const SizedBox(height: 5),
              const Text_Widget(
                text: "Log in with your mobile number and OTP",
                fontSize: 11,
                fontweight: FontWeight.w400,
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    color: Color(0xFFF0F2F5),
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0, left: 10),
                      child: _buildLabel("Mobile Number"),
                    ),
                    _buildTextField(
                      onSubmitted: (value) {
                        authProvider.sendOTP(context);
                      },
                      controller: authProvider.mobileController,
                      hintText: "Enter Your Mobile Number",
                      maxLength: 13,
                      keyboardType: TextInputType.phone,
                      onChanged: (value) {
                        authProvider.updateMobileNumber(value);
                      },
                    ),
                  ],
                ),
              ),
              authProvider.isOtpSent
                  ? Column(
                      children: [
                        const SizedBox(height: 20),
                        _buildLabel2("OTP"),
                        Text_Widget(
                          text: "Resend OTP in ${authProvider.formattedTime}",
                          fontSize: 11,
                          fontweight: wt400,
                        ),
                        const SizedBox(height: 20),
                        _buildOtpFields(authProvider, context),
                        const SizedBox(height: 20),
                        authProvider.formattedTime == "0"
                            ? GestureDetector(
                                onTap: authProvider.canResendOtp
                                    ? () {
                                        authProvider.sendOTP(context);
                                      }
                                    : null,
                                child: Text(
                                  "Resend OTP",
                                  style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                      fontSize: font14,
                                      fontWeight: wt500,
                                      color: authProvider.canResendOtp
                                          ? blue8ED0
                                          : Colors.grey,
                                      decoration: TextDecoration.underline,
                                      decorationColor: authProvider.canResendOtp
                                          ? blue8ED0
                                          : Colors.grey,
                                      decorationThickness: 2,
                                      decorationStyle:
                                          TextDecorationStyle.solid,
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ],
                    )
                  : const SizedBox.shrink(),
              const SizedBox(height: 30),
              _buildLoginButton(context),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text_Widget(
        text: text,
        fontSize: 12,
        fontweight: wt500,
      ),
    );
  }

  Widget _buildLabel2(String text) {
    return Align(
      alignment: Alignment.center,
      child: Text_Widget(
        text: text,
        fontSize: 19,
        fontweight: wt400,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required TextInputType keyboardType,
    required ValueChanged<String> onChanged,
    required ValueChanged<String> onSubmitted,
    int? maxLength,
  }) {
    return SizedBox(
      height: 45,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLength: maxLength,
        style: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black87),
        decoration: InputDecoration(
          counterText: "",
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.black45),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
        onSubmitted: onSubmitted,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildOtpFields(AuthProviderForGM authProvider, BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 55,
      height: 55,
      textStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    return Pinput(
      length: 6,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration?.copyWith(
          border: Border.all(color: blue8ED0),
        ),
      ),
      controller: authProvider.otpController,
      onCompleted: (value) {
        if (authProvider.fixedOtpList
            .contains(authProvider.mobileController.text)) {
          authProvider.checkValueForKey(
              authProvider.mobileController.text, value, context);
        } else {
          authProvider.sendOTP(context);
        }
      },
      onChanged: (pin) {
        if (pin.length == 6) {
          if (authProvider.fixedOtpList
              .contains(authProvider.mobileController.text)) {
            authProvider.checkValueForKey(
                authProvider.mobileController.text, pin, context);
          } else {
            authProvider.login(context);
          }
        }
      },
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
    );
  }

  // Widget _buildLoginButton(BuildContext context) {
  //    return SizedBox(
  //      width: double.infinity,
  //      height: 50,
  //      child: Consumer<AuthProviderForCashier>(
  //          builder: (context35,authProvider,child) {
  //          return ElevatedButton(
  //            onPressed: (){
  //          if(!authProvider.isOtpSent){
  //          if (authProvider.fixedOtpList.contains(authProvider.mobileController.text)){
  //            authProvider.notifyOtpSendValue(true);
  //          }
  //          else{
  //            authProvider.sendOTP(context);
  //          }
  //          }else{
  //            authProvider.login(context);
  //          }
  //            },
  //
  //            style: ElevatedButton.styleFrom(
  //              backgroundColor: const Color(0xFF2C4BA6),
  //              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  //            ),
  //            child:authProvider.isLoading?const SizedBox(
  //                height: 18,
  //                width: 18,
  //                child: CircularProgressIndicator(color: Colors.white,))
  //                :Text(!authProvider.isOtpSent ? "Send OTP":"Log In",
  //                style: const TextStyle(fontSize: 18, color: Colors.white)),
  //          );
  //        }
  //      ),
  //    );
  //  }
  Widget _buildLoginButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: Consumer<AuthProviderForGM>(
        builder: (context35, authProvider, child) {
          return ElevatedButton(
            onPressed: () async {
              if (!authProvider.isOtpSent) {
                final isCashier = await authProvider.checkIfCashier(context);
                if (isCashier) {
                  authProvider.sendOTP(context);
                }
              } else {
                authProvider.login(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2C4BA6),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: authProvider.isLoading
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(color: Colors.white),
                  )
                : Text(
                    !authProvider.isOtpSent ? "Send OTP" : "Log In",
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
          );
        },
      ),
    );
  }
}
