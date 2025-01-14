

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Providers/MainProvider.dart';
import 'getOtpScreen.dart';
import 'otpScreen.dart';


class RegistrationscreenForCA extends StatelessWidget {
  const RegistrationscreenForCA({super.key});

  @override
  Widget build(BuildContext context) {
    var width =  MediaQuery.of(context).size.width;
    var height =  MediaQuery.of(context).size.height;
    print(height);
    return Scaffold(
        body: Container(
          width: double.infinity,
          height:  double.infinity,
          decoration: BoxDecoration(
              image: DecorationImage( image:AssetImage('assets/gif/customerapploginbg-1_sOfxvCRi (2).gif'),
                  fit: BoxFit.fill,
              ),

          ),
          child:
          Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(colors: [black0000,transparent],
                  begin:Alignment.bottomCenter,
                  end: Alignment.topCenter,
                )
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sizedBoxHT87,
                      Text_Widget(text: 'Registration', fontSize: font24,fontweight: wt700,color: whiteFFFF,),
                      Text_Widget(text: 'Enter your details to get started.', fontSize: font14,color: whiteFFFF,),
                      sizedBoxHT25,


                      CustomTextFormField_Widget(
                        title: 'Customer Name',
                        validator: (value) {
                        if (value == null || value.isEmpty) {
                         return 'Please enter your name';
                  }
                      return null;
                          },),
                      sizedBoxHT25,

                      CustomTextFormField_Widget(
                        title: 'Mobile Number',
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
                        },),
                      sizedBoxHT16,

                      Consumer<MainProvider>(
                        builder: (context, value, child) {
                          return Row(
                            children: [
                              Transform.scale(
                                child: Checkbox(
                                  value: value.isSameAsMobileCA,
                                  onChanged: (bool? value1) {
                                    value.toggleSameAsMobileCA(value1!);
                                  },
                                  shape: CircleBorder(),
                                  fillColor: MaterialStateProperty.all(whiteFFFF),
                                  activeColor: blue8ED0, // Color when selected
                                  checkColor: Colors.white, // Color of the checkmark
                                  side: BorderSide(
                                      color: blue8ED0), // Border color when unselected
                                ),
                                scale: 1.05,
                              ),
                              Text('Same  As a WhatsApp Number',
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        color: whiteFFFF,
                                        fontWeight: wt500,
                                        fontSize: font12,
                                      ))),
                            ],
                          );
                        },
                      ),
                      sizedBoxHT16,


                      CustomTextFormField_Widget(
                        title: 'WhatsApp Number',
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your WhatsApp number';
                          } else if (value.length != 10) {
                            return 'Phone number must be 10 digits long';
                          }
                          return null;
                        },),
                      sizedBoxHT25,

                      CustomTextFormField_Widget(
                        title: 'Region',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Region';
                          }
                          return null;
                        },),
                      sizedBoxHT25,

                      CustomTextFormField_Widget(
                        title: 'Building Name',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Region';
                          }
                          return null;
                        },),
                      sizedBoxHT25,
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextFormField_Widget(
                              title: 'Floor',
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your Floor';
                                }
                                return null;
                              },
                            ),
                          ),
                          sizedBoxWT25,
                          Expanded(
                            child: CustomTextFormField_Widget(
                              title: 'Room Number',
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your Room';
                                }
                                return null;
                              },),
                          ),
                        ],
                      ),
                      sizedBoxHT25,

                      CustomTextFormField_Widget(
                        title: 'Referral Code',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Region';
                          }
                          return null;
                        },),
                      sizedBoxHT25,

                      PrimaryButton_Widget(
                          text: 'Register',
                          fontSize: font16,
                          height: height/15.6,
                          width:width,
                          onPressed: (){
                            callNext(OtpScreenCA(), context);
                          }),
                      sizedBoxHT25,
                      Center(child: Text_Widget(text: 'Already have an account?', fontSize: font14,color: whiteFFFF,)),
                      Center(child: TextButton(onPressed: (){}, child: InkWell(
                        onTap: () {
                          callNext(Getotpscreen(), context);
                        },
                          child: Text_Widget(text: 'Sign In',fontSize: font16,fontweight: wt500,color: blue8ED0,)))),
                      sizedBoxHT25,


                    ],
                  ),
                ),
              ),
            ),
          )
          ,
        ));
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
      padding:  EdgeInsets.only(top: 10,bottom: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: whiteFFFF,
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.name,
        decoration: InputDecoration(
          label:Text_Widget(text:title!,fontSize: font12,color: grey9B9B,) ,
          hintText: hintText,
          hintStyle: TextStyle(
              fontSize: font12, fontWeight: wt400, color: grey9B9B),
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