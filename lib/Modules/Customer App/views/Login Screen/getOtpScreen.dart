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
  Getotpscreen({
    super.key,
  });

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            height: height,
            width: width,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/CustomerApp/Register.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sizedBoxHT45,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // InkWell(
                      //   onTap: () {
                      //     finish(context);
                      //   },
                      //   child: Container(
                      //     padding: const EdgeInsets.all(8),
                      //     decoration: const BoxDecoration(
                      //         shape: BoxShape.circle, color: clFFFFFF),
                      //     child: const Icon(
                      //       Icons.arrow_back_ios_new,
                      //       size: 18,
                      //       color: cl000000,
                      //     ),
                      //   ),
                      // ),
                      Image.asset(
                          "assets/CustomerApp/customerAppHomeTopRiviereIcon.png",
                          height: 21),
                      const SizedBox(),
                    ],
                  ),
                  sizedBoxHT25,
                  Text(
                    'Login',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: wt700,
                      color: black0000,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Enter your details to proceed',
                    style: GoogleFonts.poppins(
                      fontSize: font14,
                      color: grey9B9B,
                      fontWeight: wt400,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const _FieldLabel(label: 'Phone Number', required: false),
                  const SizedBox(height: 6),
                  Consumer<LoginProvider>(builder: (context, value, child) {
                    return _OutlinedTextField(
                      controller: value.mobileNumberController,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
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
                  }),
                  const SizedBox(height: 28),
                  Consumer<LoginProvider>(builder: (context, value, child) {
                    return value.showLoading
                        ? const Center(
                            child: CircularProgressIndicator(color: blue2C3F))
                        : SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: () {
                                if (value.showLoading) {
                                  return;
                                }
                                if (formKey.currentState!.validate()) {
                                  value.getOtpApi(
                                      value.mobileNumberController.text,
                                      '',
                                      '',
                                      context);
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
                              child: Text(
                                'Get OTP',
                                style: GoogleFonts.poppins(
                                  fontSize: font16,
                                  fontWeight: wt600,
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          );
                  }),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Are you new user? ',
                              style: GoogleFonts.poppins(
                                fontSize: font14,
                                color: grey9B9B,
                                fontWeight: wt400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          callNext(RegistrationscreenForCA(), context);
                        },
                        child: Text(
                          'Register',
                          style: GoogleFonts.poppins(
                            fontSize: font14,
                            fontWeight: wt600,
                            color: blue2C3F,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  final bool required;

  const _FieldLabel({required this.label, this.required = false});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: label,
            style: GoogleFonts.poppins(
              fontSize: font14,
              fontWeight: wt400,
              color: const Color(0xff6D6D6D),
            ),
          ),
          if (required)
            TextSpan(
              text: ' *',
              style: GoogleFonts.poppins(
                fontSize: font14,
                fontWeight: wt400,
                color: Colors.red,
              ),
            ),
        ],
      ),
    );
  }
}

class _OutlinedTextField extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final String? hintText;

  const _OutlinedTextField({
    this.controller,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType ?? TextInputType.text,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      style: GoogleFonts.poppins(
        fontSize: font14,
        color: black0000,
        fontWeight: wt400,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(
          fontSize: font14,
          color: grey9B9B,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        filled: true,
        fillColor: whiteFFFF,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xffE7E7E7), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xffE7E7E7), width: 1.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red, width: 1.2),
        ),
      ),
    );
  }
}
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
