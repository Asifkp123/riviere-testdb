// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
//
// import '../../../../../Constants/fontSize.dart';
// import '../../../../../Constants/fontWeights.dart';
// import '../../../../../Constants/myColors.dart';
// import '../../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../../Customer Controller/subscriberController.dart';
// import '../../../widget/containerWidget.dart';
// import '../../Login Screen/getOtpScreen.dart';
// class MarkVacationScreen extends StatelessWidget {
//   const MarkVacationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return SafeArea(
//       child: GestureDetector(
//         onTap: () => FocusScope.of(context).unfocus(),
//         child: Scaffold(
//           backgroundColor: whiteFFFF,
//           appBar: AppBar(
//             title: Text_Widget(
//               text: "Mark Vacation",
//               fontSize: 18,
//               fontweight: FontWeight.w500,
//               color: black1111,
//             ),
//             centerTitle: true,
//             backgroundColor: Color(0xFFF9F9F9),
//             leading: const Icon(Icons.arrow_back_ios, color: black1111, size: 18),
//             elevation: 0,
//           ),
//           body: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Consumer<SubscriberController>(
//               builder: (context,subController,child) {
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     sizedBoxHT10,
//                     Container(
//                       height: height/2,
//                         width: width,
//                         decoration: BoxDecoration(
//                           color: whiteFFFF,
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(color: whiteFFFF),
//                           boxShadow: [
//                             BoxShadow(
//                               color: whiteF1F1,
//                               blurRadius: 6,
//                               spreadRadius: -0.25,
//                               offset: const Offset(0, 1),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                       children: [
//                         Center(child: Image.asset("assets/gif/mark_vacation.gif",height: height/3,)),
//                         Container(
//                           height: height/15,
//                           width: width/2.2,
//                           decoration: BoxDecoration(
//                             color: whiteFFFF,
//                             borderRadius: BorderRadius.circular(20),
//                             border: Border.all(color: whiteF1F1),
//                             // boxShadow: [
//                             //   BoxShadow(
//                             //     color: whiteEBEB,
//                             //     blurRadius: 6,
//                             //     spreadRadius: -0.25,
//                             //     offset: const Offset(0, 4),
//                             //   ),
//                             // ],
//                           ),
//                           child: Center(
//                             child: Text_Widget(
//                               text: "Previous Complaints",
//                               fontSize: 12,
//                               fontweight: FontWeight.w600,
//                               color: blue3F9D,
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                         ),
//                         sizedBoxHT5,
//                         Text_Widget(text: "Click on Previous History to view previously \nMarked Vacations.", fontSize: 12,fontweight: FontWeight.w400,color: black1111, textAlign: TextAlign.center,),
//
//
//                       ],
//                     )),
//                     sizedBoxHT10,
//                     Container(
//                       height: height/12,
//                       width: width,
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(color: whiteFFFF),
//                         boxShadow: [
//                           BoxShadow(
//                             color: whiteF1F1,
//                             blurRadius: 6,
//                             spreadRadius: -0.85,
//                             offset: const Offset(0, 1),
//                           ),
//                         ],
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Text_Widget(text: "From Date", fontSize: 12,color: grey9B9B,fontweight: FontWeight.w300,),
//                                 Text_Widget(text: "${subController.formattedSelectedFromDate}", fontSize: 14,color: black1111,fontweight: FontWeight.w500,),
//                               ],
//                             ),
//                             GestureDetector(
//                               onTap: () {
//                                 subController.selectFromDate(context);
//                               },
//                                 child: Icon(Icons.calendar_month_outlined,color: blue3F9D,))
//                           ],
//                         ),
//                       ),
//                     ),
//                     sizedBoxHT10,
//                     Container(
//                       height: height/12,
//                       width: width,
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(color: whiteFFFF),
//                         boxShadow: [
//                           BoxShadow(
//                             color: whiteF1F1,
//                             blurRadius: 6,
//                             spreadRadius: -0.85,
//                             offset: const Offset(0, 1),
//                           ),
//                         ],
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Text_Widget(text: "To Date", fontSize: 12,color: grey9B9B,fontweight: FontWeight.w300,),
//                                 Text_Widget(text: "${subController.formattedSelectedToDate}", fontSize: 14,color: black1111,fontweight: FontWeight.w500,),
//                               ],
//                             ),
//                             GestureDetector(
//                                 onTap: () {
//                                   subController.selectToDate(context);
//                                 },
//                                 child: Icon(Icons.calendar_month_outlined,color: blue3F9D,))
//                           ],
//                         ),
//                       ),
//                     ),
//                     sizedBoxHT10,
//                     // Container(
//                     //   height: height/12,
//                     //   width: width,
//                     //   decoration: BoxDecoration(
//                     //     color: whiteFFFF,
//                     //     borderRadius: BorderRadius.circular(20),
//                     //     border: Border.all(color: whiteFFFF),
//                     //     boxShadow: [
//                     //       BoxShadow(
//                     //         color: whiteF1F1,
//                     //         blurRadius: 6,
//                     //         spreadRadius: -0.85,
//                     //         offset: const Offset(0, 1),
//                     //       ),
//                     //     ],
//                     //   ),
//                     //   child: TextFormField()
//                     // ),
//                     CustomTextFormField_Widget(
//                       title: 'Brief the Complaint',
//                       keyboardType: TextInputType.name,
//                     ),
//                     Spacer(),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         // Go to Cancel
//                         Expanded(child: RoundedWhiteButton(width: width / 2.4, text: "Cancel")),
//                         // Submit Button
//                         sizedBoxWT10,
//                         Expanded(child: RoundedBlueButton(width: width / 2.1, text: "Submit")),
//                       ],
//                     ),
//                   ],
//                 );
//               }
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// class CustomTextFormField_Widget extends StatelessWidget {
//   final TextEditingController? controller;
//   final TextInputType? keyboardType;
//   final String? title;
//   final String? hintText;
//   final List<TextInputFormatter>? inputFormatters;
//   final ValueChanged<String>? onChanged;
//
//   const CustomTextFormField_Widget({
//     super.key,
//     this.controller,
//     this.keyboardType,
//     this.title,
//     this.inputFormatters,
//     this.onChanged,
//     this.hintText,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.only(top: 10, bottom: 5),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: whiteF5F5,
//             blurRadius: 6,
//             spreadRadius: -0.25,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType ?? TextInputType.name,
//         maxLines: null, // Allows the field to grow dynamically.
//         minLines: 1, // Sets the initial number of lines.
//         decoration: InputDecoration(
//           label: Text_Widget(
//             text: title!,
//             fontSize: font18,
//             color: Color(0xff545454),
//           ),
//           hintText: hintText,
//           hintStyle: TextStyle(
//             fontSize: font12,
//             fontWeight: wt400,
//             color: grey9B9B,
//           ),
//           labelStyle: GoogleFonts.poppins(
//             textStyle: TextStyle(
//               fontSize: font16,
//               color: black0000,
//             ),
//           ),
//           floatingLabelBehavior: FloatingLabelBehavior.always,
//           border: const OutlineInputBorder(
//             borderSide: BorderSide.none,
//           ),
//         ),
//         inputFormatters: inputFormatters,
//         onChanged: onChanged,
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Profile/previousVacationScreen.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Controller/subscriberController.dart';
import '../../../widget/containerWidget.dart';
import '../../Login Screen/getOtpScreen.dart';

