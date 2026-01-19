import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/Login%20Screen/registrationScreen.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Modules/Customer%20App/widget/containerWidget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'otpScreen.dart';

class Getotpscreen extends StatelessWidget {

   Getotpscreen({super.key,});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/gif/customerAppbg.gif"),
              fit: BoxFit.fill,
            ),
            // color: Colors.blue.withOpacity(0.8),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(top: height / 9),
              child: Container(
                height: height / 2,
                width: width / 2,
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("assets/images/location_bg.png")),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: height / 2,
                        ),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Enter Your",
                                style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                    color:
                                        blue9CFE, // Blue color for "Enter Your"
                                    fontFamily: GoogleFonts.poppins().fontFamily),
                              ),
                              TextSpan(
                                text: " Mobile",
                                style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontFamily: GoogleFonts.poppins()
                                        .fontFamily // White color for "Mobile"
                                    ),
                              ),
                              TextSpan(
                                text: " \nnumber",
                                style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    fontFamily: GoogleFonts.poppins().fontFamily
            
                                    /// White color for this part
                                    ),
                              ),
                              TextSpan(
                                text: " for OTP",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: blue9CFE, // Blue color for OTP
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                            ],
                          ),
                        ),
                        sizedBoxHT20,
                        Consumer<LoginProvider>(
                          builder: (context,value,child) {
                            return CustomTextFormField_Widget(
                              title: 'Mobile Number',
                              controller: value.mobileNumberController,
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your phone number';
                                } else if (value.length != 10) {
                                  return 'Phone number must be 10 digits long';
                                }
                                return null;
                              },
                            );
                          }
                        ),
                        sizedBoxHT10,
            
                        Consumer<LoginProvider>(
                          builder: (context,value,child) {
                            return InkWell(
                              onTap: () {
                                if(value.showLoading){
                                  return;
                                }
                                value.getOtpApi(value.mobileNumberController.text, '', '', context);
                                // callNext(OtpScreenCA(customerId: '', customerName: '', phoneNumber: '', from: '',), context);
                              },
                                child: RoundedBlueButtonWithLoader(width: width, text: "Get OTP",isLoaderOn: value.showLoading,));
                          }
                        ),
            
                        sizedBoxHT15,
                        const Center(
                          child: Text_Widget(
                            text: "Don't You Have Account?",
                            fontSize: 14,
                            fontweight: FontWeight.w400,
                            color: whiteFFFF,
                            // textAlign: TextAlign.center,
                          ),
                        ),
            
                        InkWell(
                          onTap: () {
                            callNext(RegistrationscreenForCA(), context);
                          },
                          child: Center(
                              child: Text(
                            "Register",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: blueB1FF,
                                decoration: TextDecoration.underline,
                                decorationColor: blueB1FF),
                          )),
                        ),
                        // SizedBox(
                        //   height: height / 25,
                        // )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CustomTextFormField_Widget extends StatelessWidget {
  final TextEditingController? controller;
  // final String hintText;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final String? title;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const CustomTextFormField_Widget({
    super.key,
    this.controller,
    // required this.hintText,
    required this.validator,
    this.keyboardType,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      height: height / 15.3,
      width: double.infinity,
      padding: EdgeInsets.only(top: 10, bottom: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: whiteFFFF,
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.name,
        decoration: InputDecoration(
          label: Text_Widget(
            text: title!,
            fontSize: font12,
            color: grey9B9B,
          ),
          hintText: hintText,
          hintStyle:
              TextStyle(fontSize: font12, fontWeight: wt400, color: grey9B9B),
          // hintText: hintText,
          labelStyle: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: font16,
              color: black0000,
            ),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,

          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
        inputFormatters: inputFormatters,
        validator: validator,
        onChanged: onChanged,
      ),
    );
  }
}
