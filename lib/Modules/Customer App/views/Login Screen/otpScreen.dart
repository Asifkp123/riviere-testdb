import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';


class OtpScreenCA extends StatelessWidget {
   OtpScreenCA ({super.key});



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


    return Consumer<CustomerController>(
      builder: (context,value,child) {
        return Scaffold(
          body: Container(
            width: double.infinity,
            height:  double.infinity,
            decoration: BoxDecoration(
                image: DecorationImage(
                  image:AssetImage('assets/gif/customerapploginbg-1_sOfxvCRi (2).gif'),
                  fit: BoxFit.fill,
                ),

            ),
            child: Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [black0000,transparent],
                    begin:Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  )
              ),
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
                                text:
                                "Sent to ",
                                fontSize: font14,
                                color: whiteFFFF,
                              ),
                              Text_Widget(
                                text: " +91 98765 43210",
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
                            borderRadius: BorderRadius.all(Radius.circular(10))
                          )),
                      // validator: (s) {
                      //   return s == '111111' ? null : 'Pin is incorrect';
                      // },
                      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                      showCursor: true,
                      onCompleted: (pin) => print(pin),
                    ),

                    sizedBoxHT25,

                    PrimaryButton_Widget(
                        text: 'Verify',
                        fontSize: font16,
                        height: height/15.6,
                        width:width,
                        onPressed: (){
                          if(value.otpControllerCA.text.isNotEmpty){
                            // ScaffoldMessenger.of(context).showSnackBar(
                            //   SnackBar(
                            //     content: Text('Please enter the required value.'),
                            //     duration: Duration(seconds: 2),
                            //   ),
                            // );
                          }
                          value.pageNavigationForCustomerApp(context);
                        }
                    ),
                    sizedBoxHT45,
                    TextButton(
                        onPressed: () {},
                        child: Text('Resend OTP',
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: font16,
                                fontWeight: wt500,
                                color: blue8ED0,

                                decoration: TextDecoration.underline,
                                decorationColor: blue8ED0, // optional
                                decorationThickness: 2, // optional
                                decorationStyle: TextDecorationStyle.solid, // optional
                              ),
                            ))),
                    sizedBoxHT25,
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }
}