class MarkVacationScreen extends StatelessWidget {
  const MarkVacationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: whiteFFFF,
          appBar: AppBar(
            title: Text_Widget(
              text: "Mark Vacation",
              fontSize: 18,
              fontweight: FontWeight.w500,
              color: black1111,
            ),
            centerTitle: true,
            backgroundColor: Color(0xFFF9F9F9),
            leading:
                InkWell(
                  onTap: () {
                    back(context);
                  },
                    child: const Icon(Icons.arrow_back_ios, color: black1111, size: 18)),
            elevation: 0,
          ),
          resizeToAvoidBottomInset: true,
          body: ListView(
            children: [
              Container(
                  height: height / 2.5,
                  width: width,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: whiteFFFF),
                    boxShadow: [
                      BoxShadow(
                        color: whiteF1F1,
                        blurRadius: 6,
                        spreadRadius: -0.25,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Center(
                          child: Image.asset(
                            "assets/gif/mark_vacation.gif",
                            height: height / 4,
                          )),
                      Container(
                        height: height / 16,
                        width: width / 2.2,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: whiteF1F1),
                          // boxShadow: [
                          //   BoxShadow(
                          //     color: whiteEBEB,
                          //     blurRadius: 6,
                          //     spreadRadius: -0.25,
                          //     offset: const Offset(0, 4),
                          //   ),
                          // ],
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: "Previous Complaints",
                            fontSize: 12,
                            fontweight: FontWeight.w600,
                            color: blue3F9D,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      sizedBoxHT10,
                      Text_Widget(
                        text:
                        "Click on Previous History to view previously \nMarked Vacations.",
                        fontSize: 12,
                        fontweight: FontWeight.w400,
                        color: black1111,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )),

              sizedBoxHT10,
              Consumer<SubscriberController>(
                  builder: (context, subController, child) {
                    return Container(
                      height: height / 12,
                      width: width,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: whiteFFFF),
                        boxShadow: [
                          BoxShadow(
                            color: whiteF1F1,
                            blurRadius: 6,
                            spreadRadius: -0.85,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: "From Date",
                                  fontSize: 12,
                                  color: grey9B9B,
                                  fontweight: FontWeight.w300,
                                ),
                                Text_Widget(
                                  text:
                                  "${subController.formattedSelectedFromDate}",
                                  fontSize: 14,
                                  color: black1111,
                                  fontweight: FontWeight.w500,
                                ),
                              ],
                            ),
                            GestureDetector(
                                onTap: () {
                                  subController.selectFromDate(context);
                                },
                                child: Icon(
                                  Icons.calendar_month_outlined,
                                  color: blue3F9D,
                                ))
                          ],
                        ),
                      ),
                    );
                  }),
              sizedBoxHT10,
              Consumer<SubscriberController>(
                  builder: (context, sub1Controller, child) {
                    return Container(
                      height: height / 12,
                      width: width,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: whiteFFFF),
                        boxShadow: [
                          BoxShadow(
                            color: whiteF1F1,
                            blurRadius: 6,
                            spreadRadius: -0.85,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: "To Date",
                                  fontSize: 12,
                                  color: grey9B9B,
                                  fontweight: FontWeight.w300,
                                ),
                                Text_Widget(
                                  text:
                                  "${sub1Controller.formattedSelectedToDate}",
                                  fontSize: 14,
                                  color: black1111,
                                  fontweight: FontWeight.w500,
                                ),
                              ],
                            ),
                            GestureDetector(
                                onTap: () {
                                  sub1Controller.selectToDate(context);
                                },
                                child: Icon(
                                  Icons.calendar_month_outlined,
                                  color: blue3F9D,
                                ))
                          ],
                        ),
                      ),
                    );
                  }),
              sizedBoxHT10,
              CustomTextFormField_Widget(
                title: 'Remark',
                keyboardType: TextInputType.text,
              ),

            ],
          ),
          bottomNavigationBar:Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Cancel Button
                  Expanded(
                    child: RoundedWhiteButton(
                      width: MediaQuery.of(context).size.width / 2.4,
                      text: "Cancel",
                    ),
                  ),
                  SizedBox(width: 10), // Add space between buttons
                  // Submit Button
                  Expanded(
                    child: RoundedBlueButton(
                      width: MediaQuery.of(context).size.width / 2.1,
                      text: "Submit",
                      onPressed: () {
                        callNext(PreviousVacationScreen(), context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

        ),

    );
  }
}

class CustomTextFormField_Widget extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? title;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const CustomTextFormField_Widget({
    super.key,
    this.controller,
    this.keyboardType,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: whiteF5F5,
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.name,
        maxLines: null, // Allows the field to grow dynamically.
        minLines: 1, // Sets the initial number of lines.
        decoration: InputDecoration(
          label: Text_Widget(
            text: title!,
            fontSize: font18,
            color: Color(0xff545454),
          ),
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: font12,
            fontWeight: wt400,
            color: grey9B9B,
          ),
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
        onChanged: onChanged,
      ),
    );
  }
}
