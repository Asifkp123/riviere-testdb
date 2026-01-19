

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Providers/MainProvider.dart';
import '../LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'getOtpScreen.dart';
import 'otpScreen.dart';


class RegistrationscreenForCA extends StatelessWidget {
   RegistrationscreenForCA({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var width =  MediaQuery.of(context).size.width;
    var height =  MediaQuery.of(context).size.height;

    final provider = Provider.of<LoginProvider>(context, listen: false);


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
          SafeArea(
            child: Container(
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
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sizedBoxHT87,
                          Text_Widget(text: 'Registration', fontSize: font24,fontweight: wt700,color: whiteFFFF,),
                          Text_Widget(text: 'Enter your details to get started.', fontSize: font14,color: whiteFFFF,),
                          sizedBoxHT25,
            
            
                          CustomTextFormField_Widget(
                            title: 'Customer Name',
                            controller: provider.customerNameController,
                            validator: (value) {
                            if (value == null || value.isEmpty) {
                             return 'Please enter your name';
                      }
                          return null;
                              },),
                          sizedBoxHT25,
            
                          Consumer<MainProvider>(
                            builder: (context,mainPro,_) {
                              return CustomTextFormField_Widget(
                                title: 'Mobile Number',
                                controller: provider.mobileNumberController,
                                keyboardType: TextInputType.phone,
                                onChanged: (value){
                                  if (provider.isSameAsMobileCA) {
                                    provider.updateWhatsAppNumber(value);
                                  }
                                  },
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
                                },);
                            }
                          ),
                          sizedBoxHT16,
            
                          Consumer2<MainProvider,LoginProvider>(
                            builder: (context, value,logPro, child) {
                              return Row(
                                children: [
                                  Transform.scale(
                                    scale: 1.05,
                                    child: Checkbox(
                                      value: logPro.isSameAsMobileCA,
                                      onChanged: (bool? value1) {
                                        logPro.toggleSameAsMobileNumber(value1!);
                                      },
                                      shape: const CircleBorder(),
                                      activeColor: blue8ED0,
                                      checkColor: Colors.white,
                                      side: const BorderSide(color: blue8ED0),
                                    ),
                                  ),
                                  Text('Same As WhatsApp Number',
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                            color: whiteFFFF,
                                            fontWeight: wt500,
                                            fontSize: font12,
                                          )
                                      )
                                  ),
                                ],
                              );
                            },
                          ),
                          sizedBoxHT16,
            
            
                          CustomTextFormField_Widget(
                            title: 'WhatsApp Number',
                            keyboardType: TextInputType.phone,
                            controller: provider.whatsappNumberController,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your WhatsApp number';
                              } else if (value.length != 10) {
                                return 'WhatsApp number must be 10 digits long';
                              }
                              return null;
                            },),
                          sizedBoxHT25,
            
                          Consumer<CustomerProvider>(
                            builder: (context, provider, _) {
                              return CustomDropdownFormField(
                                title: "Region",
                                value: provider.selectedRegionId.isEmpty
                                    ? null
                                    : provider.selectedRegionId,
            
                                items: provider.regionModelList.map((region) {
                                  return DropdownMenuItem(
                                    value: region.regionId,
                                    child: Text(region.regionName),
                                  );
                                }).toList(),
            
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please select a Region";
                                  }
                                  return null;
                                },
            
                                onChanged: (value) {
                                  provider.setSelectedRegion(value!);
                                },
                              );
                            },
                          ),
            
                          sizedBoxHT25,
            
                          CustomTextFormField_Widget(
                            title: 'Building Name',
                            controller: provider.buildingNameController,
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
                                  controller: provider.floorController,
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
                                  controller:  provider.roomNumberController,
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
                            controller: provider.referralCodeController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your Region';
                              }
                              return null;
                            },),
                          sizedBoxHT25,
            
                         Consumer<LoginProvider>(
                                builder: (context1,logPro,_) {
                                  return  logPro.registerLoad
                                      ?  Center(child: CircularProgressIndicator(color: clFFFFFF)) :
                                  PrimaryButton_Widget(
                                      text: 'Register',
                                      fontSize: font16,
                                      height: height/15.6,
                                      width:width,
                                      onPressed: (){
                                        if(logPro.registerLoad){
                                          return;
                                        }
                                        if (formKey.currentState!.validate()) {
                                          logPro.otpController.clear();
                                          logPro.registerCustomer(context);
                                        }
            
                                      });
                                }
                              ),
            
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

class CustomDropdownFormField extends StatelessWidget {
  final String title;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final String? Function(String?)? validator;
  final ValueChanged<String?> onChanged;

  const CustomDropdownFormField({
    super.key,
    required this.title,
    required this.value,
    required this.items,
    this.validator,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Container(
      height: 60,
      padding: const EdgeInsets.only(top: 10,),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: whiteFFFF,
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        items: items,
        validator: validator,
        onChanged: onChanged,

        decoration: InputDecoration(
          label: Text_Widget(
            text: title,
            fontSize: font12,
            color: grey9B9B,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          border: const OutlineInputBorder(borderSide: BorderSide.none),
        ),

        style: TextStyle(
          fontSize: font14,
          fontWeight: wt500,
          color: black0000,
        ),
      ),
    );
  }
}
