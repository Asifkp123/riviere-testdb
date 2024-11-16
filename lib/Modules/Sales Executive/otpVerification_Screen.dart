import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottumNavigation_Widget.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/myColors.dart';
import '../Store Manager/views/navBar_storeOparator/navBar_StoreManager.dart';
import '../Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../Salesman/views/navBarScreen/navBarScreen.dart';
import '../Store Manager/views/navBar_storeOparator/navBar_StoreManager.dart';
import '../Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';

class OtpVerificationScreen extends StatelessWidget {
  OtpVerificationScreen({super.key});
  TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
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
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50.0),
        child: AppBar(
          backgroundColor: whiteFFFF,
        ),
      ),
      body: Container(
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
                    text: "Detecting OTP (29 s)",
                    fontSize: font14,
                    fontweight: wt500,
                  ),
                  sizedBoxHT25,
                  Text_Widget(
                    text:
                        "  We have sent 6-digit password on your mobile number",
                    fontSize: font12,
                  ),
                  Text_Widget(
                    text: " +91 98765 43210",
                    fontSize: font12,
                  ),
                  sizedBoxHT25,
                ],
              ),
            ),
            Pinput(
              controller: otpController,
              length: 6,
              defaultPinTheme: defaultPinTheme.copyWith(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: whiteEEEE,
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              focusedPinTheme: defaultPinTheme.copyWith(
                  decoration: const BoxDecoration(
                color: whiteFFFF,
              )),
              // validator: (s) {
              //   return s == '111111' ? null : 'Pin is incorrect';
              // },
              pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
              showCursor: true,
            ),
            sizedBoxHT25,
            TextButton(
                onPressed: () {},
                child: Text('Resend OTP',
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: font14,
                        fontWeight: wt500,
                        color: blue8ED0,

                        decoration: TextDecoration.underline,
                        decorationColor: blue8ED0, // optional
                        decorationThickness: 2, // optional
                        decorationStyle: TextDecorationStyle.solid, // optional
                      ),
                    ))),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 43.0, left: 25, right: 25),
        child: PrimaryButton_Widget(
            text: "Verify",
            fontSize: 16,
            width: width / 1.15,
            height: height / 17,
            onPressed: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => otpController.text == "111111"
                          ? BottomNavigation()
                          : otpController.text == "222222"
                              ? const NavBarScreen_Driver()
                              : otpController.text == "333333"
                                  ? const NavBar_storeOparator()
                                  : otpController.text == "444444"
                                      ? NavBarStoreManager()
                                      : otpController.text == "555555"
                                          ? const NavBarScreen()
                                          : OtpVerificationScreen()));




            }),
      ),
    );
  }
}
