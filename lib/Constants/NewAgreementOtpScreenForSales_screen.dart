import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../Modules/Salesman/controllers/authProviderForSalesMan.dart';
import '../Modules/Salesman/controllers/salesManProvider.dart';
import '../Modules/Salesman/views/homeScreen/views/phoneOrderScreen/replace_screen.dart';
import '../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../Widgets/textWidget/texts_Widget.dart';
import 'SizedBox.dart';
import 'fontSize.dart';
import 'fontWeights.dart';
import 'myColors.dart';

class NewAgreementOtpScreenForSalesScreen extends StatelessWidget {
  String phoneNumber,docId,customerId,fromWhere;
   NewAgreementOtpScreenForSalesScreen({super.key,required this.phoneNumber,required this.docId,required this.customerId,required this.fromWhere});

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

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;


    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "OTP Verification",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              sizedBoxHT35,
              Container(
                // color: Colors.red,
                padding: EdgeInsets.symmetric(horizontal: width / 30),
                child: Column(
                  children: [
                    Consumer<SalesManProvider>(
                        builder: (context51,salesmanPro,child) {
                          return Text_Widget(
                            text: "Detecting OTP (${salesmanPro.otpValidity} s)",
                            fontSize: font14,
                            fontweight: wt500,
                          );
                        }
                    ),
                    sizedBoxHT25,
                    Text_Widget(
                      text: 'We have sent a 6-digit password on your mobile number',
                      fontSize: font12,
                      textAlign: TextAlign.center,
                    ),
                    sizedBoxHT8,
                    Text_Widget(
                      text: phoneNumber,
                      fontSize: font12,
                      textAlign: TextAlign.center,
                    ),

                    sizedBoxHT25,
                  ],
                ),
              ),
              Consumer2<SalesManProvider,AuthProviderForSalesMan>(
                  builder: (context21,salesmanPro,authProvider,child) {
                    return Pinput(
                      length: 6,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(6)
                      ],
                      defaultPinTheme: defaultPinTheme.copyWith(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      focusedPinTheme: defaultPinTheme.copyWith(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: whiteFFFF,
                          )),
                      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                      showCursor: true,
                      onChanged: (String pin){
                        if(pin.length==6){
                          print("jdsybcubsybyu : ");
                          showCustomBottomSheetAndNavigate(context);
                          salesmanPro.verifyNewAgreement(context);
                        }
                      },
                    );
                  }
              ),
              sizedBoxHT25,
              Consumer<SalesManProvider>(
                  builder: (context21,salesmanPro,child) {
                    return TextButton(
                      // onPressed: (){},
                      onPressed:
                      !salesmanPro.canResendOtp
                          ? () => salesmanPro.sendOTPForNewAgreement(context,phoneNumber,'ResendOtp',)
                          : null,
                      child: Text(
                        'Resend OTP',
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: font14,
                            fontWeight: wt500,
                            color: blue8ED0,
                            decoration: TextDecoration.underline,
                            decorationColor: blue8ED0,
                            decorationThickness: 2,
                            decorationStyle: TextDecorationStyle.solid,
                          ),
                        ),
                      ),
                    );
                  }
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 43.0, left: 25, right: 25),
        child: PrimaryButton_Widget(
          text: "Verify",
          fontSize: 16,
          width: width / 1.15,
          height: height / 17,
          onPressed: () {
            // String agreementText = getAgreementTextForCategory(category);
            // _showCustomBottomSheetAndNavigate(context, agreementText);
          },
        ),
      ),
    );
  }
  void showCustomBottomSheetAndNavigate(BuildContext context,) {

    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isDismissible: true,
      builder: (BuildContext bottomSheetContext) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        'assets/images/Right gif.gif',
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: 'New Agreement Updated!',
                          fontSize: 13,
                          fontweight: wt500,
                          color: black0000,
                        ),
                        Text_Widget(
                          text: 'New agreement has been upgraded',
                          fontSize: 11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}
