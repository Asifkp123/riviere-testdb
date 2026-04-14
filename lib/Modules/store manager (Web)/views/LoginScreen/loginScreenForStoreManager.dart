import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/authProviderForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:pinput/pinput.dart';

import '../../../../Constants/SizedBox.dart';

class LoginScreenForStoreManager extends StatelessWidget {
  const LoginScreenForStoreManager({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.8,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Image.asset('assets/rivier_new.png')),
              sizedBoxWT50,
              Expanded(child: _LoginForm()),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoginForm extends StatefulWidget {
  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  @override
  void initState() {
    super.initState();
    // Reset auth state every time the login screen appears (after logout or restart)
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (mounted) {
    //     final authProvider =
    //         Provider.of<AuthProviderForStoreManager>(context, listen: false);
    //     authProvider.resetState();
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProviderForStoreManager>(
      builder: (context, authProvider, child) {
        return Container(
          // height: 550,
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
              Visibility(
                visible: authProvider.isOtpSent ? true : false,
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    _buildLabel2("OTP"),
                    if (authProvider.isOtpSent)
                      Text_Widget(
                        text: "Resend OTP in ${authProvider.formattedTime}",
                        fontSize: 11,
                        fontweight: wt400,
                      ),
                    const SizedBox(height: 20),
                    _buildOtpFields(authProvider, context),
                    const SizedBox(height: 20),
                    GestureDetector(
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
                            decorationStyle: TextDecorationStyle.solid,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              _buildLoginButton(authProvider, context),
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

  Widget _buildOtpFields(
      AuthProviderForStoreManager authProvider, BuildContext context) {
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
        // Handle OTP completion if needed
        authProvider.updateOTP(value);
      },
      onChanged: (value) {
        authProvider.updateOTP(value);
      },
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
    );
  }

  Widget _buildLoginButton(
      AuthProviderForStoreManager authProvider, BuildContext context) {
    return Consumer<StoreManagerWebProvider>(builder: (context1, value, child) {
      return SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: authProvider.isLoading
              ? null
              : () async {
                  final buttonPressTime = DateTime.now();
                  print('============================================');
                  print('🔘 BUTTON PRESSED at: $buttonPressTime');
                  print(
                      '📌 Current State - isOtpSent: ${authProvider.isOtpSent}, isLoading: ${authProvider.isLoading}');
                  print('============================================');

                  if (authProvider.isOtpSent) {
                    print('➡️ [LOGIN FLOW] Starting login process...');
                    final loginStartTime = DateTime.now();

                    // --- authProvider.login ---
                    print(
                        '📞 [LOGIN] Calling authProvider.login() at: $loginStartTime');
                    await authProvider.login(context);
                    final loginEndTime = DateTime.now();
                    final loginDuration =
                        loginEndTime.difference(loginStartTime);
                    print('✅ [LOGIN] authProvider.login() completed');
                    print(
                        '⏱️ [LOGIN] Time taken: ${loginDuration.inMilliseconds}ms');

                    // --- value.checkStoreManger ---
                    print(
                        '📞 [CHECK] Calling value.checkStoreManger() at: $loginEndTime');
                    final checkStartTime = DateTime.now();
                    bool loginSuccess = await value.checkStoreManger(context1);
                    final checkEndTime = DateTime.now();
                    final checkDuration =
                        checkEndTime.difference(checkStartTime);
                    print(
                        '✅ [CHECK] checkStoreManger() completed - loginSuccess: $loginSuccess');
                    print(
                        '⏱️ [CHECK] Time taken: ${checkDuration.inMilliseconds}ms');

                    if (loginSuccess) {
                      print(
                          '🟢 [SUCCESS] Login successful! Setting route list loader...');
                      authProvider.setRouteListLoader(true);

                      // --- value.loadSavedStaffDetails ---
                      print(
                          '📞 [STAFF] Calling value.loadSavedStaffDetails()...');
                      final staffStartTime = DateTime.now();
                      await value.loadSavedStaffDetails();
                      final staffEndTime = DateTime.now();
                      final staffDuration =
                          staffEndTime.difference(staffStartTime);
                      print('✅ [STAFF] loadSavedStaffDetails() completed');
                      print(
                          '⏱️ [STAFF] Time taken: ${staffDuration.inMilliseconds}ms');

                      authProvider.setRouteListLoader(false);
                      print('🏁 [DONE] Route list loader set to false');
                    } else {
                      print(
                          '🔴 [FAILED] Login failed! Setting route list loader to false...');
                      authProvider.setRouteListLoader(false);
                    }

                    final totalDuration =
                        DateTime.now().difference(buttonPressTime);
                    print('============================================');
                    print(
                        '🏆 [TOTAL LOGIN FLOW] Total time: ${totalDuration.inMilliseconds}ms (${totalDuration.inSeconds}s)');
                    print('============================================');
                  } else {
                    // --- OTP Flow ---
                    print(
                        '➡️ [OTP FLOW] OTP not yet sent. Calling authProvider.sendOTP()...');
                    final otpSendStart = DateTime.now();
                    print('📤 [OTP] sendOTP() called at: $otpSendStart');

                    authProvider.sendOTP(context);

                    final otpSendEnd = DateTime.now();
                    final otpCallDuration = otpSendEnd.difference(otpSendStart);
                    print('✅ [OTP] sendOTP() call returned at: $otpSendEnd');
                    print(
                        '⏱️ [OTP] sendOTP() call duration: ${otpCallDuration.inMilliseconds}ms');
                    print(
                        'ℹ️ [OTP] Note: Actual OTP delivery depends on network/SMS service');
                    print(
                        '⏳ [OTP] Waiting for user to receive OTP and press Login...');
                    print('============================================');
                  }
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2C4BA6),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: authProvider.isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(authProvider.isOtpSent ? "Log In" : "Send OTP",
                  style: const TextStyle(fontSize: 18, color: Colors.white)),
        ),
      );
    });
  }
}
