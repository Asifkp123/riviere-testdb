import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class CreditorsScreen extends StatelessWidget {
  const CreditorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Container(
          height: height / 8.3,
          width: width / 1.1,
          margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: grey.withOpacity(0.3),
                  spreadRadius: 0.6,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ]),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: '1,360 AED',
                fontSize: font32,
                fontweight: wt800,
                color: blue3F9D,
              ),
              Text_Widget(
                text: 'Credit payable',
                fontSize: font14,
                fontweight: wt500,
                color: blue3F9D,
              ),
            ],
          ),
        ),
        ListView.builder(
            itemCount: 6,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              return InkWell(
                onTap: () {
                  // showCreditSettlementDialog(context);
                },
                child: Container(
                  width: width / 1.1,
                  margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.3),
                          spreadRadius: 0.6,
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ]),
                  child: Column(
                    // mainAxisAlignment:MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            child: Row(
                              children: [
                                Image(
                                  image: AssetImage(
                                      'assets/icons/person2_Icon.png'),
                                  width: 13,
                                ),
                                sizedBoxWT8,
                                Text_Widget(
                                    text: 'Muhammed Irfan', fontSize: font12),
                              ],
                            ),
                          ),
                          Text_Widget(
                            text: '13 AED',
                            fontSize: font14,
                            fontweight: wt500,
                            color: redF0303,
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Icon(
                            Icons.phone_outlined,
                            size: 12,
                            color: black0000,
                          ),
                          sizedBoxWT8,
                          Text_Widget(
                            text: '055 748 3347',
                            fontSize: font12,
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Icon(
                            Icons.corporate_fare_outlined,
                            color: black0000,
                            size: 15,
                          ),
                          sizedBoxWT8,
                          Text_Widget(
                              text: 'Shadiya Buliding - 101 A',
                              fontSize: font12)
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: width / 3,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Image(
                                        image: AssetImage(
                                            'assets/icons/bottleOutlined.png'),
                                        width: 8,
                                      ),
                                      sizedBoxWT5,
                                      Text_Widget(text: '2', fontSize: font12)
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Row(
                                    children: [
                                      Icon(
                                        CupertinoIcons.square_stack_3d_up,
                                        color: black0000,
                                        size: 15,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(text: '2', fontSize: font12),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.bed_outlined,
                                        color: black0000,
                                        size: 18,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(text: '306', fontSize: font12)
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 4,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text: '12-08-2024',
                                    color: grey8585,
                                    fontSize: font9),
                                // sizedBoxWT10,
                                Text_Widget(
                                  text: '12:40 PM',
                                  fontSize: font9,
                                  color: grey8585,
                                ),
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              );
            }),
      ],
    );
  }

  // void showCreditSettlementDialog(BuildContext context) {
  //   var height = MediaQuery.of(context).size.height;
  //   var width = MediaQuery.of(context).size.width;
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         insetPadding: EdgeInsets.symmetric(horizontal: 15),
  //         backgroundColor: whiteF7F7,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(20.0),
  //         ),
  //         title: Center(
  //             child: Text_Widget(
  //           text: 'Credit Settlement',
  //           fontSize: font14,
  //           fontweight: wt600,
  //         )),
  //         content: Container(
  //           width: double.infinity,
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Container(
  //                 height: height / 18.7,
  //                 width: width / 1.1,
  //                 decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(14),
  //                   color: whiteFFFF,
  //                 ),
  //                 child: TextFormField(
  //                   keyboardType: TextInputType.name,
  //                   decoration: InputDecoration(
  //                     hintText: 'Enter Settled Amount Here',
  //                     hintStyle: GoogleFonts.poppins(
  //                         textStyle: TextStyle(
  //                             color: grey9B9B,
  //                             fontSize: font12,
  //                             fontWeight: wt400)),
  //                     labelStyle: GoogleFonts.poppins(
  //                       textStyle: TextStyle(
  //                         fontSize: font14,
  //                         color: black0000,
  //                       ),
  //                     ),
  //                     floatingLabelBehavior: FloatingLabelBehavior.always,
  //                     border: OutlineInputBorder(
  //                       borderSide: BorderSide.none,
  //                     ),
  //                   ),
  //                   validator: (value) {
  //                     if (value == null || value.isEmpty) {
  //                       return 'Please Enter Settled Amount Here';
  //                     }
  //                     return null;
  //                   },
  //                 ),
  //               ),
  //               sizedBoxHT20,
  //               Row(
  //                 children: [
  //                   Expanded(
  //                     child: SecondaryButton_Widget(
  //                       text: 'Cancel',
  //                       fontSize: font14,
  //                       onPressed: () {
  //                         Navigator.pop(context);
  //                       },
  //                       width: width / 3,
  //                     ),
  //                   ),
  //                   sizedBoxWT5,
  //                   Expanded(
  //                     child: PrimaryButton_Widget(
  //                       text: 'Submit',
  //                       fontSize: font14,
  //                       onPressed: () {
  //                         Navigator.pop(context);
  //                       },
  //                       width: width / 3,
  //                     ),
  //                   )
  //                 ],
  //               )
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
}
