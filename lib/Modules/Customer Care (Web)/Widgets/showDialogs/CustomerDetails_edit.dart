
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';

class EditCustomerCareDetails extends StatelessWidget {
  String cusID;
  EditCustomerCareDetails({super.key,required this.cusID});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Container(
        width: 800,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: 'Customer Details',
                fontSize: font13,
                fontweight: wt600,
                color: black1111,
              ),
              sizedBoxHT20,

              ///customer name
              // sizedBoxHT10,
              // Column(
              //   children: [
              //     Row(
              //       children: [
              //         const SizedBox(
              //           width: 16,
              //         ),
              //         Text_Widget(
              //           text: 'Customer Message',
              //           fontSize: font13,
              //           color: grey5454,
              //           fontweight: wt400,
              //         ),
              //       ],
              //     ),
              //     Consumer<CustomerCareWebMainProvider>(
              //         builder: (context,value32,child) {
              //           return Container(
              //             height: height / 15,
              //             width: width / 1.1,
              //             decoration: BoxDecoration(
              //               borderRadius: BorderRadius.circular(14),
              //               color: whiteFFFF,
              //             ),
              //             child: TextFormField(
              //               controller: value32.messageController,
              //               keyboardType: TextInputType.name,
              //               decoration: InputDecoration(
              //                 hintText: 'Customer Message',
              //                 hintStyle: GoogleFonts.poppins(
              //                   textStyle: TextStyle(
              //                     color: grey9B9B,
              //                     fontSize: font12,
              //                     fontWeight: wt400,
              //                   ),
              //                 ),
              //                 labelStyle: GoogleFonts.poppins(
              //                   textStyle: TextStyle(
              //                     fontSize: font14,
              //                     color: black0000,
              //                   ),
              //                 ),
              //                 floatingLabelBehavior: FloatingLabelBehavior.always,
              //                 border: const OutlineInputBorder(
              //                   borderSide: BorderSide.none,
              //                 ),
              //               ),
              //               validator: (value) {
              //                 if (value == null || value.isEmpty) {
              //                   return 'Please enter Customer Message ';
              //                 }
              //                 return null;
              //               },
              //             ),
              //           );
              //         }
              //     ),
              //   ],
              // ),

              ///phone number
              sizedBoxHT10,
              Row(
                children: [
                  const SizedBox(
                    width: 16,
                  ),
                  Text_Widget(
                    text: 'Phone Number',
                    fontSize: font13,
                    color: grey5454,
                    fontweight: wt400,
                  ),
                ],
              ),
              const SizedBox(
                height: 2,
              ),
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value12,child) {
                    return Container(
                      height: height / 15,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: TextFormField(
                        controller:value12.mobileNumberController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: 'Phone Number',
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font12,
                              fontWeight: wt400,
                            ),
                          ),
                          labelStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: font14,
                              color: black0000,
                            ),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter mobile number';
                          }
                          return null;
                        },
                      ),
                    );
                  }
              ),

              sizedBoxHT10,

              ///whatsappnumber
              Row(
                children: [
                  const SizedBox(
                    width: 16,
                  ),
                  Text_Widget(
                    text: 'Whatsapp Number',
                    fontSize: font13,
                    color: grey5454,
                    fontweight: wt400,
                  ),
                ],
              ),
              const SizedBox(
                height: 2,
              ),
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value12,child) {
                    return Container(
                      height: height / 15,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: TextFormField(
                        controller:value12.whatsAppNumberController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: 'Whatsapp Number',
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font12,
                              fontWeight: wt400,
                            ),
                          ),
                          labelStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: font14,
                              color: black0000,
                            ),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter whatsapp number';
                          }
                          return null;
                        },
                      ),
                    );
                  }
              ),



              /// email
              Row(
                children: [
                  const SizedBox(
                    width: 16,
                  ),
                  Text_Widget(
                    text: 'Email',
                    fontSize: font13,
                    color: grey5454,
                    fontweight: wt400,
                  ),
                ],
              ),
              const SizedBox(
                height: 2,
              ),
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value12,child) {
                    return Container(
                      height: height / 15,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: TextFormField(
                        controller:value12.emailController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: 'Email',
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font12,
                              fontWeight: wt400,
                            ),
                          ),
                          labelStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: font14,
                              color: black0000,
                            ),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter email';
                          }
                          return null;
                        },
                      ),
                    );
                  }
              ),

              ///floor
              Row(
                children: [
                  const SizedBox(
                    width: 16,
                  ),
                  Text_Widget(
                    text: 'Floor',
                    fontSize: font13,
                    color: grey5454,
                    fontweight: wt400,
                  ),
                ],
              ),
              const SizedBox(
                height: 2,
              ),
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value12,child) {
                    return Container(
                      height: height / 15,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: TextFormField(
                        controller:value12.floorController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: 'Floor',
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font12,
                              fontWeight: wt400,
                            ),
                          ),
                          labelStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: font14,
                              color: black0000,
                            ),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter floor';
                          }
                          return null;
                        },
                      ),
                    );
                  }
              ),

              ///room number
              Row(
                children: [
                  const SizedBox(
                    width: 16,
                  ),
                  Text_Widget(
                    text: 'Room Number',
                    fontSize: font13,
                    color: grey5454,
                    fontweight: wt400,
                  ),
                ],
              ),
              const SizedBox(
                height: 2,
              ),
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value12,child) {
                    return Container(
                      height: height / 15,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: TextFormField(
                        controller:value12.roomController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: 'Room Number',
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font12,
                              fontWeight: wt400,
                            ),
                          ),
                          labelStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: font14,
                              color: black0000,
                            ),
                          ),
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter room';
                          }
                          return null;
                        },
                      ),
                    );
                  }
              ),

              sizedBoxHT20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      fontSize: font12,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Consumer<CustomerCareWebMainProvider>(
                      builder: (context1,value34,child) {
                        return Expanded(
                          child: PrimaryButton_Widget(
                            onPressed: () {
                              value34.submitAfterEditCustomerDetails(context,cusID);
                            },
                            text: 'Submit',
                          ),
                        );
                      }
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}