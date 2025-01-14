// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';
//
// import '../../../../../Constants/SizedBox.dart';
// import '../../../../../Constants/fontSize.dart';
// import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
// import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
// import '../../../../../Widgets/searchBar_Widget.dart';
// import '../../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../../../Admin(web)/views/routes/showDialogs/AddSalesExicutiveDialog.dart';
// import '../../../Controllers/dashboardScreenControllerForGM.dart';
// class AddSalesmanScreen extends StatelessWidget {
//   const AddSalesmanScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     List<String> name=[
//       "Rahman Ali",
//       "Rahman Ali",
//       "Rahman Ali",
//       "Rahman Ali",
//       "Rahman Ali",
//       "Rahman Ali",
//       "Rahman Ali",
//       "Rahman Ali",
//     ];
//
//     final provider = Provider.of<DashboardScreenControllerForGM>(context);
//     final salePro = Provider.of<SalesController>(context);
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             sizedBoxHT16,
//             Container(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 13),
//                 child: Container(
//                   height: 72,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 14,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                       color: Colors.transparent,
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(
//                           color: CupertinoColors.inactiveGray
//                               .withOpacity(0.34))),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       InkWell(
//                         onTap: () {
//                           provider.backToPreviousScreen();
//                         },
//                         child: Container(
//                           height: 30,
//                           width: 30,
//                           decoration: BoxDecoration(
//                               color: Colors.white,
//                               border: Border.all(
//                                   color: CupertinoColors.inactiveGray
//                                       .withOpacity(0.34)),
//                               shape: BoxShape.circle),
//                           child: Icon(
//                             Icons.arrow_back_ios_new,
//                             color: grey4F4F,
//                             size: 16,
//                           ),
//                         ),
//                       ),
//                       sizedBoxWT15,
//                       Text_Widget(
//                         text: "Add Salesman",
//                         fontSize: 18,
//                         fontweight: FontWeight.w500,
//                         color: black1111,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             Container(
//               margin: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
//               decoration: BoxDecoration(
//                   color: whiteFFFF,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: whiteEBEB)),
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       sizedBoxHT15,
//                       Container(
//                         height: 48,
//                         width: 524,
//                         margin: EdgeInsets.only(bottom: 10),
//                         decoration: BoxDecoration(
//                           color: whiteFFFF,
//                           borderRadius: BorderRadius.circular(14),
//                           border:Border.all(color: whiteEEEE),
//                         ),
//                         child: SearchBar_Widget(
//                             length: 600,
//                             borderRadius:12,
//                             borderColor: whiteEEEE,
//                             label: 'Search Name,EMP ID',
//                             iconSize: 18,
//                             iconColor: grey8181,
//                             fontSize:font14),
//                       ),
//                       ListView.builder(
//                           shrinkWrap: true,
//                           itemCount: name.length,
//                           itemBuilder: (context, index) {
//                             final isSelected=salePro.selectedSalesManIndex==index;
//                             return Container(
//                               width: 630,
//                               padding: const EdgeInsets.all(8),
//                               margin: EdgeInsets.only(bottom: 10),
//                               decoration: BoxDecoration(
//                                 color:isSelected?blueF3FF: whiteFFFF,
//                                 borderRadius: BorderRadius.circular(14),
//                                 border:Border.all(color: whiteEEEE),
//                               ),
//                               child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Column(
//                                   children: [
//                                     Row(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Container(
//                                           height: 70,
//                                           width: 70,
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(17),
//                                             image: DecorationImage(
//                                               image: AssetImage("assets/images/Ahsan.png"),
//                                               fit: BoxFit.cover,
//                                             ),
//                                           ),
//                                         ),
//                                         SizedBox(width:8),
//                                         Expanded(
//                                           child: Column(
//                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                             children: [
//                                               Text_Widget(
//                                                 text: "${name[index]}",
//                                                 fontSize: 14,
//                                                 fontweight: FontWeight.w500,
//                                                 color: black1111,
//                                               ),
//                                               // SizedBox(width:width/192),
//                                               Row(
//                                                 // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                 children: [
//                                                   Expanded(
//                                                     child: Column(
//                                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                                       children: [
//                                                         RichText(
//                                                           text: TextSpan(
//                                                             children: [
//                                                               TextSpan(
//                                                                 text: "EMP ID ",
//                                                                 style: GoogleFonts.poppins(
//                                                                   fontSize: 10,
//                                                                   color: grey5454,
//                                                                   fontWeight: FontWeight.w400,
//                                                                 ),
//                                                               ),
//                                                               TextSpan(
//                                                                 text: "1030",
//                                                                 style: GoogleFonts.poppins(
//                                                                   fontSize: 12,
//                                                                   color: blue008E,
//                                                                   fontWeight: FontWeight.w600,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         ),
//                                                         // SizedBox(width:width/192),
//                                                         const Text_Widget(
//                                                           text: "055 7483347",
//                                                           fontSize: 10,
//                                                           fontweight: FontWeight.w400,
//                                                           color: grey5454,
//                                                         ),
//                                                         // SizedBox(width:width/192),
//                                                         const Text_Widget(
//                                                           text: "EID 784 9876 12345671",
//                                                           fontSize: 10,
//                                                           fontweight: FontWeight.w400,
//                                                           color: grey5454,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                   Radio<int>(
//                                                     value: index,
//                                                     groupValue: salePro.selectedSalesManIndex,
//                                                     onChanged: (value) {
//                                                       salePro.selectSalesManIndex(value!);
//                                                     },
//                                                     activeColor: violet3F9D,
//                                                   ),
//                                                   sizedBoxHT20,
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           }
//                       ),
//                       sizedBoxHT20,
//
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: BottomAppBar(
//         color: whiteFFFF,
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               SizedBox(
//                 width: 284,
//
//                 child: SecondaryButton_Widget(
//                   text: 'Cancel',
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                 ),
//               ),
//               sizedBoxWT10,
//               SizedBox(
//                 width: 284,
//                 child: PrimaryButton_Widget(
//                   text: "Submit",
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//
//     );
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Controllers/dashboardScreenControllerForGM.dart';
import '../../../Widgets/bnButtonGM.dart';

class AddSalesmanScreenGM extends StatelessWidget {
  const AddSalesmanScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> name = [
      "Rahman Ali",
      "Rahman Ali",
      "Rahman Ali",
      "Rahman Ali",
      "Rahman Ali",
      "Rahman Ali",
      "Rahman Ali",
      "Rahman Ali",
    ];

    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    final salePro = Provider.of<SalesControllerGM>(context);
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT16,
            Container(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 13),
                child: Container(
                  height: 72,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color:
                              CupertinoColors.inactiveGray.withOpacity(0.34))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          provider.backRoutDetailForSalesScreen();
                        },
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.34)),
                              shape: BoxShape.circle),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 16,
                          ),
                        ),
                      ),
                      sizedBoxWT15,
                      Text_Widget(
                        text: " Add Salesman",
                        fontSize: 18,
                        fontweight: FontWeight.w500,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: whiteEBEB)),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sizedBoxHT15,
                      Container(
                        height: 48,
                        width: 524,
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: whiteEEEE),
                        ),
                        child: SearchBar_Widget(
                            length: 600,
                            borderRadius: 12,
                            borderColor: whiteEEEE,
                            label: 'Search Name,EMP ID',
                            iconSize: 18,
                            iconColor: grey8181,
                            fontSize: font14),
                      ),
                      ListView.builder(
                          shrinkWrap: true,
                          itemCount: name.length,
                          itemBuilder: (context, index) {
                            final isSelected =
                                salePro.selectedSalesManIndex == index;
                            return Container(
                              width: 630,
                              padding: const EdgeInsets.all(8),
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: isSelected ? blueF3FF : whiteFFFF,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: whiteEEEE),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 70,
                                          width: 70,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(17),
                                            image: DecorationImage(
                                              image: AssetImage(
                                                  "assets/images/Ahsan.png"),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: "${name[index]}",
                                                fontSize: 14,
                                                fontweight: FontWeight.w500,
                                                color: black1111,
                                              ),
                                              // SizedBox(width:width/192),
                                              Row(
                                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: "EMP ID ",
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  fontSize: 10,
                                                                  color:
                                                                      grey5454,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: "1030",
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  fontSize: 12,
                                                                  color:
                                                                      blue008E,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        // SizedBox(width:width/192),
                                                        const Text_Widget(
                                                          text: "055 7483347",
                                                          fontSize: 10,
                                                          fontweight:
                                                              FontWeight.w400,
                                                          color: grey5454,
                                                        ),
                                                        // SizedBox(width:width/192),
                                                        const Text_Widget(
                                                          text:
                                                              "EID 784 9876 12345671",
                                                          fontSize: 10,
                                                          fontweight:
                                                              FontWeight.w400,
                                                          color: grey5454,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Radio<int>(
                                                    value: index,
                                                    groupValue: salePro
                                                        .selectedSalesManIndex,
                                                    onChanged: (value) {
                                                      salePro
                                                          .selectSalesManIndex(
                                                              value!);
                                                    },
                                                    activeColor: violet3F9D,
                                                  ),
                                                  sizedBoxHT20,
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                      sizedBoxHT20,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 284,
              child: SecondaryButtonGM(
                text: 'Cancel',
                onPressed: () {
            provider.backRoutDetailForSalesScreen();
                },
              ),
            ),
            sizedBoxWT10,
            SizedBox(
              width: 284,
              child: PrimaryButtonGM(
                text: "Submit",
                onPressed: () {
                    provider.backRoutDetailForSalesScreen();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
