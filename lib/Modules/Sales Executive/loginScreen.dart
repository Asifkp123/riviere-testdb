import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/authProviderForSE.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/my_functions.dart';
import 'otpVerification_Screen.dart';

class LoginScreenForSEApp extends StatelessWidget {
  const LoginScreenForSEApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProviderForSE>(context);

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
        child: Container(
          width: width,
          height: height,
          color: whiteFFFF,
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: height / 23.63),
              Image(
                image: const AssetImage("assets/riviere.png"),
                height: height / 14.12,
              ),
              sizedBoxHT87,
              Text_Widget(
                text: "Login!",
                fontSize: font19,
                fontweight: wt500,
              ),
              sizedBoxHT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: width / 30),
                width: width / 1.5,
                child: Column(
                  children: [
                    Text_Widget(
                      text: "We Will Send You A One Time",
                      color: grey9F9F,
                      fontSize: font12,
                    ),
                    Text_Widget(
                      text: "Password To Your Phone Number",
                      color: grey9F9F,
                      fontSize: font12,
                    ),
                  ],
                ),
              ),
              sizedBoxHT26,
              Consumer<AuthProviderForSE>(
                builder: (context34,authProvider,child) {
                  return Container(
                    width: width / 1.15,
                    // height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 1,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: TextFormField(
                      controller: authProvider.mobileController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: "Mobile Number",
                        hintStyle: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            color: grey5A5A,
                            fontSize: font14,
                            fontWeight: wt400,
                          ),
                        ),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                      inputFormatters: const [
                        // LengthLimitingTextInputFormatter(10),
                      ],
                    ),
                  );
                }
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
      bottomNavigationBar:  SafeArea(
        child: Consumer<AuthProviderForSE>(
            builder: (context35,authProvider,child) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 25.0, left: 25, right: 25),
              child: PrimaryButton_Widget_AddProduct(
                text: "Login",
                fontSize: 16,
                width: double.infinity,
                height: 50,
                onPressed: authProvider.isLoading
                    ? null
                    : () {
                  if (authProvider.fixedOtpList.contains(authProvider.mobileController.text)){
                    callNextReplacement(OtpVerificationScreen(phone: authProvider.mobileController.text,), context);
                  }
                  else{
                    authProvider.sendOTP(context,authProvider.mobileController.text);
                  }
                        // authProvider.updateMobileNumber(authProvider.mobileController.text);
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
              ),
            );
          }
        ),
      ),
    );
  }
}
